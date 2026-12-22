# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-22 06:23 MST on **george2**

Transcendental math: **scalar default**

**8637 benchmark measurements** · **4317 NumPy comparisons**

nvarray faster than NumPy: **4069/4317**
Output reuse at or above 2.0× NumPy: **766/1070**
Median nvarray vs NumPy: **2.77× faster** · Average nvarray vs NumPy: **4.29× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 6,308.0 | 123,466.0 | 19.57× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 3,066.8 | 34,913.8 | 11.38× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 2,957.5 | 17,882.9 | 6.05× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,062.6 | 34,976.2 | 3.48× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 10,072.5 | 34,950.5 | 3.47× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 24,507.6 | 82,460.0 | 3.36× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 25,266.3 | 81,984.0 | 3.24× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 25,676.3 | 81,640.0 | 3.18× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 25,335.4 | 78,762.3 | 3.11× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 25,167.7 | 78,207.7 | 3.11× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 40,000.7 | 123,549.0 | 3.09× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 40,010.0 | 123,550.6 | 3.09× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,033.0 | 123,365.7 | 3.08× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 31,604.7 | 87,392.3 | 2.77× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 33,093.3 | 87,843.0 | 2.65× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 4,182.5 | 11,072.2 | 2.65× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 25,106.3 | 62,980.3 | 2.51× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 24,650.7 | 61,179.0 | 2.48× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 25,496.7 | 62,833.0 | 2.46× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 2,235.4 | 5,399.7 | 2.42× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 25,451.0 | 61,459.6 | 2.41× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,540.1 | 18,002.6 | 2.39× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 7,593.2 | 17,972.6 | 2.37× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 7,639.7 | 17,937.9 | 2.35× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 24,618.0 | 56,531.7 | 2.30× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 5,251.1 | 10,871.7 | 2.07× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 5,240.1 | 10,483.9 | 2.00× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 5,476.5 | 10,806.7 | 1.97× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 68,240.0 | 133,284.0 | 1.95× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 14,358.7 | 27,878.1 | 1.94× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 5,449.8 | 10,543.4 | 1.93× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,635.7 | 49,578.3 | 1.93× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 25,346.7 | 49,015.0 | 1.93× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 14,396.6 | 27,827.8 | 1.93× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 25,424.7 | 49,089.0 | 1.93× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,755.7 | 49,644.0 | 1.93× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 25,512.3 | 48,917.0 | 1.92× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,921.3 | 49,683.0 | 1.92× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,989.7 | 49,758.7 | 1.91× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,406.0 | 138,211.0 | 1.88× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 26,049.7 | 48,947.7 | 1.88× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,775.0 | 138,035.7 | 1.87× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 4,201.9 | 7,780.9 | 1.85× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,467.7 | 134,966.7 | 1.84× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 73,927.0 | 135,662.3 | 1.84× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,011.0 | 135,646.0 | 1.83× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,780.0 | 134,881.7 | 1.83× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 74,370.0 | 133,190.7 | 1.79× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 84,645.2 | 145,573.6 | 1.72× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,401.0 | 65,882.0 | 1.72× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 576 × 3 | 3,236.5 | 5,473.9 | 1.69× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 6,269.1 | 10,589.2 | 1.69× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 576 × 3 | 3,223.1 | 5,440.7 | 1.69× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 39,493.4 | 65,960.6 | 1.67× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 6,389.8 | 10,588.0 | 1.66× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 5,341.3 | 8,609.9 | 1.61× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 5,373.4 | 8,309.4 | 1.55× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 5,605.2 | 8,591.7 | 1.53× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 65,364.7 | 98,802.0 | 1.51× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 99,866.2 | 150,811.6 | 1.51× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 66,107.0 | 98,786.7 | 1.49× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 5,594.0 | 8,314.6 | 1.49× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 65,735.7 | 97,410.3 | 1.48× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 65,795.7 | 97,219.6 | 1.48× slower |
| stack: rank 2, float64, column, axis=0 **NumPy wins** | 4,097 × 3 | 8,280.0 | 11,985.4 | 1.45× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 779,909.3 | 1,127,394.0 | 1.45× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 65,315.0 | 93,639.0 | 1.43× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 65,667.0 | 93,637.0 | 1.43× slower |
| stack: rank 2, int64, column, axis=0 **NumPy wins** | 4,097 × 3 | 8,453.5 | 12,027.1 | 1.42× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 1,454,345.3 | 2,034,137.7 | 1.40× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 6,501.0 | 8,903.9 | 1.37× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 38,327.4 | 52,370.2 | 1.37× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 9,828.4 | 13,369.6 | 1.36× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,567.6 | 10,274.4 | 1.36× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 9,759.0 | 13,219.7 | 1.35× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 1,329,300.3 | 1,790,613.3 | 1.35× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,021.1 | 13,484.4 | 1.35× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 1,737,917.3 | 2,335,992.3 | 1.34× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 4,097 × 128 | 1,728,999.7 | 2,312,884.0 | 1.34× slower |
| Temporary arrays: add **NumPy wins** | 9,801 × 3, float64, matrix/matrix | 16,936.2 | 22,477.9 | 1.33× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,253.0 | 1,660.1 | 1.32× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 14,129.2 | 18,703.7 | 1.32× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 37,703.0 | 49,800.3 | 1.32× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 9,779.5 | 12,891.5 | 1.32× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 6,817.3 | 8,976.1 | 1.32× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,245.0 | 13,475.5 | 1.32× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 13,846.7 | 18,209.4 | 1.32× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 211,731.0 | 276,879.3 | 1.31× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 6,533.5 | 8,541.2 | 1.31× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 6,742.5 | 8,813.9 | 1.31× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 14,138.3 | 18,413.7 | 1.30× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 9,766.4 | 12,714.0 | 1.30× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 37,801.0 | 49,101.3 | 1.30× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 6,824.1 | 8,826.7 | 1.29× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 13,913.0 | 17,986.6 | 1.29× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 213,253.7 | 274,255.7 | 1.29× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 35,666.4 | 45,768.0 | 1.28× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 13,976.6 | 17,896.3 | 1.28× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 9,978.8 | 12,767.6 | 1.28× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 73,310.0 | 93,745.6 | 1.28× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 14,099.3 | 17,996.7 | 1.28× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 14,088.7 | 17,865.0 | 1.27× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 6,834.8 | 8,655.1 | 1.27× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 14,027.0 | 17,734.4 | 1.26× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,252.1 | 1,581.1 | 1.26× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 73,375.6 | 92,625.7 | 1.26× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 14,112.8 | 17,715.5 | 1.26× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 35,946.3 | 45,110.7 | 1.25× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 14,245.4 | 17,825.9 | 1.25× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 3,683,835.7 | 4,600,943.7 | 1.25× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,232.0 | 12,738.9 | 1.25× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 6,836.2 | 8,504.3 | 1.24× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 10,435.3 | 12,966.6 | 1.24× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 315,823.2 | 391,910.8 | 1.24× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,145.6 | 7,619.1 | 1.24× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 6,853.6 | 8,494.7 | 1.24× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 14,150.5 | 17,530.5 | 1.24× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 14,354.3 | 17,731.2 | 1.24× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 14,285.7 | 17,646.3 | 1.24× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 10,356.7 | 12,777.8 | 1.23× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 76,065.0 | 93,806.3 | 1.23× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 19,635.7 | 24,203.3 | 1.23× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,216.9 | 7,654.4 | 1.23× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 14,130.7 | 17,374.7 | 1.23× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 34,647.2 | 42,186.2 | 1.22× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 14,149.8 | 17,210.3 | 1.22× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 602,977.0 | 732,619.8 | 1.22× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,413.2 | 10,208.4 | 1.21× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 335,847.0 | 407,369.6 | 1.21× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 78,302.3 | 94,516.3 | 1.21× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 10,780.5 | 13,011.6 | 1.21× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,435.0 | 12,582.0 | 1.21× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 14,395.8 | 17,339.5 | 1.20× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 119,631.3 | 143,810.6 | 1.20× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 10,838.3 | 12,971.9 | 1.20× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 121,404.6 | 144,423.3 | 1.19× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 605,257.0 | 719,223.0 | 1.19× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 10,338.0 | 12,282.1 | 1.19× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 103,936.6 | 122,793.3 | 1.18× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 19,704.7 | 23,225.3 | 1.18× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,566.0 | 10,094.5 | 1.18× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 10,960.0 | 12,915.7 | 1.18× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 10,802.9 | 12,717.3 | 1.18× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 3,686,121.0 | 4,338,574.7 | 1.18× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 10,626.6 | 12,502.7 | 1.18× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 56,960.3 | 67,003.7 | 1.18× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 770,234.3 | 905,947.3 | 1.18× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 103,428.6 | 121,568.6 | 1.18× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 576 × 3 | 3,883.1 | 4,561.3 | 1.17× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 10,388.4 | 12,202.2 | 1.17× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 103,695.3 | 121,658.7 | 1.17× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 103,521.7 | 121,278.3 | 1.17× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,459.0 | 12,243.7 | 1.17× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 56,685.0 | 66,154.0 | 1.17× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 10,624.4 | 12,397.3 | 1.17× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,891.3 | 11,496.4 | 1.16× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,898.7 | 9,163.4 | 1.16× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,370.5 | 10,858.5 | 1.16× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 11,676.3 | 13,489.9 | 1.16× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,057.0 | 12,761.3 | 1.15× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,392.5 | 9,664.3 | 1.15× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 21,679.7 | 24,939.0 | 1.15× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,749.4 | 10,060.2 | 1.15× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 7,942.5 | 9,071.6 | 1.14× slower |
| Temporary arrays: multiply **NumPy wins** | 35,937 elements, float64, vector/vector | 20,596.7 | 23,417.1 | 1.14× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 576 × 3 | 3,883.8 | 4,415.5 | 1.14× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 22,149.0 | 25,154.3 | 1.14× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 12,101.1 | 13,728.5 | 1.13× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,478.1 | 9,604.4 | 1.13× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,532.6 | 9,644.9 | 1.13× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 12,108.6 | 13,675.5 | 1.13× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,599.5 | 9,687.1 | 1.13× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 9,572.3 | 10,778.6 | 1.13× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 9,528.3 | 10,729.0 | 1.13× slower |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,296.5 | 12,716.9 | 1.13× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,328.5 | 9,364.8 | 1.12× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,720.4 | 9,791.6 | 1.12× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,570.8 | 9,605.9 | 1.12× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,937.3 | 8,842.1 | 1.11× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,833.3 | 10,881.7 | 1.11× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,560.6 | 9,432.7 | 1.10× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,001.4 | 8,776.3 | 1.10× slower |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,622.1 | 11,618.5 | 1.09× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,212.3 | 7,875.5 | 1.09× slower |
| stack: rank 2, float64, column, axis=1 **NumPy wins** | 4,097 × 3 | 14,301.2 | 15,595.6 | 1.09× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,789.4 | 43,231.6 | 1.09× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 125,669.3 | 136,507.3 | 1.09× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,272.6 | 28,528.3 | 1.09× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,002.3 | 43,385.7 | 1.08× slower |
| stack: rank 2, int64, column, axis=1 **NumPy wins** | 4,097 × 3 | 14,306.4 | 15,507.6 | 1.08× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,935.7 | 43,181.7 | 1.08× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,017.0 | 43,266.3 | 1.08× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,430.0 | 7,974.1 | 1.07× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,149.5 | 18,402.5 | 1.07× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 4,097 × 32 | 278,263.0 | 298,498.4 | 1.07× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,764.0 | 43,551.0 | 1.07× slower |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,762.6 | 9,343.8 | 1.07× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,763.0 | 43,448.0 | 1.07× slower |
| argmax: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 4,097 × 32 | 280,200.0 | 298,253.3 | 1.06× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,138.3 | 3,336.5 | 1.06× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 16,043.9 | 16,985.6 | 1.06× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 62,113.0 | 65,575.0 | 1.06× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,440.8 | 5,743.2 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.8 | 87.2 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.8 | 87.1 | 1.05× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 12,116.9 | 12,733.1 | 1.05× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,950.5 | 9,397.7 | 1.05× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 12,088.8 | 12,671.0 | 1.05× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 122,425.3 | 127,865.7 | 1.04× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,940.5 | 9,329.4 | 1.04× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 125,139.0 | 130,279.7 | 1.04× slower |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,421.6 | 4,601.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.1 | 86.1 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.3 | 86.2 | 1.04× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 4,097 × 32 | 262,905.6 | 271,841.3 | 1.03× slower |
| argmin: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 75,946.3 | 78,493.0 | 1.03× slower |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,482.5 | 4,623.3 | 1.03× slower |
| log **NumPy wins** | 1,024 elements | 6,173.8 | 6,357.5 | 1.03× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,499.1 | 4,621.8 | 1.03× slower |
| argmin: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 35,513.7 | 36,447.3 | 1.03× slower |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,502.9 | 4,612.7 | 1.02× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 16,475.0 | 16,866.8 | 1.02× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 64,081.6 | 65,492.7 | 1.02× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 4,097 × 32 | 262,854.0 | 268,403.3 | 1.02× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 4,097 × 64 | 591,509.7 | 602,909.3 | 1.02× slower |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,527.4 | 4,613.9 | 1.02× slower |
| stack: rank 1, bool, inner step, axis=0 **NumPy wins** | 4,097 elements | 4,557.6 | 4,643.5 | 1.02× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 125,461.7 | 127,814.7 | 1.02× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 216,218.3 | 220,141.0 | 1.02× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 44,681.0 | 45,428.0 | 1.02× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 21,839.3 | 22,194.0 | 1.02× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 74,394.0 | 75,496.0 | 1.01× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 4,097 × 32 | 264,362.0 | 268,007.4 | 1.01× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 4,097 × 32 | 264,682.7 | 268,180.7 | 1.01× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 44,595.0 | 45,092.3 | 1.01× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 213,649.4 | 215,999.0 | 1.01× slower |
| Arguments: ravel multi index order **NumPy wins** | 8 coordinates, F order | 1,458.2 | 1,474.1 | 1.01× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 44,510.0 | 44,990.7 | 1.01× slower |
| divmod **NumPy wins** | 1,024 elements | 10,273.0 | 10,381.5 | 1.01× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 44,965.7 | 45,439.7 | 1.01× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,239.3 | 26,510.9 | 1.01× slower |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,596.5 | 4,640.1 | 1.01× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 35,477.0 | 35,716.3 | 1.01× slower |
| stack: rank 1, bool, reversed, axis=0 **NumPy wins** | 4,097 elements | 4,592.0 | 4,621.6 | 1.01× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 6,052.0 | 6,082.8 | 1.01× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 122,689.0 | 123,133.3 | 1.00× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 12,814.2 | 12,858.3 | 1.00× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,355.9 | 4,362.4 | 1.00× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,442.3 | 26,419.6 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 47.2 | 47.1 | 1.00× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 9,579.7 | 9,567.3 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 46.9 | 46.8 | 1.00× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,880.1 | 8,849.4 | 1.00× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,781.9 | 12,695.4 | 1.01× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 37,526.0 | 37,270.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,783.0 | 40,501.5 | 1.01× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 123,983.3 | 123,039.7 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,726.0 | 27,500.5 | 1.01× faster |
| arcsinh | 1,024 elements | 17,023.5 | 16,861.5 | 1.01× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,248.5 | 5,198.0 | 1.01× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 37,459.7 | 37,096.0 | 1.01× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,573.7 | 13,428.5 | 1.01× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 37,490.4 | 37,055.7 | 1.01× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,864.3 | 19,617.0 | 1.01× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 37,531.6 | 37,057.0 | 1.01× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,344.1 | 5,266.1 | 1.01× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 5,461.0 | 5,380.5 | 1.01× faster |
| power | 1,024 elements | 16,711.6 | 16,451.2 | 1.02× faster |
| sinh | 1,024 elements | 13,930.0 | 13,708.2 | 1.02× faster |
| pow | 1,024 elements | 16,713.0 | 16,439.1 | 1.02× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 587,441.3 | 577,585.7 | 1.02× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 89,318.5 | 87,657.0 | 1.02× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,385.4 | 10,189.9 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,326.0 | 40,539.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,442.0 | 49,439.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,182.0 | 49,142.5 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 24,957.2 | 24,415.0 | 1.02× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,708.0 | 56,434.7 | 1.02× faster |
| log1p | 1,024 elements | 8,392.2 | 8,207.0 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,543.6 | 11,280.5 | 1.02× faster |
| log10 | 1,024 elements | 9,384.8 | 9,158.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,947.0 | 24,320.5 | 1.03× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,817.5 | 1,771.5 | 1.03× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,387.8 | 5,247.8 | 1.03× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 19,479.8 | 18,972.2 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 14,217.1 | 13,832.3 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,866.0 | 18,355.0 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,173.7 | 8,920.2 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,455.0 | 20,860.0 | 1.03× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 67,197.4 | 65,311.1 | 1.03× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 601,453.7 | 584,509.7 | 1.03× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 19,525.7 | 18,938.2 | 1.03× faster |
| arctan | 1,024 elements | 6,260.6 | 6,058.4 | 1.03× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 22,115.8 | 21,393.0 | 1.03× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 6,102.7 | 5,903.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,933.5 | 17,335.5 | 1.03× faster |
| expm1 | 1,024 elements | 7,525.9 | 7,272.9 | 1.03× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,432.4 | 5,247.0 | 1.04× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,302.6 | 5,113.7 | 1.04× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,860.0 | 19,149.4 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,599.6 | 17,920.5 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,743.5 | 20,947.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,440.5 | 24,497.0 | 1.04× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,589.5 | 4,419.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,613.0 | 18,874.5 | 1.04× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,622.5 | 8,291.2 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,961.0 | 16,303.5 | 1.04× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 40,392.0 | 38,825.4 | 1.04× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,596.0 | 39,017.0 | 1.04× faster |
| arctan2 | 1,024 elements | 16,661.7 | 16,012.9 | 1.04× faster |
| arcsin | 1,024 elements | 6,218.2 | 5,970.0 | 1.04× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 955.0 | 916.5 | 1.04× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,518.9 | 3,375.3 | 1.04× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,600.5 | 1,533.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,064.5 | 17,298.5 | 1.04× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,620.6 | 4,423.8 | 1.04× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,795,020.3 | 1,718,374.7 | 1.04× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,507.9 | 9,096.7 | 1.05× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,574.0 | 55,003.3 | 1.05× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,375.3 | 3,220.9 | 1.05× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,610.9 | 4,397.7 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,541.5 | 21,494.6 | 1.05× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,627.1 | 4,406.3 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,778.0 | 20,738.5 | 1.05× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 725.5 | 690.8 | 1.05× faster |
| tan | 1,024 elements | 8,076.6 | 7,688.2 | 1.05× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,350.0 | 65,987.0 | 1.05× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 903.0 | 859.0 | 1.05× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,902.3 | 10,368.3 | 1.05× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 69,510.7 | 65,981.3 | 1.05× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,674.0 | 66,091.3 | 1.05× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 22,011.5 | 20,861.8 | 1.06× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 9,572.7 | 9,071.4 | 1.06× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 69,913.6 | 66,224.3 | 1.06× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,521.1 | 5,229.6 | 1.06× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 277,554.7 | 262,886.3 | 1.06× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 746,818.6 | 706,374.7 | 1.06× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,407.7 | 5,112.2 | 1.06× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 907.0 | 857.0 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,090.4 | 19,922.5 | 1.06× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,237.6 | 1,168.9 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,202.6 | 20,960.5 | 1.06× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 20,263.3 | 19,123.4 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,780.1 | 10,151.5 | 1.06× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 4,718.5 | 4,439.1 | 1.06× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,405.9 | 4,136.0 | 1.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 919.0 | 862.5 | 1.07× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,114.5 | 1,046.0 | 1.07× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,789.2 | 9,173.0 | 1.07× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,442.0 | 5,098.1 | 1.07× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,895.4 | 4,584.2 | 1.07× faster |
| sin | 1,024 elements | 6,871.4 | 6,430.7 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,189.5 | 17,954.4 | 1.07× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 41,397.0 | 38,716.7 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,593.4 | 59,475.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,041.5 | 18,728.5 | 1.07× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,382.7 | 29,312.7 | 1.07× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,957.0 | 9,297.7 | 1.07× faster |
| arccos | 1,024 elements | 6,347.4 | 5,922.9 | 1.07× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,098.2 | 4,755.5 | 1.07× faster |
| exp | 1,024 elements | 6,084.2 | 5,673.3 | 1.07× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,866.4 | 4,535.7 | 1.07× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,838.7 | 9,165.6 | 1.07× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,815.7 | 9,134.9 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,541.4 | 16,322.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,856.6 | 12,885.5 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,085.5 | 17,736.0 | 1.08× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 31,643.4 | 29,402.7 | 1.08× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,926.0 | 29,631.7 | 1.08× faster |
| log2 | 1,024 elements | 7,453.2 | 6,898.8 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,647.0 | 64,406.7 | 1.08× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,535.5 | 5,116.3 | 1.08× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 588,932.0 | 543,461.3 | 1.08× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,954.0 | 10,107.0 | 1.08× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 10,059.0 | 9,280.9 | 1.08× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 42,069.4 | 38,755.4 | 1.09× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 875.5 | 806.5 | 1.09× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,341,818.3 | 1,235,926.0 | 1.09× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,961.5 | 4,568.6 | 1.09× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,949.3 | 4,552.6 | 1.09× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,937.1 | 4,541.3 | 1.09× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,257.0 | 5,750.0 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,574.3 | 36,355.3 | 1.09× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,035.1 | 4,622.7 | 1.09× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,003.7 | 4,593.5 | 1.09× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,179,493.0 | 1,081,015.4 | 1.09× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,278.8 | 4,827.9 | 1.09× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,231.8 | 5,697.5 | 1.09× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 998.0 | 912.0 | 1.09× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,658.8 | 5,167.0 | 1.10× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,953.4 | 1,782.5 | 1.10× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,382.2 | 4,909.8 | 1.10× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,287.9 | 5,734.1 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,005.5 | 19,145.0 | 1.10× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 508.2 | 462.7 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 217.7 | 198.2 | 1.10× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,052.2 | 20,034.0 | 1.10× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,794.0 | 8,890.3 | 1.10× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 10,216.9 | 9,263.9 | 1.10× faster |
| sin out **Below 2.0×** | 512 elements | 4,046.1 | 3,665.7 | 1.10× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,142.4 | 9,185.1 | 1.10× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,127.7 | 20,035.2 | 1.10× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,589.7 | 2,343.1 | 1.11× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,593.6 | 2,345.7 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 124.2 | 112.3 | 1.11× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 75,876.7 | 68,537.0 | 1.11× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 661.9 | 597.3 | 1.11× faster |
| cos | 1,024 elements | 7,569.7 | 6,827.9 | 1.11× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,052.6 | 4,550.0 | 1.11× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,186.9 | 2,869.5 | 1.11× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 445.7 | 401.3 | 1.11× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 76,323.0 | 68,699.0 | 1.11× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 491.0 | 441.5 | 1.11× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 17,139.3 | 15,403.7 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.1 | 122.3 | 1.11× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 536.4 | 481.6 | 1.11× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 580,658.7 | 521,353.4 | 1.11× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,611.9 | 2,341.8 | 1.12× faster |
| Array method: transpose | 1,024 elements | 236.8 | 211.9 | 1.12× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 6,395.0 | 5,721.0 | 1.12× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 40,654.3 | 36,364.3 | 1.12× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 70,300.3 | 62,855.7 | 1.12× faster |
| Array method: tolist | 3 elements | 124.4 | 111.2 | 1.12× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,162.9 | 18,015.5 | 1.12× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,607.9 | 2,328.5 | 1.12× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 71,347.7 | 63,646.0 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 766,583.0 | 683,711.0 | 1.12× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,190,839.0 | 1,061,538.0 | 1.12× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,397,870.6 | 1,245,890.7 | 1.12× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,041.0 | 4,490.3 | 1.12× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 17,128.4 | 15,256.7 | 1.12× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 37,360.0 | 33,265.0 | 1.12× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,244.4 | 1,996.8 | 1.12× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,228.2 | 1,981.1 | 1.12× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,630.0 | 2,338.1 | 1.12× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,610.6 | 2,320.5 | 1.13× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,206,120.6 | 1,071,905.2 | 1.13× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,835.2 | 5,183.8 | 1.13× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,447.1 | 6,614.7 | 1.13× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,619.2 | 2,325.5 | 1.13× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,423.0 | 6,588.4 | 1.13× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,798.4 | 5,143.5 | 1.13× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 22,129.4 | 19,629.6 | 1.13× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,473.9 | 6,628.0 | 1.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,645.0 | 19,188.0 | 1.13× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,753,169.3 | 1,551,787.3 | 1.13× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 464.0 | 410.7 | 1.13× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 37,596.0 | 33,275.0 | 1.13× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 272.2 | 240.9 | 1.13× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 37,455.7 | 33,134.7 | 1.13× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 20,882.0 | 18,463.7 | 1.13× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 37,617.3 | 33,244.3 | 1.13× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 240,543.6 | 212,071.4 | 1.13× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,250.2 | 1,982.9 | 1.13× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 453.2 | 398.1 | 1.14× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 783,618.0 | 687,853.6 | 1.14× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,211.7 | 1,941.2 | 1.14× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,518.4 | 6,589.1 | 1.14× faster |
| Array method: transpose | 3 elements | 237.3 | 207.9 | 1.14× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,256.7 | 1,974.7 | 1.14× faster |
| Arguments: identity dtype | 512 × 512, int64 | 42,774.4 | 37,416.3 | 1.14× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,369.9 | 4,697.1 | 1.14× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,638.5 | 4,055.5 | 1.14× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 241,301.4 | 210,922.0 | 1.14× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,196,023.0 | 1,045,319.4 | 1.14× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,351.7 | 4,673.3 | 1.15× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 442.0 | 385.9 | 1.15× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 5,948.9 | 5,172.6 | 1.15× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,688.9 | 2,337.7 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,727.9 | 2,370.9 | 1.15× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 34,450.4 | 29,912.6 | 1.15× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 3,941.5 | 3,415.6 | 1.15× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 19,536.7 | 16,921.7 | 1.15× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 478.4 | 414.0 | 1.16× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 148,161.0 | 128,127.0 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 127.4 | 110.1 | 1.16× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 145,650.0 | 125,806.0 | 1.16× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 40,546.3 | 35,015.7 | 1.16× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 148,584.0 | 128,183.7 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 139.4 | 120.3 | 1.16× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 19,531.0 | 16,846.0 | 1.16× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 145,896.7 | 125,792.3 | 1.16× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 5,994.4 | 5,167.0 | 1.16× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 41,308.7 | 35,545.7 | 1.16× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 49,905.0 | 42,915.0 | 1.16× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 11,995.8 | 10,304.7 | 1.16× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,114.2 | 2,675.0 | 1.16× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 6,805.8 | 5,845.3 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 152.6 | 131.0 | 1.16× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 527,461.2 | 452,918.4 | 1.16× faster |
| Array method: reshape | 1,024 elements | 206.1 | 176.8 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 50,078.7 | 42,970.0 | 1.17× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,280.4 | 1,955.6 | 1.17× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 42,195.7 | 36,181.7 | 1.17× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 11,958.8 | 10,247.9 | 1.17× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,438,686.6 | 2,946,508.3 | 1.17× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 11,940.0 | 10,227.1 | 1.17× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 14,915.0 | 12,769.9 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,498.5 | 4,705.3 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,500.8 | 4,705.6 | 1.17× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 281,296.7 | 240,495.3 | 1.17× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 103,539.0 | 88,367.7 | 1.17× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 103,601.0 | 88,400.7 | 1.17× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,286.1 | 7,923.0 | 1.17× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 21,843.0 | 18,635.3 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 50,292.7 | 42,895.4 | 1.17× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,279.3 | 1,943.1 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 50,369.7 | 42,903.4 | 1.17× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 144,889.7 | 123,348.7 | 1.17× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 145,269.0 | 123,347.0 | 1.18× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 103,368.3 | 87,731.3 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 287.1 | 243.7 | 1.18× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 44,529.7 | 37,759.3 | 1.18× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 145,631.0 | 123,370.0 | 1.18× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 20,020.6 | 16,942.4 | 1.18× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 12,156.4 | 10,286.0 | 1.18× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,806.9 | 6,600.4 | 1.18× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 264,233.0 | 223,282.3 | 1.18× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,275.5 | 11,211.2 | 1.18× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 19,869.3 | 16,756.1 | 1.19× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 264,103.7 | 222,458.7 | 1.19× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,154.7 | 4,341.8 | 1.19× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 57,026.7 | 48,007.3 | 1.19× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 22,080.7 | 18,575.7 | 1.19× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,384.1 | 2,846.5 | 1.19× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 | 41,413.6 | 34,831.6 | 1.19× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 146,095.4 | 122,844.0 | 1.19× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 44,585.0 | 37,482.7 | 1.19× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,575.3 | 4,686.0 | 1.19× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,768.0 | 47,685.7 | 1.19× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,934.0 | 122,515.6 | 1.19× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,979.7 | 122,453.4 | 1.19× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 44,712.3 | 37,504.4 | 1.19× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 44,970.0 | 37,685.0 | 1.19× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 103,958.0 | 87,082.7 | 1.19× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 49,941.4 | 41,812.0 | 1.19× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 263,159.0 | 219,999.7 | 1.20× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 5,563.0 | 4,650.0 | 1.20× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 50,043.3 | 41,830.0 | 1.20× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,402,754.7 | 2,843,988.6 | 1.20× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 262,684.3 | 219,452.7 | 1.20× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 155,835.7 | 130,027.7 | 1.20× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,959.8 | 6,621.6 | 1.20× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,215.9 | 16,814.0 | 1.20× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 388,267.0 | 322,857.3 | 1.20× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 11,322.5 | 9,409.7 | 1.20× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,566.6 | 120,965.6 | 1.20× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,294.0 | 16,860.3 | 1.20× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 50,297.7 | 41,785.6 | 1.20× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 121,341.7 | 100,794.0 | 1.20× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,872.0 | 16,504.4 | 1.20× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,195.9 | 1,823.1 | 1.20× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,480.2 | 4,547.8 | 1.21× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 155,057.7 | 128,663.6 | 1.21× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,192.5 | 1,818.3 | 1.21× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 50,375.0 | 41,743.0 | 1.21× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,068.7 | 4,199.7 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.6 | 147.0 | 1.21× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,001.3 | 16,545.7 | 1.21× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 22,329.7 | 18,460.8 | 1.21× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 13,332.5 | 11,013.2 | 1.21× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,384.3 | 2,793.9 | 1.21× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,156.3 | 18,278.5 | 1.21× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 119,740.3 | 98,760.7 | 1.21× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 856,925.6 | 706,317.6 | 1.21× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,170.0 | 16,588.3 | 1.22× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 764,554.7 | 628,445.0 | 1.22× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,213.8 | 1,819.3 | 1.22× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 150,155.0 | 123,337.6 | 1.22× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,568.0 | 11,138.6 | 1.22× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 19,931.3 | 16,353.9 | 1.22× faster |
| Array method: all | 1,024 elements | 1,240.2 | 1,017.1 | 1.22× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,239.9 | 1,835.4 | 1.22× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 153,606.0 | 125,848.7 | 1.22× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,962.0 | 16,351.7 | 1.22× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 304,703.2 | 248,732.2 | 1.23× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,276.5 | 11,646.9 | 1.23× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,214.9 | 1,806.8 | 1.23× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,748.9 | 4,689.5 | 1.23× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,642.4 | 7,049.1 | 1.23× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 13,676.0 | 11,134.9 | 1.23× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,388.3 | 118,366.3 | 1.23× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,226.9 | 1,812.6 | 1.23× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 305,599.0 | 248,730.0 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,144.0 | 40,791.7 | 1.23× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,223.4 | 1,806.3 | 1.23× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,464.3 | 2,812.7 | 1.23× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 | 42,938.9 | 34,852.9 | 1.23× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,049.0 | 17,884.3 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 49,959.0 | 40,514.4 | 1.23× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,970.5 | 1,597.2 | 1.23× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,312.9 | 16,462.0 | 1.23× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,775.5 | 4,680.3 | 1.23× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 | 43,049.0 | 34,869.4 | 1.23× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 21,066.1 | 17,062.5 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 50,157.7 | 40,619.7 | 1.23× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,664.8 | 4,586.7 | 1.24× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,470.3 | 6,046.1 | 1.24× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 22,781.8 | 18,432.7 | 1.24× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,238.3 | 16,367.0 | 1.24× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 153,849.3 | 124,393.3 | 1.24× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 49,865.6 | 40,294.3 | 1.24× faster |
| Array method: tobytes | 3 elements | 106.9 | 86.3 | 1.24× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,774.3 | 15,954.1 | 1.24× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,361.3 | 7,543.4 | 1.24× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,586.0 | 6,099.6 | 1.24× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 20,106.0 | 16,152.1 | 1.24× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,620.4 | 10,135.6 | 1.25× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 49,849.7 | 40,004.0 | 1.25× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 49,823.7 | 39,939.0 | 1.25× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 441.6 | 353.9 | 1.25× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,097.0 | 16,107.1 | 1.25× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,362.3 | 11,500.4 | 1.25× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 6,959.7 | 5,560.4 | 1.25× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 19,918.7 | 15,906.9 | 1.25× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 588,062.7 | 469,217.7 | 1.25× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 388,644.3 | 309,948.8 | 1.25× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 22,484.5 | 17,908.6 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,087.1 | 2,458.8 | 1.26× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 99,471.7 | 79,216.4 | 1.26× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,696.3 | 6,922.3 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 20,017.6 | 15,921.1 | 1.26× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,286.9 | 1,818.3 | 1.26× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 979.5 | 778.5 | 1.26× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 50,100.7 | 39,819.4 | 1.26× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 3,963.1 | 3,148.9 | 1.26× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,538.3 | 1,221.2 | 1.26× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,607.9 | 17,943.9 | 1.26× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 916.5 | 727.0 | 1.26× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,156.5 | 1,710.5 | 1.26× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 122,635.0 | 97,268.6 | 1.26× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 22,597.7 | 17,921.3 | 1.26× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,361.2 | 5,835.1 | 1.26× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,230.3 | 39,801.7 | 1.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,274.5 | 1,800.5 | 1.26× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,393.2 | 5,849.7 | 1.26× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 100,704.3 | 79,666.3 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 151,175.7 | 119,508.3 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 145,838.0 | 115,103.3 | 1.27× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 692.0 | 545.5 | 1.27× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,481.7 | 5,891.9 | 1.27× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,651.6 | 9,956.8 | 1.27× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,303.2 | 1,810.8 | 1.27× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,551.4 | 5,936.4 | 1.27× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,668.3 | 6,026.4 | 1.27× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,025.9 | 3,949.3 | 1.27× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 563,739.0 | 442,620.4 | 1.27× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 549,911.9 | 431,417.9 | 1.27× faster |
| Column-major output: add | 16 × 8, float64, transposed | 508.0 | 398.1 | 1.28× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,331.2 | 1,826.5 | 1.28× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 125,388.7 | 98,151.7 | 1.28× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,350.2 | 1,839.1 | 1.28× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 572,528.0 | 446,965.0 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,523.8 | 45,681.4 | 1.28× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,044.5 | 815.0 | 1.28× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 566,736.8 | 442,030.4 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 7,775.7 | 6,049.7 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,400.6 | 50,871.9 | 1.29× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 22,395.2 | 17,419.3 | 1.29× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 569,159.8 | 442,189.8 | 1.29× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 569,607.8 | 442,484.8 | 1.29× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,321.5 | 4,906.7 | 1.29× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 108,083.7 | 83,824.0 | 1.29× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,173.1 | 2,459.0 | 1.29× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 22,871.8 | 17,673.0 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,567.2 | 5,844.1 | 1.29× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 519.6 | 401.2 | 1.30× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 577,873.6 | 445,798.6 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,438.7 | 9,591.4 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 150,563.7 | 115,978.0 | 1.30× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 592.2 | 455.5 | 1.30× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 108,137.0 | 83,114.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,391.7 | 5,681.0 | 1.30× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 579,342.8 | 445,034.2 | 1.30× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 990.5 | 760.5 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,479.2 | 9,576.7 | 1.30× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 90,655.0 | 69,554.7 | 1.30× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,329.5 | 17,894.5 | 1.30× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 64,057.3 | 49,102.0 | 1.30× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,263.2 | 4,789.1 | 1.31× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 562.3 | 429.7 | 1.31× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 62,241.3 | 47,562.3 | 1.31× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,403.4 | 1,836.3 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,325.8 | 5,596.0 | 1.31× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,199.7 | 2,443.5 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,587.0 | 5,790.8 | 1.31× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 123,312.3 | 94,058.0 | 1.31× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,060.0 | 1,571.0 | 1.31× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,286.1 | 4,029.8 | 1.31× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,395,472.8 | 1,062,025.8 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.3 | 118.8 | 1.31× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,222.9 | 7,775.5 | 1.31× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 125,612.6 | 95,488.0 | 1.32× faster |
| integer true divide | 1,024 elements, int64 | 2,376.3 | 1,806.2 | 1.32× faster |
| integer divide | 1,024 elements, int64 | 2,378.3 | 1,806.0 | 1.32× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 124,063.3 | 94,191.0 | 1.32× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 7,805.4 | 5,922.0 | 1.32× faster |
| sqrt | 1,024 elements | 1,132.1 | 858.8 | 1.32× faster |
| Array method: reshape | 3 elements | 206.2 | 156.2 | 1.32× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 85,244.0 | 64,528.3 | 1.32× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 85,956.6 | 64,915.0 | 1.32× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 562.4 | 424.5 | 1.32× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,794.6 | 5,880.3 | 1.33× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 91,734.3 | 69,162.7 | 1.33× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,553.4 | 5,694.1 | 1.33× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 122,181.3 | 92,083.7 | 1.33× faster |
| square | 3 elements | 379.8 | 286.2 | 1.33× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,255.7 | 7,724.5 | 1.33× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,600.8 | 5,719.0 | 1.33× faster |
| subtract | 1,024 elements | 725.6 | 545.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 145.3 | 109.2 | 1.33× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,221.4 | 2,420.0 | 1.33× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 10,397.1 | 7,807.7 | 1.33× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,033.3 | 9,026.5 | 1.33× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,371.8 | 1,778.2 | 1.33× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 11,987.3 | 8,986.3 | 1.33× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,436.9 | 1,825.0 | 1.34× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 730.9 | 546.9 | 1.34× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,015.5 | 2,256.2 | 1.34× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 48,451.0 | 36,199.0 | 1.34× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 63,704.6 | 47,468.3 | 1.34× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 643,223.7 | 479,286.1 | 1.34× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,734.3 | 42,971.7 | 1.34× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,244.3 | 47,696.7 | 1.35× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 424.2 | 314.9 | 1.35× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 595,962.4 | 441,630.0 | 1.35× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 64,102.3 | 47,453.6 | 1.35× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 588,482.7 | 435,491.0 | 1.35× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,697.3 | 42,676.7 | 1.35× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 48,401.6 | 35,742.3 | 1.35× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 48,349.7 | 35,697.0 | 1.35× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 10,420.1 | 7,684.4 | 1.36× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,304.4 | 1,699.3 | 1.36× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,005.7 | 36,120.3 | 1.36× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 429.0 | 315.4 | 1.36× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,347.7 | 989.5 | 1.36× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,217.9 | 2,361.6 | 1.36× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,308.4 | 2,425.0 | 1.36× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,323.6 | 11,230.0 | 1.36× faster |
| Arguments: empty dtype | 8 × 3, int64 | 263.6 | 193.0 | 1.37× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,115.4 | 2,280.8 | 1.37× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,081.7 | 1,521.2 | 1.37× faster |
| arange: float stop | 10,000 elements | 5,542.4 | 4,044.3 | 1.37× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 327.6 | 238.7 | 1.37× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 330.3 | 240.3 | 1.37× faster |
| ceil | 1,024 elements | 581.1 | 422.6 | 1.38× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 271.6 | 197.3 | 1.38× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 529.8 | 383.9 | 1.38× faster |
| Array method: ravel | 1,024 elements | 137.9 | 99.9 | 1.38× faster |
| Array method: ravel | 3 elements | 137.9 | 99.8 | 1.38× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 558.4 | 403.6 | 1.38× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 535.3 | 386.1 | 1.39× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 6,153.1 | 4,433.7 | 1.39× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,975.2 | 2,142.9 | 1.39× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 7,973.5 | 5,741.0 | 1.39× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,136.1 | 27,451.0 | 1.39× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,417.5 | 11,070.0 | 1.39× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,579.7 | 46,216.0 | 1.40× faster |
| arange: integer step float dtype | 10,000 elements | 5,494.6 | 3,929.5 | 1.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 532,190.4 | 379,425.9 | 1.40× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,001.7 | 2,139.2 | 1.40× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 63,917.6 | 45,497.0 | 1.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 541,421.5 | 384,748.3 | 1.41× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,357,536.6 | 961,757.8 | 1.41× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,692.6 | 1,194.0 | 1.42× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,499,934.4 | 1,057,851.6 | 1.42× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 327.9 | 230.8 | 1.42× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,460.0 | 3,136.6 | 1.42× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,847.2 | 9,020.5 | 1.42× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 64,581.0 | 45,341.3 | 1.42× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 14,069.8 | 9,872.6 | 1.43× faster |
| arange: descending float | 10,000 elements | 5,552.0 | 3,893.5 | 1.43× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 38,235.0 | 26,785.1 | 1.43× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,226.3 | 5,748.6 | 1.43× faster |
| floor | 1,024 elements | 606.1 | 423.4 | 1.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,867.6 | 57,834.0 | 1.43× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 64,715.4 | 45,145.4 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,553.5 | 1,083.0 | 1.43× faster |
| arange: float dtype | 10,000 elements | 5,527.3 | 3,848.6 | 1.44× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 13,991.6 | 9,740.1 | 1.44× faster |
| arange: fractional step | 10,000 elements | 5,579.4 | 3,883.3 | 1.44× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,069.8 | 9,791.9 | 1.44× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 925.6 | 644.0 | 1.44× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,373,356.0 | 954,284.4 | 1.44× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 536.9 | 372.6 | 1.44× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 106,634.6 | 73,956.3 | 1.44× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 534.4 | 370.3 | 1.44× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 82,437.0 | 56,999.7 | 1.45× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,112.6 | 5,607.1 | 1.45× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 64,391.7 | 44,408.6 | 1.45× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 576 × 3 | 7,801.4 | 5,375.2 | 1.45× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 2,382.8 | 1,640.5 | 1.45× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,265.5 | 2,246.9 | 1.45× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 82,608.7 | 56,793.3 | 1.45× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,357,577.2 | 933,212.2 | 1.45× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 14,384.9 | 9,850.2 | 1.46× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 320.7 | 219.6 | 1.46× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 827,636.2 | 566,151.8 | 1.46× faster |
| isfinite | 1,024 elements | 612.9 | 419.0 | 1.46× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 13,997.1 | 9,563.9 | 1.46× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,410.5 | 963.5 | 1.46× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,348.5 | 5,702.2 | 1.46× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,330.2 | 5,682.9 | 1.47× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 836,061.2 | 570,108.8 | 1.47× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 736.9 | 501.9 | 1.47× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 443.9 | 302.2 | 1.47× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 8,220.6 | 5,595.7 | 1.47× faster |
| float64 | scalar 1,024 | 132.2 | 90.0 | 1.47× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,078,301.0 | 731,938.6 | 1.47× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 109,097.6 | 74,009.7 | 1.47× faster |
| float64 | scalar 3 | 132.3 | 89.8 | 1.47× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,204.9 | 5,554.7 | 1.48× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 660,147.2 | 446,731.0 | 1.48× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,918,290.8 | 1,974,695.0 | 1.48× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,709.0 | 55,938.0 | 1.48× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,206.4 | 10,283.2 | 1.48× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 576 × 3 | 7,925.8 | 5,358.8 | 1.48× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 467,309.5 | 315,776.9 | 1.48× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,089,538.8 | 735,600.0 | 1.48× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 651,766.4 | 439,953.1 | 1.48× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,393,271.8 | 937,986.2 | 1.49× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,364.1 | 5,620.9 | 1.49× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 488.1 | 328.0 | 1.49× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,613.6 | 2,426.6 | 1.49× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 576 × 3 | 8,018.3 | 5,384.4 | 1.49× faster |
| sqrt out **Below 2.0×** | 512 elements | 775.7 | 520.7 | 1.49× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,158.0 | 5,473.8 | 1.49× faster |
| true divide | 1,024 elements | 924.5 | 620.2 | 1.49× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 847,684.9 | 567,426.8 | 1.49× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 523.1 | 349.9 | 1.49× faster |
| normalize | 1,024 elements | 2,584.1 | 1,727.8 | 1.50× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,163.3 | 9,466.1 | 1.50× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,207.5 | 9,492.9 | 1.50× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,931.9 | 1,290.2 | 1.50× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,338.4 | 5,565.3 | 1.50× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,664.1 | 5,773.0 | 1.50× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 655,055.0 | 436,461.7 | 1.50× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,897.2 | 1,263.3 | 1.50× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,902.5 | 1,263.5 | 1.51× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,418.0 | 5,585.0 | 1.51× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,316.9 | 10,161.5 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 9,287.5 | 6,152.9 | 1.51× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,253.7 | 830.2 | 1.51× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,021.4 | 1,337.3 | 1.51× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 843,841.5 | 557,162.1 | 1.51× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,139.4 | 2,071.9 | 1.52× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 524.1 | 345.9 | 1.52× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,105,723.0 | 729,502.8 | 1.52× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,904.5 | 1,255.1 | 1.52× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 16,413.0 | 10,814.9 | 1.52× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,908.3 | 1,257.1 | 1.52× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 572,414.0 | 376,954.4 | 1.52× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,439.7 | 5,555.1 | 1.52× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,349.5 | 887.4 | 1.52× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,076.9 | 1,365.7 | 1.52× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,096,466.2 | 720,982.8 | 1.52× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 10,415.0 | 6,846.0 | 1.52× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,604.2 | 1,711.2 | 1.52× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 556.0 | 365.3 | 1.52× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 9,310.1 | 6,115.0 | 1.52× faster |
| divide | 1,024 elements | 945.8 | 620.8 | 1.52× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 422.6 | 277.2 | 1.52× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,055.6 | 11,184.1 | 1.52× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,274.4 | 6,735.4 | 1.53× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 498,445.5 | 326,569.3 | 1.53× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,000.4 | 11,132.2 | 1.53× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,442.7 | 11,420.8 | 1.53× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,471.0 | 9,473.3 | 1.53× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,398.0 | 915.1 | 1.53× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,151.0 | 4,680.2 | 1.53× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,593.3 | 5,595.0 | 1.54× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,809.1 | 2,478.7 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,453.6 | 945.0 | 1.54× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 17,466.3 | 11,353.5 | 1.54× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 149,686.4 | 97,241.3 | 1.54× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,409.4 | 6,760.3 | 1.54× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,944.8 | 5,156.3 | 1.54× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 149,922.0 | 97,257.0 | 1.54× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,877.9 | 5,756.3 | 1.54× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,826.9 | 2,479.9 | 1.54× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,802.4 | 5,698.4 | 1.54× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 701.0 | 453.5 | 1.55× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,997.3 | 3,224.0 | 1.55× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,950.1 | 1,257.2 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 9,342.8 | 6,022.4 | 1.55× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 16,873.1 | 10,873.6 | 1.55× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,047.6 | 4,528.3 | 1.56× faster |
| in-place floor divide | 1,024 elements | 1,969.0 | 1,264.0 | 1.56× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,535.7 | 4,836.2 | 1.56× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 12,052.9 | 7,727.1 | 1.56× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 153,995.7 | 98,697.6 | 1.56× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,290.0 | 6,593.5 | 1.56× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.5 | 897.0 | 1.56× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 474.4 | 303.8 | 1.56× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 12,040.2 | 7,706.5 | 1.56× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,058.8 | 9,628.5 | 1.56× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,554.0 | 13,137.2 | 1.56× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,110.5 | 1,348.6 | 1.56× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,204.6 | 3,964.5 | 1.57× faster |
| Array method: astype | 1,024 elements | 784.9 | 501.5 | 1.57× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,980.9 | 1,264.6 | 1.57× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,144.4 | 9,667.5 | 1.57× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,974.6 | 1,260.1 | 1.57× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,870.2 | 8,847.3 | 1.57× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,337.9 | 851.1 | 1.57× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 155,452.3 | 98,815.3 | 1.57× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,976.6 | 7,609.1 | 1.57× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,343.8 | 853.2 | 1.58× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,030.2 | 12,079.1 | 1.58× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 52,544.7 | 33,304.6 | 1.58× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 147,752.3 | 93,547.4 | 1.58× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 154,527.3 | 97,563.0 | 1.58× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,487.1 | 936.9 | 1.59× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 10,673.7 | 6,722.6 | 1.59× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 148,700.0 | 93,535.7 | 1.59× faster |
| iterable | 3 elements | 132.3 | 83.2 | 1.59× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,977.9 | 1,867.0 | 1.60× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,522.4 | 4,709.9 | 1.60× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,272.6 | 1,422.4 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 9,316.6 | 5,830.9 | 1.60× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 393,561.9 | 245,919.9 | 1.60× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,285.2 | 10,798.2 | 1.60× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 533,386.4 | 332,699.8 | 1.60× faster |
| iterable | 1,024 elements | 132.5 | 82.5 | 1.60× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,669.9 | 6,640.7 | 1.61× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 9,392.1 | 5,845.1 | 1.61× faster |
| Arguments: empty dtype | 512 × 3, int64 | 327.6 | 203.6 | 1.61× faster |
| arange: integer step float dtype | 576 elements | 922.2 | 573.1 | 1.61× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 425,559.4 | 264,435.8 | 1.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 9,134.6 | 5,669.9 | 1.61× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 11,005.0 | 6,826.7 | 1.61× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,321.8 | 10,735.8 | 1.61× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,752.2 | 8,519.3 | 1.61× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,877.3 | 8,594.0 | 1.61× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 11,917.2 | 7,375.7 | 1.62× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 679.2 | 420.2 | 1.62× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,211.9 | 4,453.7 | 1.62× faster |
| integer negative | 1,024 elements, int64 | 536.9 | 331.0 | 1.62× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 50,132.0 | 30,837.3 | 1.63× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 545,445.6 | 335,090.8 | 1.63× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 2,879.3 | 1,767.9 | 1.63× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 551,613.8 | 338,626.8 | 1.63× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,334.5 | 13,090.2 | 1.63× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,371.0 | 840.0 | 1.63× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 31,347.3 | 19,194.4 | 1.63× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 76,057.7 | 46,569.7 | 1.63× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 19,947.4 | 12,207.4 | 1.63× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 10,928.3 | 6,687.0 | 1.63× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,414.4 | 7,594.8 | 1.63× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 466.9 | 285.5 | 1.64× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,464.9 | 12,478.7 | 1.64× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 266,897.2 | 162,715.5 | 1.64× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 265,398.1 | 161,670.9 | 1.64× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 11,922.0 | 7,260.1 | 1.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,247.0 | 54,895.7 | 1.64× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,573.3 | 45,933.7 | 1.65× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,316.7 | 54,880.7 | 1.65× faster |
| minimum | 512 × 1, float64 | 619.2 | 375.8 | 1.65× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 90,555.7 | 54,909.3 | 1.65× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 31,355.9 | 19,005.9 | 1.65× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 572.9 | 346.9 | 1.65× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 90,633.7 | 54,862.4 | 1.65× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 557,549.6 | 337,316.0 | 1.65× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 717.2 | 433.9 | 1.65× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 12,027.1 | 7,272.5 | 1.65× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 31,835.9 | 19,228.0 | 1.66× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,551.2 | 7,578.3 | 1.66× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,447.2 | 3,892.1 | 1.66× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,423.0 | 857.8 | 1.66× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 11,941.1 | 7,194.5 | 1.66× faster |
| Array method: min | 1,024 elements | 716.4 | 431.4 | 1.66× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,453.3 | 45,419.3 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 31,564.6 | 18,985.9 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 31,248.6 | 18,795.1 | 1.66× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,658.0 | 7,612.9 | 1.66× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 148,573.7 | 89,268.3 | 1.66× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,429.8 | 858.3 | 1.67× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,323.9 | 3,796.1 | 1.67× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 35,535.6 | 21,298.6 | 1.67× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 9,177.1 | 5,498.6 | 1.67× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,255.9 | 12,136.3 | 1.67× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,356.3 | 9,197.4 | 1.67× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,301.6 | 779.1 | 1.67× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,473.6 | 7,461.1 | 1.67× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 376,499.7 | 224,852.0 | 1.67× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,943.8 | 2,950.9 | 1.68× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 146,938.0 | 87,688.7 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,436.5 | 4,429.5 | 1.68× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,131.8 | 3,650.4 | 1.68× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 12,582.1 | 7,489.8 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 9,252.5 | 5,499.3 | 1.68× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 31,422.0 | 18,674.4 | 1.68× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 99,112.3 | 58,848.0 | 1.68× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,060.2 | 1,222.5 | 1.69× faster |
| integer add | 1,024 elements, int64 | 645.3 | 382.9 | 1.69× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 78,727.6 | 46,688.3 | 1.69× faster |
| integer operator.negative | 1,024 elements, int64 | 544.3 | 322.7 | 1.69× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 147,363.0 | 87,352.7 | 1.69× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,155.0 | 7,787.4 | 1.69× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,956.0 | 2,933.6 | 1.69× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 457,795.4 | 270,894.4 | 1.69× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,608.2 | 9,233.3 | 1.69× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,617.7 | 3,320.4 | 1.69× faster |
| not equal | 1,024 elements | 533.1 | 315.1 | 1.69× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,105.5 | 7,731.4 | 1.70× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,214.9 | 3,662.3 | 1.70× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 31,537.5 | 18,576.0 | 1.70× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,847.9 | 7,567.0 | 1.70× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 154,937.0 | 91,158.7 | 1.70× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 5,042.5 | 2,966.1 | 1.70× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 12,935.2 | 7,600.1 | 1.70× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 12,663.0 | 7,435.1 | 1.70× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,082.6 | 8,268.4 | 1.70× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 157,609.3 | 92,477.3 | 1.70× faster |
| arange: integer step | 10,000 elements | 3,425.1 | 2,009.1 | 1.70× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,199.5 | 3,633.8 | 1.71× faster |
| integer subtract | 1,024 elements, int64 | 647.4 | 379.3 | 1.71× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 424,589.2 | 248,443.4 | 1.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,897.2 | 2,864.7 | 1.71× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,530.0 | 3,819.5 | 1.71× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,103.6 | 2,983.3 | 1.71× faster |
| empty | 3 elements | 167.0 | 97.6 | 1.71× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,341.8 | 1,367.5 | 1.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,982.0 | 2,909.1 | 1.71× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 145,649.3 | 85,025.6 | 1.71× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 145,908.3 | 85,175.3 | 1.71× faster |
| zeros | 3 elements | 168.8 | 98.6 | 1.71× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,730.2 | 7,426.0 | 1.71× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 553,623.6 | 322,929.0 | 1.71× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,673.6 | 1,557.9 | 1.72× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 90,146.7 | 52,487.7 | 1.72× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,855.3 | 8,061.0 | 1.72× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 483.7 | 281.4 | 1.72× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,507.3 | 52,634.7 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 50,420.6 | 29,298.0 | 1.72× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 885.0 | 514.2 | 1.72× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,342.7 | 52,450.0 | 1.72× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 90,292.0 | 52,398.7 | 1.72× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,875.0 | 2,828.7 | 1.72× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,066.8 | 1,198.8 | 1.72× faster |
| nvarray | 3 elements | 169.4 | 98.2 | 1.73× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 52,441.6 | 30,372.6 | 1.73× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,021.1 | 7,541.4 | 1.73× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,124.2 | 650.6 | 1.73× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,269.6 | 3,046.3 | 1.73× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 13,900.0 | 8,030.7 | 1.73× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,622.8 | 3,247.7 | 1.73× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,771.9 | 5,066.3 | 1.73× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 153,558.7 | 88,585.3 | 1.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 31,234.5 | 17,992.1 | 1.74× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 9,832.7 | 5,662.8 | 1.74× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,644.3 | 3,249.3 | 1.74× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 154,572.7 | 88,937.7 | 1.74× faster |
| negative | 1,024 elements | 533.7 | 307.1 | 1.74× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 893.2 | 513.7 | 1.74× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,918.6 | 8,000.9 | 1.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,459.0 | 15,188.0 | 1.74× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,546.4 | 7,201.8 | 1.74× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,541.9 | 7,193.3 | 1.74× faster |
| random.rand | 1,024 elements | 6,233.5 | 3,573.2 | 1.74× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,086.7 | 1,196.1 | 1.74× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 31,360.4 | 17,975.7 | 1.74× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,155.6 | 7,540.5 | 1.74× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,104.8 | 8,067.2 | 1.75× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,810.1 | 7,898.5 | 1.75× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 568,173.2 | 324,948.4 | 1.75× faster |
| add | 3 elements | 377.0 | 215.6 | 1.75× faster |
| nvarray | 1,024 elements | 291.9 | 166.8 | 1.75× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 576 × 3 | 7,492.1 | 4,280.3 | 1.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,083.3 | 2,903.3 | 1.75× faster |
| arange: bool | 1 elements | 293.6 | 167.7 | 1.75× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,705.7 | 1,544.9 | 1.75× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,641.3 | 3,220.7 | 1.75× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 31,251.7 | 17,825.6 | 1.75× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,730.7 | 3,268.6 | 1.75× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 557,838.8 | 318,170.4 | 1.75× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,680.2 | 2,097.5 | 1.75× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,128.2 | 642.8 | 1.76× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 4,978.1 | 2,834.6 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,160.3 | 51,310.0 | 1.76× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 11,015.6 | 6,266.6 | 1.76× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,524.0 | 866.5 | 1.76× faster |
| sinh | 3 elements | 402.8 | 229.0 | 1.76× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 370,641.6 | 210,653.5 | 1.76× faster |
| concatenate | 1,024 elements | 1,068.4 | 606.9 | 1.76× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,393,536.2 | 791,568.8 | 1.76× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 37,391.2 | 21,225.2 | 1.76× faster |
| zeros | 1,024 elements | 325.9 | 185.0 | 1.76× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 388,006.3 | 220,157.2 | 1.76× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,781.8 | 1,578.2 | 1.76× faster |
| logical and: int64 / float scalar | 10,000 elements | 13,933.5 | 7,904.4 | 1.76× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,064.4 | 88,531.6 | 1.76× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 13,910.8 | 7,886.7 | 1.76× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 45,139.8 | 25,581.4 | 1.76× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 388,567.1 | 220,205.0 | 1.76× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 31,454.6 | 17,821.1 | 1.77× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 388,914.5 | 220,322.9 | 1.77× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 389,032.3 | 220,364.9 | 1.77× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,873.3 | 3,892.0 | 1.77× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,727.3 | 1,543.8 | 1.77× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,115.0 | 631.0 | 1.77× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,680.7 | 4,346.0 | 1.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,153.3 | 2,915.6 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,163.7 | 50,969.3 | 1.77× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,700.5 | 3,221.8 | 1.77× faster |
| arcsinh | 3 elements | 409.8 | 231.4 | 1.77× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,788.3 | 3,268.0 | 1.77× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 31,454.5 | 17,751.3 | 1.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 31,629.4 | 17,845.1 | 1.77× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 566,970.8 | 319,769.2 | 1.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,048.3 | 2,844.6 | 1.77× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,652.6 | 7,129.5 | 1.77× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 867,421.8 | 488,478.8 | 1.78× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,080.8 | 2,858.4 | 1.78× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 31,315.3 | 17,597.7 | 1.78× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,917.0 | 88,114.0 | 1.78× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,466.7 | 50,739.3 | 1.78× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,412.5 | 11,440.1 | 1.78× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 433,976.8 | 243,022.3 | 1.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,310.7 | 50,535.3 | 1.79× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 31,666.5 | 17,718.9 | 1.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,356.3 | 50,543.3 | 1.79× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,003.0 | 3,914.6 | 1.79× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,273.8 | 2,946.8 | 1.79× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 5,746.0 | 3,210.2 | 1.79× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 611,105.6 | 341,210.0 | 1.79× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 22,599.8 | 12,609.5 | 1.79× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 576 × 3 | 7,491.8 | 4,179.5 | 1.79× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,087.1 | 7,300.6 | 1.79× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,628.9 | 7,044.5 | 1.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,490.3 | 50,432.0 | 1.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,660.3 | 7,055.5 | 1.79× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,630.0 | 50,492.0 | 1.79× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 152,840.7 | 85,142.3 | 1.80× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,510.3 | 7,526.0 | 1.80× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,698.3 | 50,504.7 | 1.80× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,249.1 | 12,936.9 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.1 | 779.0 | 1.80× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,073.6 | 6,161.3 | 1.80× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 5,774.0 | 3,212.5 | 1.80× faster |
| isinf | 1,024 elements | 599.9 | 333.8 | 1.80× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 362,564.8 | 201,617.6 | 1.80× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,020.7 | 50,044.7 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,139.4 | 2,856.7 | 1.80× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,258.7 | 2,921.8 | 1.80× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,869.3 | 3,816.4 | 1.80× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,325.6 | 2,957.4 | 1.80× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 703.6 | 390.1 | 1.80× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,827.7 | 147,878.2 | 1.80× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,621.4 | 7,545.5 | 1.81× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 19,944.9 | 11,048.0 | 1.81× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,378.4 | 7,408.3 | 1.81× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 265,320.9 | 146,916.9 | 1.81× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,460.3 | 11,320.0 | 1.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,736.4 | 7,045.9 | 1.81× faster |
| arange: bool | 2 elements | 303.2 | 167.7 | 1.81× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 23,498.5 | 12,993.1 | 1.81× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 10,335.5 | 5,711.8 | 1.81× faster |
| Arguments: tobytes order | 512 × 3, float64 | 935.0 | 516.6 | 1.81× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 31,670.2 | 17,497.4 | 1.81× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,161.0 | 3,403.5 | 1.81× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,464.2 | 4,123.2 | 1.81× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 368,593.6 | 203,437.8 | 1.81× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,559.2 | 4,170.4 | 1.81× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,858.0 | 3,779.3 | 1.81× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,229.1 | 1,776.3 | 1.82× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 13,696.3 | 7,532.5 | 1.82× faster |
| size | 1,024 elements | 219.1 | 120.5 | 1.82× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,446.0 | 794.9 | 1.82× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 34,716.6 | 19,070.4 | 1.82× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,062.3 | 1,132.5 | 1.82× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,557.0 | 4,147.8 | 1.82× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 932.7 | 511.5 | 1.82× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,085.8 | 1,143.9 | 1.82× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 926.0 | 507.5 | 1.82× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 450,473.6 | 246,743.5 | 1.83× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 450,859.9 | 246,912.7 | 1.83× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,565.0 | 4,142.8 | 1.83× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,534.0 | 6,307.8 | 1.83× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,701.3 | 4,209.7 | 1.83× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,903.7 | 3,227.0 | 1.83× faster |
| expm1 | 3 elements | 382.4 | 209.0 | 1.83× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,850.5 | 7,017.3 | 1.83× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,655.4 | 6,907.0 | 1.83× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 855.4 | 466.8 | 1.83× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,547.7 | 4,119.1 | 1.83× faster |
| size | 3 elements | 219.5 | 119.8 | 1.83× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 452,005.9 | 246,616.2 | 1.83× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,163.9 | 55,134.3 | 1.83× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,587.8 | 2,500.2 | 1.83× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 451,747.4 | 246,169.4 | 1.84× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,947.8 | 7,055.2 | 1.84× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,316.6 | 3,986.5 | 1.84× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,265.9 | 1,778.7 | 1.84× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 3,114.6 | 1,695.9 | 1.84× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 35,460.0 | 19,305.5 | 1.84× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 3,126.7 | 1,702.1 | 1.84× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 537.7 | 292.6 | 1.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,095.6 | 596.0 | 1.84× faster |
| multiply | 3 elements | 375.7 | 204.3 | 1.84× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 136,263.3 | 74,064.0 | 1.84× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,547.6 | 74,142.7 | 1.84× faster |
| integer operator.add | 1,024 elements, int64 | 686.2 | 372.5 | 1.84× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 13,618.8 | 7,392.5 | 1.84× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 874.6 | 474.7 | 1.84× faster |
| subtract | 3 elements | 373.9 | 202.9 | 1.84× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,866.0 | 6,980.7 | 1.84× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 136,246.0 | 73,915.3 | 1.84× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,282.2 | 1,778.9 | 1.85× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,896.2 | 6,984.1 | 1.85× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 466,100.5 | 252,406.0 | 1.85× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,339.2 | 12,632.1 | 1.85× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,639.2 | 6,292.2 | 1.85× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,557.5 | 7,326.1 | 1.85× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,649.1 | 4,671.3 | 1.85× faster |
| log10 | 3 elements | 389.4 | 210.2 | 1.85× faster |
| log1p | 3 elements | 388.8 | 209.8 | 1.85× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,521.3 | 1,899.3 | 1.85× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,722.9 | 6,861.7 | 1.85× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 50,120.7 | 27,025.0 | 1.85× faster |
| Arguments: empty like shape | 8 × 3, float64 | 380.1 | 204.8 | 1.86× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,553.3 | 4,069.2 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 250.1 | 134.6 | 1.86× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 5,729.2 | 3,084.0 | 1.86× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,231.5 | 11,427.2 | 1.86× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 551.3 | 296.7 | 1.86× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 944.6 | 508.1 | 1.86× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 514.8 | 276.8 | 1.86× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,158.9 | 15,139.7 | 1.86× faster |
| Array method: max | 1,024 elements | 723.2 | 388.7 | 1.86× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,581.1 | 7,293.7 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,175.1 | 1,167.2 | 1.86× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 5,677.3 | 3,045.3 | 1.86× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 604.9 | 324.1 | 1.87× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 50,338.0 | 26,969.3 | 1.87× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,449.0 | 1,311.4 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,214.9 | 10,820.0 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 145,761.3 | 77,990.3 | 1.87× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,495.9 | 1,870.2 | 1.87× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,581.9 | 4,055.5 | 1.87× faster |
| log2 | 3 elements | 382.4 | 204.5 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 145,689.0 | 77,922.3 | 1.87× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 5,754.2 | 3,077.5 | 1.87× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 34,652.7 | 18,530.6 | 1.87× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,094.6 | 585.3 | 1.87× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 13,135.0 | 7,017.9 | 1.87× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,232.5 | 2,795.4 | 1.87× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 387,955.0 | 207,192.8 | 1.87× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 3,191.0 | 1,702.9 | 1.87× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 23,540.4 | 12,562.5 | 1.87× faster |
| arctan | 3 elements | 380.8 | 203.1 | 1.88× faster |
| less | 1,024 elements | 540.5 | 288.2 | 1.88× faster |
| frombuffer.writable | 3 elements | 246.4 | 131.3 | 1.88× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 6,273.1 | 3,339.5 | 1.88× faster |
| arctan2 | 3 elements | 406.8 | 216.4 | 1.88× faster |
| greater equal | 1,024 elements | 545.6 | 290.1 | 1.88× faster |
| sin out **Below 2.0×** | 8 elements | 425.9 | 226.5 | 1.88× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 7,556.4 | 4,018.0 | 1.88× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 5,756.9 | 3,060.2 | 1.88× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,101.4 | 585.4 | 1.88× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,620.9 | 11,488.9 | 1.88× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 6,847.3 | 3,635.6 | 1.88× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 544.4 | 289.0 | 1.88× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,167.4 | 4,862.8 | 1.89× faster |
| empty | 1,024 elements | 217.4 | 115.2 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,160.7 | 615.0 | 1.89× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 14,065.8 | 7,447.1 | 1.89× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,097.6 | 581.0 | 1.89× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 13,960.5 | 7,387.7 | 1.89× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 334.1 | 176.8 | 1.89× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,561.2 | 3,999.4 | 1.89× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,691.1 | 11,471.6 | 1.89× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 5,764.5 | 3,047.1 | 1.89× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,099.3 | 580.8 | 1.89× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 505.5 | 266.9 | 1.89× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 20,557.4 | 10,848.4 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,775.4 | 1,464.1 | 1.90× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,560.6 | 11,370.0 | 1.90× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,104,688.6 | 1,109,485.8 | 1.90× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,195.9 | 629.8 | 1.90× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,473.4 | 776.0 | 1.90× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,801.3 | 10,422.8 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,885.7 | 1,517.7 | 1.90× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 20,537.4 | 10,800.4 | 1.90× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,637.7 | 11,377.9 | 1.90× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,485.2 | 3,408.4 | 1.90× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 368,306.3 | 193,546.3 | 1.90× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,888.7 | 2,568.6 | 1.90× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 62,775.6 | 32,932.2 | 1.91× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,275.2 | 669.0 | 1.91× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 29,060.9 | 15,241.6 | 1.91× faster |
| less equal | 1,024 elements | 545.4 | 285.9 | 1.91× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,259.1 | 3,280.5 | 1.91× faster |
| arcsin | 3 elements | 380.5 | 199.4 | 1.91× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 6,932.8 | 3,632.5 | 1.91× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 24,653.8 | 12,900.8 | 1.91× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,735.0 | 15,033.0 | 1.91× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,253.8 | 655.0 | 1.91× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,532.1 | 3,934.7 | 1.91× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,147.4 | 4,770.3 | 1.92× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,741.4 | 6,121.4 | 1.92× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,189.4 | 12,088.4 | 1.92× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 23,273.5 | 12,126.5 | 1.92× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,433.3 | 1,267.2 | 1.92× faster |
| integer operator.subtract | 1,024 elements, int64 | 710.0 | 369.7 | 1.92× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,258.5 | 654.9 | 1.92× faster |
| exp | 3 elements | 379.5 | 197.5 | 1.92× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 20,489.9 | 10,662.1 | 1.92× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.9 | 629.8 | 1.92× faster |
| signbit | 1,024 elements | 549.4 | 285.7 | 1.92× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 5,858.7 | 3,046.2 | 1.92× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,458.0 | 758.0 | 1.92× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,539.4 | 10,670.4 | 1.92× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 374,082.4 | 194,330.6 | 1.92× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,109.1 | 576.1 | 1.93× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 491.4 | 255.2 | 1.93× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,067.1 | 13,011.4 | 1.93× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 389,197.2 | 201,965.2 | 1.93× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,791.1 | 5,080.6 | 1.93× faster |
| log | 3 elements | 385.1 | 199.7 | 1.93× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 16,412.9 | 8,505.4 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,260.7 | 653.3 | 1.93× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,271.8 | 659.0 | 1.93× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 374,325.0 | 193,966.8 | 1.93× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 20,065.4 | 10,392.9 | 1.93× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 52,652.4 | 27,270.7 | 1.93× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 609.8 | 315.8 | 1.93× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 115,829.1 | 59,900.5 | 1.93× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,271.0 | 656.4 | 1.94× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,632.5 | 1,875.4 | 1.94× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,721.6 | 1,920.5 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 52,631.0 | 27,153.6 | 1.94× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 4,886.3 | 2,519.4 | 1.94× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 24,983.1 | 12,870.3 | 1.94× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,298.0 | 1,183.5 | 1.94× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,183.6 | 609.4 | 1.94× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,417.7 | 2,788.6 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 594.6 | 305.7 | 1.95× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,796,634.8 | 2,466,097.4 | 1.95× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 925.3 | 475.6 | 1.95× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 154,698.3 | 79,496.3 | 1.95× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,461.1 | 750.7 | 1.95× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,212.0 | 622.8 | 1.95× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 154,335.0 | 79,288.7 | 1.95× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,327.8 | 3,763.9 | 1.95× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 49,915.4 | 25,628.0 | 1.95× faster |
| rint | 1,024 elements | 677.0 | 347.4 | 1.95× faster |
| greater | 1,024 elements | 561.0 | 287.8 | 1.95× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 115,734.9 | 59,367.8 | 1.95× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,900.4 | 4,563.7 | 1.95× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,323.1 | 4,265.7 | 1.95× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 50,155.0 | 25,698.0 | 1.95× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 52,471.3 | 26,847.0 | 1.95× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 736.5 | 376.7 | 1.95× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,654,699.2 | 2,380,841.2 | 1.96× faster |
| equal | 1,024 elements | 563.1 | 287.8 | 1.96× faster |
| Column-major output: less | 16 × 8, float64, transposed | 566.4 | 289.4 | 1.96× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 499.6 | 255.1 | 1.96× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 52,694.7 | 26,908.7 | 1.96× faster |
| cumprod | 1,024 elements | 5,106.3 | 2,606.3 | 1.96× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,687.8 | 1,880.6 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 292.0 | 148.6 | 1.96× faster |
| Column-major output: square | 16 × 8, float64, transposed | 554.3 | 282.1 | 1.97× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,126.9 | 572.5 | 1.97× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,602.0 | 1,829.5 | 1.97× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 145,505.3 | 73,901.7 | 1.97× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,236.3 | 627.6 | 1.97× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 154,510.0 | 78,426.0 | 1.97× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,302.0 | 2,691.0 | 1.97× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 367,680.7 | 186,571.5 | 1.97× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 154,308.0 | 78,285.3 | 1.97× faster |
| all | 1,024 elements | 1,978.4 | 1,003.6 | 1.97× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 133,763.7 | 67,840.6 | 1.97× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 381,117.6 | 193,240.0 | 1.97× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 333,193.6 | 168,836.4 | 1.97× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,444.7 | 1,745.1 | 1.97× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 87,451.0 | 44,282.0 | 1.97× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 145,978.7 | 73,904.7 | 1.98× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,956.3 | 1,496.6 | 1.98× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,656.6 | 1,851.0 | 1.98× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,968.7 | 1,502.8 | 1.98× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 135,083.3 | 68,239.0 | 1.98× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 5,018.4 | 2,532.3 | 1.98× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,057,068.6 | 1,037,962.0 | 1.98× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,297.8 | 654.8 | 1.98× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,968.7 | 1,497.6 | 1.98× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,445.4 | 728.6 | 1.98× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 937.4 | 472.5 | 1.98× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,812.3 | 1,920.5 | 1.99× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 927.2 | 466.8 | 1.99× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 976.4 | 491.4 | 1.99× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,649.4 | 1,836.7 | 1.99× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,414.8 | 711.8 | 1.99× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 533.7 | 268.4 | 1.99× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,217.5 | 4,634.4 | 1.99× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,749.5 | 1,884.1 | 1.99× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,277.3 | 641.0 | 1.99× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,214.7 | 609.5 | 1.99× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,277.2 | 640.7 | 1.99× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,890.4 | 4,458.8 | 1.99× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,986.3 | 1,496.4 | 2.00× faster |
| abs | 1,024 elements | 592.7 | 296.8 | 2.00× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 444.1 | 222.2 | 2.00× faster |
| absolute | 1,024 elements | 592.7 | 296.5 | 2.00× faster |
| Column-major output: add | 16 × 8, int64, transposed | 569.7 | 284.6 | 2.00× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,360.2 | 4,176.1 | 2.00× faster |
| 3D vector addition | pre-existing rows | 406.1 | 202.9 | 2.00× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,203.0 | 1,599.7 | 2.00× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 94,706.9 | 47,286.6 | 2.00× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 542.7 | 270.8 | 2.00× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 616.8 | 307.7 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,977.3 | 1,484.1 | 2.01× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 981.5 | 489.2 | 2.01× faster |
| 2D vector addition | pre-existing rows | 405.0 | 201.7 | 2.01× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,118.0 | 18,485.3 | 2.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,501.5 | 3,733.9 | 2.01× faster |
| column stack | 1,024 elements | 2,671.5 | 1,329.6 | 2.01× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 639.7 | 318.1 | 2.01× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,602.7 | 2,285.9 | 2.01× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 452.3 | 224.6 | 2.01× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 901.7 | 446.7 | 2.02× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 901.3 | 446.5 | 2.02× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,686.3 | 1,825.8 | 2.02× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,304.4 | 2,127.4 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,762.9 | 1,365.2 | 2.02× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,798.6 | 9,775.3 | 2.03× faster |
| interp.periodic | 1,024 elements | 38,215.8 | 18,820.7 | 2.03× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,612.5 | 6,211.3 | 2.03× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,691.8 | 1,817.6 | 2.03× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 138,423.7 | 68,083.0 | 2.03× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,423.4 | 1,682.1 | 2.04× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,302.6 | 2,113.6 | 2.04× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 535.2 | 262.6 | 2.04× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,869,278.6 | 916,940.4 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,859.1 | 1,400.9 | 2.04× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,022.8 | 1,970.7 | 2.04× faster |
| arange: integer step | 576 elements | 774.0 | 379.0 | 2.04× faster |
| empty like | 3 elements | 283.9 | 139.0 | 2.04× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 592.1 | 289.8 | 2.04× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 436.0 | 213.3 | 2.04× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 611.4 | 299.1 | 2.04× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 10,003.6 | 4,892.7 | 2.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,163.6 | 568.9 | 2.05× faster |
| Column-major output: add | 128 × 256, float64, transposed | 13,947.2 | 6,815.7 | 2.05× faster |
| trunc | 1,024 elements | 678.4 | 331.4 | 2.05× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 9,048.2 | 4,419.0 | 2.05× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,190.3 | 8,393.7 | 2.05× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,189.7 | 8,389.1 | 2.05× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 550.2 | 268.4 | 2.05× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 545.4 | 265.9 | 2.05× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,341.8 | 654.3 | 2.05× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 548.3 | 267.4 | 2.05× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,636.3 | 1,285.1 | 2.05× faster |
| Arguments: empty like shape | 512 × 3, float64 | 438.7 | 213.8 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,003.7 | 489.1 | 2.05× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,614.4 | 2,246.7 | 2.05× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,224.7 | 10,812.2 | 2.06× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 138,156.7 | 67,183.7 | 2.06× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 623.1 | 302.9 | 2.06× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 20,022.4 | 9,730.3 | 2.06× faster |
| ndim | 1,024 elements | 179.1 | 87.0 | 2.06× faster |
| ndim | 3 elements | 179.0 | 86.8 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,347.2 | 653.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,577.2 | 764.3 | 2.06× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 516.4 | 250.0 | 2.07× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 90,213.3 | 43,660.7 | 2.07× faster |
| Output reuse: greater | 512 × 3, float64 | 726.4 | 351.4 | 2.07× faster |
| frombuffer | 3 elements | 255.2 | 123.4 | 2.07× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,107.9 | 7,791.3 | 2.07× faster |
| Output reuse: greater equal | 512 × 3, float64 | 722.3 | 349.3 | 2.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,210.9 | 585.4 | 2.07× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 31,366.5 | 15,153.8 | 2.07× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 566.6 | 273.7 | 2.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 50,223.7 | 24,237.0 | 2.07× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,663.3 | 2,247.4 | 2.08× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 90,598.3 | 43,644.0 | 2.08× faster |
| frombuffer | 1,024 elements | 256.2 | 123.3 | 2.08× faster |
| integer mod | 3 elements, int64 | 388.7 | 187.2 | 2.08× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 498.7 | 240.1 | 2.08× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,364.0 | 10,762.6 | 2.08× faster |
| integer remainder | 3 elements, int64 | 388.7 | 187.1 | 2.08× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,784.2 | 1,820.5 | 2.08× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 50,101.4 | 24,085.0 | 2.08× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 995.3 | 478.5 | 2.08× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,251.4 | 2,524.0 | 2.08× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,585.9 | 2,203.3 | 2.08× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,256.2 | 4,923.0 | 2.08× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,176.3 | 1,042.5 | 2.09× faster |
| tan | 3 elements | 342.1 | 163.8 | 2.09× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 992.6 | 475.2 | 2.09× faster |
| 3D vector subtraction | pre-existing rows | 401.8 | 192.4 | 2.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,955.2 | 1,412.9 | 2.09× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,309.4 | 2,538.3 | 2.09× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,325.0 | 1,111.5 | 2.09× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,765.2 | 1,798.6 | 2.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,612.5 | 2,203.0 | 2.09× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,334.7 | 637.4 | 2.09× faster |
| 3D vector component-wise multiplication | pre-existing rows | 405.2 | 193.3 | 2.10× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,873.6 | 6,140.8 | 2.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,329.2 | 1,587.6 | 2.10× faster |
| cos | 3 elements | 341.8 | 162.9 | 2.10× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 992.3 | 472.8 | 2.10× faster |
| Array method: flatten | 3 elements | 246.7 | 117.5 | 2.10× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 551.8 | 262.9 | 2.10× faster |
| 2D vector subtraction | pre-existing rows | 400.9 | 190.8 | 2.10× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 12,861.9 | 6,122.6 | 2.10× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,506.2 | 7,373.2 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 910.9 | 432.9 | 2.10× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,697.6 | 1,281.9 | 2.10× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,322.6 | 628.4 | 2.10× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 31,650.0 | 15,018.5 | 2.11× faster |
| Arguments: interp period | 512 elements | 16,314.4 | 7,740.7 | 2.11× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,840.9 | 1,822.1 | 2.11× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 398.4 | 188.9 | 2.11× faster |
| 2D vector component-wise multiplication | pre-existing rows | 404.5 | 191.8 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,079.6 | 511.8 | 2.11× faster |
| sin | 3 elements | 341.6 | 161.8 | 2.11× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 145,636.3 | 68,988.7 | 2.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 145,841.3 | 69,031.6 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,291.9 | 1,557.4 | 2.11× faster |
| arange: fractional step | 576 elements | 973.2 | 460.4 | 2.11× faster |
| Output reuse: isfinite | 512 × 3, float64 | 657.1 | 310.9 | 2.11× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 25,503.3 | 12,064.0 | 2.11× faster |
| Array method: copy | 3 elements | 241.0 | 113.9 | 2.12× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 616.2 | 291.1 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,563.3 | 738.2 | 2.12× faster |
| arange: descending float | 576 elements | 947.7 | 447.0 | 2.12× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 542.7 | 255.9 | 2.12× faster |
| fmin | 1,024 elements | 767.4 | 361.9 | 2.12× faster |
| Arguments: bincount weights | 8 elements | 489.4 | 230.6 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 903.0 | 425.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 426.3 | 200.6 | 2.13× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 8,966.7 | 4,216.8 | 2.13× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,982.5 | 1,870.8 | 2.13× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 25,502.7 | 11,980.0 | 2.13× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 63,283.4 | 29,722.2 | 2.13× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,349.7 | 9,553.8 | 2.13× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,065.6 | 500.1 | 2.13× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,856.5 | 1,809.2 | 2.13× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,345.6 | 4,847.8 | 2.13× faster |
| random.uniform | 1,024 elements | 7,866.6 | 3,684.8 | 2.13× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 173,801.0 | 81,392.5 | 2.14× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,620.5 | 1,226.4 | 2.14× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,264.5 | 10,410.6 | 2.14× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,445.2 | 4,881.9 | 2.14× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,688.0 | 10,118.9 | 2.14× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 173,952.8 | 81,065.8 | 2.15× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,072.2 | 499.6 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,057.6 | 1,885.6 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 465.1 | 216.1 | 2.15× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,222.4 | 95,821.2 | 2.15× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,507.0 | 9,993.2 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,029.0 | 1,871.1 | 2.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,174.1 | 545.0 | 2.15× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,055,645.8 | 1,882,180.0 | 2.15× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 583.6 | 270.7 | 2.16× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,666.4 | 10,047.8 | 2.16× faster |
| arccos | 3 elements | 336.6 | 156.0 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 901.7 | 418.0 | 2.16× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,348.4 | 95,580.4 | 2.16× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 306,348.6 | 141,832.0 | 2.16× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,131.0 | 986.5 | 2.16× faster |
| integer less equal | 1,024 elements, int64 | 660.1 | 305.5 | 2.16× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,437.2 | 9,917.5 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,235.5 | 1,958.8 | 2.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,231.6 | 1,956.5 | 2.16× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,706.4 | 10,497.0 | 2.16× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 29,001.7 | 13,404.1 | 2.16× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,742.3 | 805.1 | 2.16× faster |
| integer operator.power | 3 elements, int64 | 392.5 | 181.2 | 2.17× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 128,356.3 | 59,266.3 | 2.17× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 481.5 | 222.3 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 389.3 | 179.8 | 2.17× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 128,060.3 | 59,059.7 | 2.17× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 744,363.8 | 343,219.4 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,057.8 | 487.7 | 2.17× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 315,703.6 | 145,487.6 | 2.17× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 469.2 | 216.1 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,096.5 | 504.9 | 2.17× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 12,397.4 | 5,708.4 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 538.6 | 247.9 | 2.17× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 307,382.4 | 141,465.0 | 2.17× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,613.7 | 1,202.7 | 2.17× faster |
| integer less | 1,024 elements, int64 | 648.9 | 298.5 | 2.17× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 128,038.3 | 58,906.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,044.6 | 479.7 | 2.18× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 129,645.3 | 59,450.0 | 2.18× faster |
| power | 3 elements | 416.9 | 191.0 | 2.18× faster |
| pow | 3 elements | 417.3 | 191.2 | 2.18× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,497.6 | 685.8 | 2.18× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 743,351.6 | 340,384.8 | 2.18× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,245.9 | 10,176.9 | 2.19× faster |
| integer greater equal | 1,024 elements, int64 | 654.3 | 299.0 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 460.6 | 210.3 | 2.19× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 22,919.1 | 10,463.9 | 2.19× faster |
| integer greater | 1,024 elements, int64 | 656.4 | 299.3 | 2.19× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,900.3 | 2,234.0 | 2.19× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 621.5 | 283.3 | 2.19× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 11,846.0 | 5,397.1 | 2.19× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 23,039.1 | 10,494.7 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 580.6 | 264.5 | 2.20× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,316.5 | 1,055.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,053.3 | 479.6 | 2.20× faster |
| Array method: astype | 3 elements | 312.8 | 142.3 | 2.20× faster |
| operator.divmod | 3 elements | 976.0 | 443.6 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,092.4 | 496.4 | 2.20× faster |
| integer divmod | 3 elements, int64 | 918.6 | 417.5 | 2.20× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,566.8 | 1,166.3 | 2.20× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,207.1 | 4,633.4 | 2.20× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.4 | 172.2 | 2.20× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,313.5 | 1,503.5 | 2.20× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,273.4 | 1,030.0 | 2.21× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,954.8 | 3,150.9 | 2.21× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,073.3 | 9,535.6 | 2.21× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,102.8 | 498.7 | 2.21× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,222.7 | 552.8 | 2.21× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 36,868.9 | 16,669.4 | 2.21× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,034.8 | 1,822.7 | 2.21× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,034.2 | 16,723.2 | 2.21× faster |
| integer maximum | 1,024 elements, int64 | 794.2 | 358.4 | 2.22× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,007.3 | 7,673.2 | 2.22× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 72,662.3 | 32,779.1 | 2.22× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,766.0 | 1,698.3 | 2.22× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,642.3 | 8,406.3 | 2.22× faster |
| Array method: flatten | 1,024 elements | 417.5 | 188.2 | 2.22× faster |
| searchsorted | 1,024 elements | 13,644.3 | 6,148.5 | 2.22× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,284.3 | 1,028.6 | 2.22× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,133.5 | 960.2 | 2.22× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 5,007.6 | 2,251.4 | 2.22× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,824.3 | 1,717.5 | 2.23× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,542.9 | 2,039.3 | 2.23× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,105,927.8 | 496,139.8 | 2.23× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,572.0 | 1,153.4 | 2.23× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 72,937.7 | 32,644.1 | 2.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,092.8 | 489.1 | 2.23× faster |
| floor divide | 1,024 elements | 9,432.9 | 4,213.7 | 2.24× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 925.4 | 413.3 | 2.24× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 588,653.6 | 262,669.0 | 2.24× faster |
| Array method: copy | 1,024 elements | 409.1 | 182.5 | 2.24× faster |
| multiply | 1,024 elements | 791.3 | 352.8 | 2.24× faster |
| concatenate | 3 elements | 582.4 | 259.3 | 2.25× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,344.2 | 1,043.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,076.9 | 479.0 | 2.25× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 83,916.7 | 37,326.3 | 2.25× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,291.1 | 1,463.7 | 2.25× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,857.5 | 1,715.4 | 2.25× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,830.6 | 1,702.5 | 2.25× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,349.7 | 1,043.7 | 2.25× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 573.7 | 254.5 | 2.25× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,685.6 | 5,181.4 | 2.26× faster |
| Output reuse: add | 8 × 3, float64 | 548.5 | 243.1 | 2.26× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,747.8 | 5,203.2 | 2.26× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 34,077.8 | 15,083.5 | 2.26× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 605.7 | 267.8 | 2.26× faster |
| reshape | 1,024 elements | 630.5 | 278.8 | 2.26× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,386.7 | 1,055.1 | 2.26× faster |
| where(condition): 1d | 8 elements | 372.3 | 164.5 | 2.26× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,366.5 | 1,045.6 | 2.26× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 319,917.6 | 141,278.8 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.0 | 473.3 | 2.26× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,472.8 | 9,036.4 | 2.27× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,726.9 | 3,410.5 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 598.0 | 263.9 | 2.27× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,021.2 | 1,774.6 | 2.27× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,730.7 | 3,409.4 | 2.27× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,245.4 | 8,928.5 | 2.27× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,595.7 | 5,112.4 | 2.27× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,315,542.2 | 1,019,671.8 | 2.27× faster |
| integer operator.less equal | 1,024 elements, int64 | 679.2 | 299.0 | 2.27× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,753.5 | 7,375.9 | 2.27× faster |
| fmax | 1,024 elements | 816.8 | 359.6 | 2.27× faster |
| argmax | 1,024 elements | 1,151.0 | 506.5 | 2.27× faster |
| unravel index | 3 elements | 790.7 | 347.9 | 2.27× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,728.2 | 7,351.3 | 2.28× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 37,497.1 | 16,472.9 | 2.28× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 543.8 | 238.8 | 2.28× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 569.9 | 250.2 | 2.28× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,391.4 | 8,952.4 | 2.28× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 526.9 | 231.2 | 2.28× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,383.6 | 1,045.7 | 2.28× faster |
| integer absolute | 1,024 elements, int64 | 598.2 | 262.4 | 2.28× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,329,244.2 | 1,021,098.2 | 2.28× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 17,087.8 | 7,482.0 | 2.28× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,612.6 | 9,021.1 | 2.28× faster |
| fromiter | 3 elements | 562.5 | 246.1 | 2.29× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 8,235.3 | 3,602.3 | 2.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 17,099.5 | 7,478.8 | 2.29× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,069.3 | 467.6 | 2.29× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,434.7 | 4,562.5 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.3 | 470.6 | 2.29× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,311.8 | 1,006.6 | 2.30× faster |
| radians | 3 elements | 328.7 | 143.1 | 2.30× faster |
| integer multiply | 1,024 elements, int64 | 719.6 | 312.9 | 2.30× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 455.0 | 197.7 | 2.30× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,311.1 | 569.6 | 2.30× faster |
| Arguments: fromiter count | 8 Python integers | 679.0 | 294.8 | 2.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,068.5 | 463.1 | 2.31× faster |
| integer operator.less | 1,024 elements, int64 | 681.6 | 295.4 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,089.8 | 472.2 | 2.31× faster |
| Output reuse: multiply | 8 × 3, float64 | 548.4 | 237.5 | 2.31× faster |
| square | 1,024 elements | 685.0 | 296.6 | 2.31× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,475.8 | 4,524.9 | 2.32× faster |
| integer operator.greater | 1,024 elements, int64 | 683.4 | 294.9 | 2.32× faster |
| deg2rad | 3 elements | 328.1 | 141.6 | 2.32× faster |
| signbit | 3 elements | 369.9 | 159.6 | 2.32× faster |
| degrees | 3 elements | 328.2 | 141.6 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,605.0 | 1,986.6 | 2.32× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,720.8 | 1,604.9 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,093.2 | 471.3 | 2.32× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 12,020.0 | 5,180.8 | 2.32× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,944.2 | 1,699.8 | 2.32× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,016.1 | 437.7 | 2.32× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 13,372.6 | 5,758.4 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,015.8 | 437.4 | 2.32× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,199.1 | 516.3 | 2.32× faster |
| rad2deg | 3 elements | 329.8 | 141.9 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,614.2 | 1,985.1 | 2.32× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,469.0 | 16,539.7 | 2.33× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 12,697.8 | 5,457.1 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 939.2 | 403.6 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,809.9 | 8,082.5 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,083.0 | 465.3 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,490.8 | 1,069.7 | 2.33× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,740.7 | 1,606.2 | 2.33× faster |
| floor | 3 elements | 344.6 | 147.8 | 2.33× faster |
| Arguments: astype dtype | 8 × 3, float64 | 365.6 | 156.7 | 2.33× faster |
| array | 3 elements | 318.9 | 136.7 | 2.33× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,745.3 | 1,605.2 | 2.33× faster |
| integer operator.greater equal | 1,024 elements, int64 | 688.2 | 294.9 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,828.0 | 1,640.5 | 2.33× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,742.4 | 1,603.6 | 2.33× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,385.4 | 2,306.3 | 2.34× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,918.0 | 1,677.5 | 2.34× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,183.1 | 3,931.6 | 2.34× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 8,223.9 | 3,517.5 | 2.34× faster |
| Output reuse: not equal | 512 × 3, float64 | 717.2 | 306.7 | 2.34× faster |
| isnan | 3 elements | 382.6 | 163.6 | 2.34× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 498.8 | 213.1 | 2.34× faster |
| Output reuse: less | 512 × 3, float64 | 720.0 | 307.3 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,859.9 | 8,030.0 | 2.35× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 28,889.0 | 12,297.5 | 2.35× faster |
| Output reuse: subtract | 8 × 3, float64 | 553.1 | 235.4 | 2.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 341.9 | 145.4 | 2.35× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 35,252.1 | 14,969.6 | 2.35× faster |
| sqrt out | 8 elements | 368.1 | 156.3 | 2.36× faster |
| Output reuse: less equal | 512 × 3, float64 | 718.3 | 304.8 | 2.36× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 84,066.7 | 35,669.7 | 2.36× faster |
| integer minimum | 1,024 elements, int64 | 813.5 | 345.2 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,654.6 | 1,974.2 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,835.5 | 3,746.1 | 2.36× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 615.0 | 260.7 | 2.36× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,249.0 | 2,223.3 | 2.36× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,932.0 | 5,476.4 | 2.36× faster |
| Output reuse: square | 512 × 3, float64 | 724.0 | 306.5 | 2.36× faster |
| Output reuse: equal | 512 × 3, float64 | 719.8 | 304.3 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,679.5 | 1,976.5 | 2.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,084.3 | 457.9 | 2.37× faster |
| Output reuse: clip | 512 × 3, float64 | 2,369.5 | 1,000.3 | 2.37× faster |
| isnan | 1,024 elements | 579.5 | 244.6 | 2.37× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,779.1 | 7,082.1 | 2.37× faster |
| atleast 1d | 3 elements | 243.2 | 102.6 | 2.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,800.7 | 7,085.8 | 2.37× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,466.7 | 618.5 | 2.37× faster |
| hypot | 3 elements | 381.7 | 160.7 | 2.37× faster |
| atleast 1d | 1,024 elements | 242.8 | 102.2 | 2.38× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,327.5 | 979.5 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,075.1 | 452.4 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 833.4 | 350.6 | 2.38× faster |
| operator.right shift | 1,024 elements | 752.4 | 316.5 | 2.38× faster |
| squared distance | 1,024 elements | 1,548.2 | 651.2 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,696.7 | 1,554.2 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 834.3 | 350.7 | 2.38× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 29,546.9 | 12,409.4 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,147.3 | 481.5 | 2.38× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 707.5 | 296.7 | 2.38× faster |
| ceil | 3 elements | 339.7 | 142.3 | 2.39× faster |
| integer operator.remainder | 3 elements, int64 | 412.0 | 172.5 | 2.39× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 39,982.4 | 16,740.9 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,213.5 | 3,857.0 | 2.39× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 29,340.1 | 12,267.8 | 2.39× faster |
| rint | 3 elements | 366.7 | 153.2 | 2.39× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,081.4 | 16,740.9 | 2.39× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,748,642.0 | 1,147,844.0 | 2.39× faster |
| empty like | 1,024 elements | 345.0 | 144.0 | 2.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,890.6 | 2,041.6 | 2.40× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,528.6 | 1,471.9 | 2.40× faster |
| transpose | 1 × 3 | 365.7 | 152.4 | 2.40× faster |
| integer equal | 1,024 elements, int64 | 578.3 | 241.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,912.5 | 7,465.5 | 2.40× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 893.4 | 372.3 | 2.40× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,009.9 | 16,672.4 | 2.40× faster |
| transpose | 16 × 64 | 364.9 | 151.8 | 2.40× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 799,479.4 | 332,568.6 | 2.40× faster |
| integer operator.multiply | 1,024 elements, int64 | 795.8 | 331.0 | 2.40× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,194.0 | 16,694.0 | 2.41× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,764.6 | 732.7 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,090.0 | 452.4 | 2.41× faster |
| arange: float stop | 576 elements | 989.0 | 410.1 | 2.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,502.7 | 1,037.4 | 2.41× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,774.5 | 1,149.9 | 2.41× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,918.3 | 3,696.0 | 2.41× faster |
| isfinite | 3 elements | 383.5 | 158.9 | 2.41× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,204.8 | 498.6 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,085.9 | 449.2 | 2.42× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,441.8 | 1,423.4 | 2.42× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 84,507.0 | 34,948.3 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,775.7 | 1,560.5 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,107.9 | 7,478.5 | 2.42× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,471.3 | 4,737.2 | 2.42× faster |
| isinf | 3 elements | 383.8 | 158.5 | 2.42× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 30,296.9 | 12,485.6 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,090.9 | 449.3 | 2.43× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 537.3 | 221.2 | 2.43× faster |
| atleast 2d | 1,024 elements | 465.5 | 191.6 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,637.6 | 7,667.6 | 2.43× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 559.4 | 230.1 | 2.43× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 31,648.5 | 13,014.6 | 2.43× faster |
| bincount | 3 elements | 373.1 | 153.1 | 2.44× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,203.4 | 493.5 | 2.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,566.0 | 642.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,763.2 | 1,952.4 | 2.44× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,154.7 | 473.3 | 2.44× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 31,363.5 | 12,841.9 | 2.44× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 631.5 | 258.5 | 2.44× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,510.7 | 4,300.0 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 880.0 | 359.8 | 2.45× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,312.3 | 4,211.7 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,029.0 | 420.2 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,819.2 | 1,559.6 | 2.45× faster |
| atleast 2d | 3 elements | 466.1 | 190.2 | 2.45× faster |
| shape | 3 elements | 203.2 | 82.9 | 2.45× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,078.6 | 3,294.3 | 2.45× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,035.9 | 4,499.9 | 2.45× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,723.3 | 3,963.2 | 2.45× faster |
| Array protocol: unpickle | 3 int64 elements | 2,771.5 | 1,129.5 | 2.45× faster |
| isscalar | 3 elements | 677.7 | 276.2 | 2.45× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,598.6 | 1,464.7 | 2.46× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,980.7 | 1,620.2 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,530.0 | 7,943.9 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.5 | 453.6 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.1 | 453.2 | 2.46× faster |
| bitwise not | 3 elements | 330.0 | 134.1 | 2.46× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,129.5 | 459.0 | 2.46× faster |
| invert | 3 elements | 329.6 | 133.9 | 2.46× faster |
| isscalar | 1,024 elements | 677.5 | 275.1 | 2.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 619.5 | 251.5 | 2.46× faster |
| bitwise invert | 3 elements | 330.2 | 134.0 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 892.2 | 362.0 | 2.46× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,032.4 | 3,659.7 | 2.47× faster |
| shape | 1,024 elements | 202.8 | 82.2 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,165.0 | 8,166.5 | 2.47× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,043.1 | 3,255.5 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,977.9 | 1,205.3 | 2.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 356.6 | 144.3 | 2.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,770.3 | 1,929.0 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,098.1 | 443.8 | 2.47× faster |
| result type | 3 elements | 183.4 | 74.1 | 2.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,414.5 | 571.1 | 2.48× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,169.8 | 3,297.6 | 2.48× faster |
| result type | 1,024 elements | 183.3 | 74.0 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,019.2 | 411.2 | 2.48× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,103.9 | 1,655.6 | 2.48× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 402.0 | 162.1 | 2.48× faster |
| interp.unordered | 3 elements | 806.6 | 325.2 | 2.48× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,054.9 | 3,245.5 | 2.48× faster |
| Output reuse: invert | 512 × 3, int64 | 622.8 | 250.9 | 2.48× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 18,565.0 | 7,472.9 | 2.48× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,454.1 | 1,390.2 | 2.48× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,398.7 | 36,381.3 | 2.48× faster |
| integer not equal | 1,024 elements, int64 | 609.9 | 245.4 | 2.49× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,226.2 | 3,712.2 | 2.49× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 836.9 | 336.7 | 2.49× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,163.3 | 17,361.6 | 2.49× faster |
| trunc | 3 elements | 379.7 | 152.7 | 2.49× faster |
| 3D vector component-wise division | pre-existing rows | 391.4 | 157.4 | 2.49× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,145.2 | 17,343.5 | 2.49× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 578,700.6 | 232,439.6 | 2.49× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,745.7 | 1,102.8 | 2.49× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 919.6 | 369.2 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 762.3 | 306.0 | 2.49× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 706,336.4 | 283,497.6 | 2.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,973.0 | 1,594.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 754.3 | 302.4 | 2.49× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,043.6 | 17,248.9 | 2.50× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,116,025.8 | 847,863.4 | 2.50× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,472.6 | 4,596.9 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,280.5 | 513.0 | 2.50× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,525.5 | 1,412.1 | 2.50× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 90,616.0 | 36,263.6 | 2.50× faster |
| logical and | 3 elements | 378.8 | 151.6 | 2.50× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 298,071.2 | 119,222.0 | 2.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 88,881.7 | 35,543.7 | 2.50× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,502.7 | 1,000.6 | 2.50× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,174.4 | 17,256.6 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,194.7 | 477.3 | 2.50× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 703.1 | 280.9 | 2.50× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 87,795.7 | 35,048.7 | 2.50× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 294,998.4 | 117,740.8 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,238.5 | 7,277.5 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,032.1 | 411.6 | 2.51× faster |
| where(condition): 2d | 512 × 2 | 5,502.5 | 2,193.7 | 2.51× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,155.5 | 459.4 | 2.52× faster |
| matmul | 1,024 elements | 824.9 | 327.7 | 2.52× faster |
| fmin.different | 1,024 elements | 760.5 | 301.9 | 2.52× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,329.1 | 3,305.1 | 2.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,964.0 | 1,572.0 | 2.52× faster |
| copysign | 3 elements | 405.7 | 160.9 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 763.7 | 302.6 | 2.52× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,233.7 | 1,677.0 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,064.3 | 421.6 | 2.52× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,064.0 | 421.5 | 2.52× faster |
| operator.floordiv | 3 elements | 417.8 | 165.5 | 2.53× faster |
| logical and | 1,024 elements | 1,603.7 | 635.0 | 2.53× faster |
| frombuffer.offset | 3 elements | 480.1 | 190.0 | 2.53× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,808.4 | 1,506.0 | 2.53× faster |
| sign | 3 elements | 341.9 | 135.2 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 904.3 | 357.5 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,540.3 | 1,399.3 | 2.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,710.0 | 1,466.2 | 2.53× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 609,067.2 | 240,634.0 | 2.53× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,464.7 | 8,863.9 | 2.53× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 558,533.0 | 220,367.6 | 2.53× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,608.6 | 8,918.3 | 2.54× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,834.5 | 1,512.0 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,153.0 | 454.5 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 887.6 | 349.5 | 2.54× faster |
| 2D vector component-wise division | pre-existing rows | 391.1 | 154.0 | 2.54× faster |
| frombuffer.offset | 1,024 elements | 480.8 | 189.3 | 2.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,966.1 | 1,167.6 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,094.4 | 2,005.3 | 2.54× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,279.5 | 503.4 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,460.3 | 2,147.9 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,088.7 | 427.7 | 2.55× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,036.4 | 1,585.8 | 2.55× faster |
| count nonzero | 16,384 values, packed bool | 1,021.9 | 401.4 | 2.55× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 44,131.0 | 17,331.1 | 2.55× faster |
| diagonal | 32 × 32 | 607.7 | 238.4 | 2.55× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,697.8 | 2,627.7 | 2.55× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,699.5 | 2,627.8 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,602.9 | 7,682.4 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,125.4 | 2,007.9 | 2.55× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 900.2 | 352.6 | 2.55× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,539.1 | 217,059.7 | 2.55× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,997.8 | 216,841.7 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,188.0 | 1,638.5 | 2.56× faster |
| interp | 3 elements | 806.8 | 315.6 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,593.0 | 7,271.0 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 584.8 | 228.6 | 2.56× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,158.4 | 2,015.2 | 2.56× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 890,980.4 | 347,835.6 | 2.56× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 360,768.6 | 140,821.5 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 761.7 | 297.3 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 888.6 | 346.4 | 2.56× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,058.3 | 1,971.6 | 2.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,076.6 | 1,978.7 | 2.57× faster |
| where | 1,024 elements | 1,697.2 | 661.2 | 2.57× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,320.1 | 3,241.2 | 2.57× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 39,983.6 | 15,571.9 | 2.57× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,002.4 | 15,572.3 | 2.57× faster |
| where(condition): 2d | 8 × 2 | 659.0 | 256.4 | 2.57× faster |
| diagonal | 1 × 3 | 609.5 | 237.1 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,524.4 | 2,147.5 | 2.57× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 39,931.9 | 15,521.7 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,005.8 | 1,168.3 | 2.57× faster |
| where(condition): 1d | 512 elements | 1,460.0 | 567.3 | 2.57× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,856.1 | 3,052.7 | 2.57× faster |
| reshape | 3 elements | 669.8 | 260.3 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 589.1 | 228.8 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,021.7 | 396.7 | 2.58× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 39,859.3 | 15,473.6 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,079.7 | 419.1 | 2.58× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 390,839.9 | 151,679.6 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.6 | 429.7 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,079.5 | 418.3 | 2.58× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 39,794.0 | 15,401.5 | 2.58× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,441.2 | 944.6 | 2.58× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 39,781.2 | 15,392.4 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 906.1 | 350.1 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,294.4 | 1,657.5 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,153.0 | 445.0 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,183.6 | 456.7 | 2.59× faster |
| squared length | 16,384 values, packed bool | 1,021.5 | 394.1 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 896.8 | 345.6 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,694.0 | 7,204.0 | 2.59× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,106.4 | 3,508.4 | 2.60× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 31,258.0 | 12,040.3 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 839.4 | 323.3 | 2.60× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,222.4 | 855.8 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 903.7 | 347.9 | 2.60× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,468.6 | 4,028.5 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 841.4 | 323.4 | 2.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.5 | 434.7 | 2.60× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,837.5 | 3,009.4 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,381.0 | 1,682.1 | 2.60× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 44,909.5 | 17,237.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 828.3 | 317.9 | 2.61× faster |
| Output reuse: concatenate | 8 × 3, float64 | 699.8 | 268.5 | 2.61× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 31,257.6 | 11,993.5 | 2.61× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 24,670.2 | 9,464.0 | 2.61× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,415.2 | 5,529.3 | 2.61× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,208.4 | 2,381.0 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,732.6 | 664.5 | 2.61× faster |
| minimum | 1,024 elements | 692.6 | 265.6 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,257.5 | 2,016.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,685.0 | 9,460.0 | 2.61× faster |
| integer operator.equal | 1,024 elements, int64 | 615.6 | 235.8 | 2.61× faster |
| maximum | 1,024 elements | 691.5 | 264.8 | 2.61× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,753.8 | 3,734.8 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 639.1 | 244.7 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,130.3 | 432.7 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,709.5 | 9,838.5 | 2.61× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,057.5 | 404.6 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 760.6 | 291.0 | 2.61× faster |
| Output reuse: radians | 8 × 3, float64 | 343.0 | 131.2 | 2.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 639.9 | 244.6 | 2.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,175.5 | 449.0 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 910.1 | 347.6 | 2.62× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,607.3 | 8,634.2 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 920.6 | 351.5 | 2.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,093.1 | 417.2 | 2.62× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 173,836.2 | 66,314.7 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,335.9 | 1,654.0 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 912.6 | 348.1 | 2.62× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,009.1 | 2,672.9 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 909.9 | 346.7 | 2.62× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 778.0 | 296.4 | 2.62× faster |
| squeeze | 1 × 3 | 286.9 | 109.3 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,985.0 | 1,517.5 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.5 | 342.9 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,753.5 | 667.7 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 969.5 | 369.1 | 2.63× faster |
| Output reuse: add | 32,768 elements, packed float64 | 17,393.1 | 6,615.0 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,634.8 | 1,381.0 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 836.3 | 317.6 | 2.63× faster |
| integer negative | 3 elements, int64 | 348.4 | 132.3 | 2.63× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,139.2 | 1,951.5 | 2.63× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,379.3 | 523.8 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,307.1 | 2,013.1 | 2.64× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,034.2 | 2,663.7 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,890.5 | 6,394.5 | 2.64× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 622.9 | 235.8 | 2.64× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,363.9 | 12,248.8 | 2.64× faster |
| fabs | 3 elements | 375.0 | 141.9 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,384.5 | 2,037.4 | 2.64× faster |
| copysign | 1,024 elements | 1,320.0 | 499.4 | 2.64× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 173,749.3 | 65,725.6 | 2.64× faster |
| integer minimum | 3 elements, int64 | 376.7 | 142.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,104.2 | 417.3 | 2.65× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,840.3 | 695.1 | 2.65× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,272,289.0 | 857,487.6 | 2.65× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,459.4 | 12,249.0 | 2.65× faster |
| arange | 3 elements | 355.3 | 134.0 | 2.65× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 834.5 | 314.3 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,568.5 | 8,859.0 | 2.66× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,221.0 | 458.6 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,199.0 | 7,208.0 | 2.66× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,874.4 | 2,579.8 | 2.66× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,278.6 | 479.6 | 2.67× faster |
| Output reuse: isnan | 512 × 3, float64 | 604.0 | 226.5 | 2.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 774.6 | 290.5 | 2.67× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,791.1 | 1,421.3 | 2.67× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 390,498.3 | 146,362.2 | 2.67× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,759.4 | 659.3 | 2.67× faster |
| flip | 1,024 elements | 412.2 | 154.4 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,523.5 | 6,937.5 | 2.67× faster |
| flip | 3 elements | 412.8 | 154.6 | 2.67× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,909.1 | 714.9 | 2.67× faster |
| fmax | 3 elements | 434.7 | 162.6 | 2.67× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,280.2 | 1,600.0 | 2.68× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,236.1 | 1,957.3 | 2.68× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,057.1 | 395.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,451.5 | 2,035.0 | 2.68× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,051.1 | 3,374.1 | 2.68× faster |
| integer abs | 3 elements, int64 | 333.8 | 124.4 | 2.68× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 918.7 | 342.3 | 2.68× faster |
| fmin | 3 elements | 437.1 | 162.9 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 400.0 | 149.0 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 915.1 | 340.9 | 2.68× faster |
| integer absolute | 3 elements, int64 | 334.1 | 124.4 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,192.0 | 1,188.0 | 2.69× faster |
| count nonzero | 3 elements | 268.5 | 99.8 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,129.5 | 1,162.9 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,925.5 | 1,456.9 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,840.5 | 8,844.0 | 2.70× faster |
| isclose | 128 × 128, strided float64, broadcast column | 69,632.2 | 25,820.1 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,143.0 | 423.7 | 2.70× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,778,395.0 | 1,029,720.6 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 899.9 | 333.1 | 2.70× faster |
| bitwise not | 1,024 elements | 543.6 | 201.2 | 2.70× faster |
| right shift | 1,024 elements | 754.4 | 279.2 | 2.70× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,023.9 | 378.6 | 2.70× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,061.4 | 1,501.7 | 2.70× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,986.8 | 1,474.0 | 2.70× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,126.1 | 2,264.7 | 2.71× faster |
| bitwise or | 1,024 elements | 679.6 | 251.2 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,748.5 | 9,139.5 | 2.71× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,958.9 | 1,092.3 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,191.5 | 1,178.0 | 2.71× faster |
| bitwise invert | 1,024 elements | 543.9 | 200.7 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,063.2 | 1,496.9 | 2.71× faster |
| integer operator.not equal | 1,024 elements, int64 | 642.5 | 236.7 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,154.4 | 425.0 | 2.72× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,065.0 | 1,494.8 | 2.72× faster |
| arange | 1,024 elements | 658.4 | 241.9 | 2.72× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,646.4 | 1,339.4 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,142.5 | 419.5 | 2.72× faster |
| dot | 1,024 elements | 630.5 | 231.5 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,090.9 | 1,501.8 | 2.72× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,097.5 | 1,504.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,083.9 | 397.6 | 2.73× faster |
| around.decimals | 3 elements | 2,282.3 | 836.9 | 2.73× faster |
| nonzero | 3 elements | 529.6 | 194.2 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,661.0 | 6,475.5 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,114.8 | 408.8 | 2.73× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,880.5 | 1,422.5 | 2.73× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 206,853.5 | 75,786.1 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,579.0 | 9,369.5 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 893.3 | 327.1 | 2.73× faster |
| minimum | 3 elements | 386.1 | 141.3 | 2.73× faster |
| Arguments: bincount weights | 512 elements | 1,017.1 | 372.2 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,298.4 | 1,572.2 | 2.73× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,805,074.6 | 1,025,711.4 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,127.5 | 1,508.3 | 2.74× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,415.0 | 1,247.4 | 2.74× faster |
| column stack | 3 elements | 1,557.4 | 568.2 | 2.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,112.8 | 1,499.9 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,299.0 | 1,567.3 | 2.74× faster |
| allclose | 128 × 128, strided float64, broadcast column | 71,898.2 | 26,211.5 | 2.74× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,219.7 | 2,996.5 | 2.74× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,570.6 | 572.3 | 2.74× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 892.5 | 325.2 | 2.74× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,405.1 | 3,426.3 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 640.3 | 233.2 | 2.75× faster |
| maximum | 3 elements | 387.8 | 141.0 | 2.75× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,136.9 | 3,322.4 | 2.75× faster |
| Output reuse: logical not | 8 × 3, float64 | 341.5 | 124.2 | 2.75× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,599.4 | 2,034.9 | 2.75× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,222.7 | 3,351.5 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 997.8 | 362.5 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 894.4 | 324.9 | 2.75× faster |
| integer divide | 3 elements, int64 | 825.1 | 299.7 | 2.75× faster |
| round.decimals | 3 elements | 2,301.8 | 836.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,186.1 | 430.7 | 2.75× faster |
| integer true divide | 3 elements, int64 | 825.8 | 299.7 | 2.76× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 15,448.0 | 5,597.5 | 2.76× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,984.8 | 2,892.6 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,187.5 | 9,117.9 | 2.76× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,616.2 | 2,032.8 | 2.76× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,816.7 | 1,019.2 | 2.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 12,504.6 | 4,521.8 | 2.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,277.4 | 1,546.5 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 890.9 | 322.0 | 2.77× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 599.1 | 216.4 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,752.1 | 993.7 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,142.6 | 1,495.6 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 942.0 | 340.0 | 2.77× faster |
| operator.xor | 1,024 elements | 701.8 | 253.3 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,208.9 | 1,157.3 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 941.1 | 339.4 | 2.77× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 390,127.9 | 140,687.0 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,690.8 | 1,328.9 | 2.78× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,009.3 | 1,443.3 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,893.5 | 1,401.4 | 2.78× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,155.5 | 5,454.2 | 2.78× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,127.6 | 405.6 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,326.2 | 1,555.5 | 2.78× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,788,102.2 | 2,080,556.2 | 2.78× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,547.9 | 16,366.9 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,156.7 | 415.6 | 2.78× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,754.4 | 630.3 | 2.78× faster |
| divide | 3 elements | 363.5 | 130.6 | 2.78× faster |
| true divide | 3 elements | 363.2 | 130.4 | 2.78× faster |
| fliplr | 1,024 elements | 352.9 | 126.7 | 2.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,691.3 | 966.3 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,606.0 | 1,294.5 | 2.79× faster |
| nanmin | 1,024 elements, finite/NaN | 2,871.6 | 1,030.8 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 944.1 | 338.2 | 2.79× faster |
| operator.left shift | 1,024 elements | 707.5 | 253.4 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,396.5 | 2,291.0 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,030.7 | 369.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,299.5 | 2,253.5 | 2.80× faster |
| isclose | 128 × 128, strided int64, broadcast column | 73,126.3 | 26,149.0 | 2.80× faster |
| Output reuse: vecdot | 8 × 3, float64 | 818.2 | 292.3 | 2.80× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,265.8 | 3,310.4 | 2.80× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,719.6 | 4,539.9 | 2.80× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,829.1 | 1,009.4 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,134.4 | 404.6 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,268.3 | 1,879.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,224.9 | 1,150.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,013.9 | 361.4 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,301.4 | 2,246.0 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,136.4 | 405.0 | 2.81× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 19,122.8 | 6,808.9 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,029.7 | 366.4 | 2.81× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 391,094.1 | 139,172.1 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 925.2 | 329.1 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,318.6 | 1,535.6 | 2.81× faster |
| bitwise xor | 1,024 elements | 665.8 | 236.5 | 2.82× faster |
| integer positive | 3 elements, int64 | 328.1 | 116.5 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,605.4 | 1,280.0 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,021.1 | 362.4 | 2.82× faster |
| Arguments: array dtype | 512 × 3, int64 | 122,111.0 | 43,318.6 | 2.82× faster |
| sqrt | 3 elements | 327.1 | 116.0 | 2.82× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,061.2 | 3,210.4 | 2.82× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,113.2 | 13,149.3 | 2.82× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,919,397.4 | 2,095,894.4 | 2.82× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 91,788.4 | 32,498.2 | 2.82× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,141.5 | 404.1 | 2.82× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 208,951.4 | 73,955.9 | 2.83× faster |
| integer operator.invert | 1,024 elements, int64 | 543.8 | 192.4 | 2.83× faster |
| invert | 1,024 elements | 548.1 | 193.9 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,107.7 | 391.8 | 2.83× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 209,225.0 | 73,989.1 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 916.0 | 323.8 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 688.3 | 243.1 | 2.83× faster |
| add | 1,024 elements | 774.7 | 273.5 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,426.0 | 503.3 | 2.83× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 544,416.2 | 192,068.7 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,450.5 | 2,275.6 | 2.83× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 90,769.5 | 32,010.2 | 2.84× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 213,450.5 | 75,241.5 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,185.9 | 8,169.4 | 2.84× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,026.1 | 1,418.5 | 2.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,191.8 | 1,124.4 | 2.84× faster |
| integer operator.invert | 3 elements, int64 | 349.6 | 123.1 | 2.84× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 4,038.6 | 1,421.6 | 2.84× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,934.2 | 1,032.7 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,051.4 | 370.0 | 2.84× faster |
| Output reuse: sqrt | 8 × 3, float64 | 316.0 | 111.2 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,718.5 | 8,696.5 | 2.84× faster |
| Output reuse: add | 1,024 elements, packed float64 | 757.5 | 266.5 | 2.84× faster |
| positive | 3 elements | 334.9 | 117.8 | 2.84× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,043.9 | 367.2 | 2.84× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 945.1 | 332.3 | 2.84× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,410.4 | 846.9 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,123.6 | 2,150.4 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,870.0 | 8,381.0 | 2.85× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,121.5 | 393.7 | 2.85× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 546,333.7 | 191,690.4 | 2.85× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,301.5 | 2,911.6 | 2.85× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 916.4 | 321.2 | 2.85× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,029.5 | 2,812.1 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,040.8 | 364.5 | 2.86× faster |
| Output reuse: sign | 8 × 3, float64 | 347.7 | 121.7 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,135.4 | 397.3 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,162.3 | 406.6 | 2.86× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,845.6 | 1,345.2 | 2.86× faster |
| Array protocol: pickle | 3 int64 elements | 4,089.4 | 1,430.4 | 2.86× faster |
| vecdot | 1,024 elements | 826.1 | 288.8 | 2.86× faster |
| Arguments: take clip | 512 × 3, float64 | 2,441.7 | 853.4 | 2.86× faster |
| integer maximum | 3 elements, int64 | 377.4 | 131.9 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,230.0 | 8,108.0 | 2.87× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,413.3 | 842.3 | 2.87× faster |
| argmin | 1,024 elements | 1,162.1 | 405.5 | 2.87× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,013.4 | 353.6 | 2.87× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 690.9 | 241.0 | 2.87× faster |
| floor divide | 3 elements | 397.1 | 138.4 | 2.87× faster |
| round.decimals | 1,024 elements | 3,631.8 | 1,265.4 | 2.87× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,221.2 | 3,211.8 | 2.87× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,072.6 | 373.5 | 2.87× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,108.2 | 2,126.7 | 2.87× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,009.1 | 351.2 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,061.5 | 8,373.0 | 2.87× faster |
| around.decimals | 1,024 elements | 3,592.6 | 1,249.6 | 2.87× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,801.9 | 2,016.6 | 2.88× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 19,320.3 | 6,712.3 | 2.88× faster |
| Output reuse: sign | 512 × 3, float64 | 1,690.6 | 587.2 | 2.88× faster |
| hypot | 1,024 elements | 9,121.2 | 3,167.1 | 2.88× faster |
| ptp | 1,024 elements | 2,399.9 | 833.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,392.1 | 1,177.0 | 2.88× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,439.0 | 846.0 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,019.9 | 353.7 | 2.88× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,539.4 | 7,122.9 | 2.88× faster |
| fliplr | 3 elements | 355.5 | 123.2 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,847.0 | 1,680.5 | 2.88× faster |
| bitwise and | 1,024 elements | 675.4 | 234.0 | 2.89× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,853.5 | 1,334.0 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,275.0 | 2,861.0 | 2.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,089.5 | 1,413.9 | 2.89× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 674.3 | 233.1 | 2.89× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 675.9 | 233.5 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,413.0 | 2,215.5 | 2.89× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 977,204.8 | 337,332.2 | 2.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,071.0 | 6,230.6 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,037.2 | 357.6 | 2.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,454.0 | 1,190.5 | 2.90× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 660.4 | 227.6 | 2.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,075.0 | 6,223.1 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,372.5 | 1,505.0 | 2.91× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,750.0 | 602.0 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,731.1 | 939.4 | 2.91× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,461.8 | 846.6 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 930.9 | 319.9 | 2.91× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 611,206.4 | 209,891.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,713.5 | 1,274.5 | 2.91× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 935.3 | 320.9 | 2.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 329.3 | 113.0 | 2.91× faster |
| vstack | 1,024 elements | 2,413.5 | 828.0 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,283.0 | 1,469.1 | 2.92× faster |
| in-place power | 3 elements | 421.5 | 144.5 | 2.92× faster |
| logical not | 3 elements | 337.3 | 115.6 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,093.8 | 374.9 | 2.92× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 563,825.8 | 193,212.4 | 2.92× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 390,352.7 | 133,715.7 | 2.92× faster |
| Output reuse: floor | 8 × 3, float64 | 330.6 | 113.2 | 2.92× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 717.7 | 245.7 | 2.92× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 31,222.7 | 10,687.1 | 2.92× faster |
| negative | 3 elements | 344.1 | 117.8 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,377.8 | 1,155.7 | 2.92× faster |
| logical xor | 1,024 elements | 1,606.0 | 549.3 | 2.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,437.2 | 491.1 | 2.93× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,985.4 | 678.3 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.5 | 393.0 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,805.7 | 958.2 | 2.93× faster |
| Output reuse: rint | 8 × 3, float64 | 317.0 | 108.2 | 2.93× faster |
| absolute | 3 elements | 342.7 | 117.0 | 2.93× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 922.4 | 314.3 | 2.93× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 47,852.7 | 16,286.8 | 2.94× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 187,860.1 | 63,926.2 | 2.94× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 933.3 | 317.4 | 2.94× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,890.7 | 2,682.8 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 928.7 | 315.7 | 2.94× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 253,379,807.8 | 86,065,245.0 | 2.94× faster |
| abs | 3 elements | 343.9 | 116.8 | 2.94× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,601.5 | 1,562.7 | 2.94× faster |
| 2D vector absolute value | pre-existing rows | 342.2 | 116.2 | 2.95× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,024.3 | 347.6 | 2.95× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 47,890.2 | 16,250.3 | 2.95× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,079,862.6 | 366,282.8 | 2.95× faster |
| diag | 3 elements | 1,010.2 | 342.6 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,066.5 | 2,735.5 | 2.95× faster |
| 3D vector absolute value | pre-existing rows | 344.3 | 116.7 | 2.95× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 371,789.4 | 125,789.4 | 2.96× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 31,427.3 | 10,632.0 | 2.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,431.0 | 4,541.5 | 2.96× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,455.3 | 1,168.0 | 2.96× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,117.0 | 1,053.5 | 2.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,294.0 | 1,449.0 | 2.96× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,025.3 | 2,370.5 | 2.96× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,025.0 | 1,695.5 | 2.96× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 187,998.4 | 63,354.9 | 2.97× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,394.5 | 1,479.3 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,030.1 | 346.6 | 2.97× faster |
| logical not | 1,024 elements | 1,060.9 | 356.6 | 2.97× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 218,132.5 | 73,318.0 | 2.98× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,859.6 | 1,968.9 | 2.98× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 24,338.4 | 8,176.8 | 2.98× faster |
| sign | 1,024 elements | 1,187.9 | 399.1 | 2.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,458.1 | 1,159.5 | 2.98× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 390,120.5 | 130,748.1 | 2.98× faster |
| integer operator.negative | 3 elements, int64 | 369.1 | 123.7 | 2.98× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,803,700.8 | 604,438.4 | 2.98× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 219,076.7 | 73,394.8 | 2.98× faster |
| cumsum | 1,024 elements | 3,902.6 | 1,306.7 | 2.99× faster |
| Output reuse: hypot | 8 × 3, float64 | 744.9 | 249.3 | 2.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,248.0 | 1,421.9 | 2.99× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,514.1 | 1,175.5 | 2.99× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,451.6 | 1,154.5 | 2.99× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,857.1 | 2,626.6 | 2.99× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 36,943.2 | 12,349.4 | 2.99× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 944.7 | 315.8 | 2.99× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,627.5 | 1,212.3 | 2.99× faster |
| integer positive | 1,024 elements, int64 | 568.0 | 189.8 | 2.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,663.0 | 1,223.9 | 2.99× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,453.2 | 1,153.8 | 2.99× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,522.9 | 1,177.0 | 2.99× faster |
| Output reuse: signbit | 8 × 3, float64 | 321.7 | 107.4 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,111.1 | 370.6 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,153.4 | 1,718.6 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,018.1 | 1,005.9 | 3.00× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,210.5 | 2,068.4 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,155.5 | 384.7 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,511.9 | 1,168.3 | 3.01× faster |
| squared length | 128 values, packed bool | 244.8 | 81.4 | 3.01× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,080.6 | 1,024.4 | 3.01× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,113.8 | 12,332.1 | 3.01× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 536,221.1 | 178,150.8 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,216.5 | 7,713.0 | 3.01× faster |
| inner | 1,024 elements | 848.7 | 281.9 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.9 | 365.4 | 3.01× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 388,518.2 | 128,877.6 | 3.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,620.0 | 5,843.3 | 3.02× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 55,877.4 | 18,527.2 | 3.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,576.9 | 5,824.5 | 3.02× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,419.2 | 68,390.3 | 3.02× faster |
| logical xor | 3 elements | 377.4 | 125.0 | 3.02× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 90,268.7 | 29,897.7 | 3.02× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.5 | 1,324.5 | 3.02× faster |
| left shift | 1,024 elements | 697.6 | 230.9 | 3.02× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 296,179.0 | 97,983.6 | 3.02× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 538,725.0 | 178,133.5 | 3.02× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 694.8 | 229.7 | 3.02× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,819,226.8 | 601,460.6 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 354.1 | 117.0 | 3.03× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,806.1 | 2,577.6 | 3.03× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,516.7 | 29,883.0 | 3.03× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,215.3 | 2,710.9 | 3.03× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,449.6 | 1,138.0 | 3.03× faster |
| Array protocol: contains | 1,024 int64 elements | 1,726.8 | 569.5 | 3.03× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 609.8 | 200.8 | 3.04× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,497.2 | 1,151.7 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,101.2 | 362.6 | 3.04× faster |
| in-place power | 1,024 elements | 758.0 | 249.5 | 3.04× faster |
| diff | 1,024 elements | 2,416.4 | 794.9 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,583.1 | 1,178.2 | 3.04× faster |
| Output reuse: abs | 8 × 3, float64 | 331.9 | 109.1 | 3.04× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,146.7 | 2,018.8 | 3.04× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,306.0 | 1,085.8 | 3.04× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,856.6 | 11,114.8 | 3.05× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,717.4 | 67,857.6 | 3.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,265.5 | 4,353.0 | 3.05× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 363.8 | 119.3 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,154.7 | 1,361.9 | 3.05× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,618.6 | 858.0 | 3.05× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,833.2 | 1,583.4 | 3.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,552.2 | 1,163.5 | 3.05× faster |
| operator.matmul | 1,024 elements | 904.6 | 296.3 | 3.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,155.0 | 378.0 | 3.06× faster |
| isposinf | 1,024 elements | 2,221.2 | 726.7 | 3.06× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,356.6 | 1,098.0 | 3.06× faster |
| isneginf | 1,024 elements | 1,751.2 | 572.8 | 3.06× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,984.9 | 2,611.2 | 3.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,296.4 | 1,404.1 | 3.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,933.0 | 1,285.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,783.0 | 1,236.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,998.1 | 979.3 | 3.06× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 2,663.2 | 869.8 | 3.06× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 610.8 | 199.4 | 3.06× faster |
| diag | 32 elements | 1,336.8 | 436.2 | 3.06× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,458.9 | 1,454.5 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,193.9 | 1,367.6 | 3.07× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 480,054.8 | 156,496.4 | 3.07× faster |
| Arguments: unique equal nan | 512 elements | 10,473.5 | 3,413.0 | 3.07× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,430.3 | 1,117.2 | 3.07× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 480,447.1 | 156,430.2 | 3.07× faster |
| random.rand | 3 elements | 545.0 | 177.3 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,238.4 | 1,703.4 | 3.08× faster |
| integer power | 3 elements, int64 | 369.3 | 120.0 | 3.08× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,903.1 | 2,567.4 | 3.08× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 301,746.4 | 98,020.0 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,106.4 | 359.2 | 3.08× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 378,071.6 | 122,732.4 | 3.08× faster |
| bool | scalar 3 | 257.7 | 83.6 | 3.08× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,203.0 | 390.5 | 3.08× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,061.2 | 2,940.5 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,341.0 | 7,568.5 | 3.08× faster |
| integer pow | 3 elements, int64 | 369.8 | 119.9 | 3.08× faster |
| sort | 3 elements, non-monotonic | 853.8 | 276.7 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,113.7 | 360.8 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,174.8 | 1,675.6 | 3.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,770.7 | 4,782.8 | 3.09× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 56,515.3 | 18,299.0 | 3.09× faster |
| in-place floor divide | 3 elements | 908.4 | 294.1 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,317.6 | 1,073.1 | 3.09× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 63,332,384.3 | 20,485,348.0 | 3.09× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 911.7 | 294.9 | 3.09× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,095.9 | 354.3 | 3.09× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,780.0 | 2,513.6 | 3.10× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,586.2 | 4,387.2 | 3.10× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,781.3 | 2,511.2 | 3.10× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 72,983.4 | 23,537.0 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,679.5 | 1,508.5 | 3.10× faster |
| integer operator.positive | 3 elements, int64 | 348.3 | 112.3 | 3.10× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,678.1 | 862.8 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,106.7 | 356.5 | 3.10× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,888.0 | 608.0 | 3.11× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,198.6 | 1,995.1 | 3.11× faster |
| logical and: int64 / float scalar first | 576 elements | 1,779.8 | 572.4 | 3.11× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,313.3 | 2,347.5 | 3.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,323.7 | 1,387.8 | 3.12× faster |
| Output reuse: negative | 8 × 3, float64 | 332.4 | 106.7 | 3.12× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,691.1 | 7,603.3 | 3.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,338.0 | 1,071.1 | 3.12× faster |
| Output reuse: isnan | 8 × 3, float64 | 334.9 | 107.4 | 3.12× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,164.5 | 1,976.1 | 3.12× faster |
| bool | scalar 1,024 | 257.9 | 82.6 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,113.8 | 356.8 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,610.0 | 1,475.5 | 3.12× faster |
| logical and: int64 / float scalar | 576 elements | 1,800.0 | 575.8 | 3.13× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,368.3 | 1,076.8 | 3.13× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,315.1 | 740.0 | 3.13× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,418.0 | 1,092.0 | 3.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,782.5 | 1,208.4 | 3.13× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 39,670.6 | 12,659.2 | 3.13× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,289.2 | 730.5 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,891.5 | 3,789.5 | 3.14× faster |
| integer greater equal | 3 elements, int64 | 373.0 | 118.7 | 3.14× faster |
| bitwise and | 3 elements | 373.3 | 118.7 | 3.14× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,243.1 | 1,984.6 | 3.15× faster |
| 3D vector unary plus | pre-existing rows | 354.2 | 112.6 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,384.5 | 3,617.0 | 3.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,302.2 | 1,048.5 | 3.15× faster |
| copy | 3 elements | 440.3 | 139.7 | 3.15× faster |
| 2D vector unary plus | pre-existing rows | 353.7 | 112.2 | 3.15× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,486.4 | 2,055.4 | 3.16× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,949.6 | 2,201.9 | 3.16× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,549.8 | 1,441.5 | 3.16× faster |
| Array method: prod | 3 elements | 616.7 | 195.3 | 3.16× faster |
| mod | 3 elements | 395.0 | 125.0 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,784.4 | 4,042.1 | 3.16× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 17,912.6 | 5,662.7 | 3.16× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,282.7 | 405.5 | 3.16× faster |
| Arguments: searchsorted right | 512 elements | 946.4 | 299.1 | 3.16× faster |
| remainder | 3 elements | 394.5 | 124.7 | 3.16× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,759.1 | 2,450.6 | 3.17× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,770.8 | 2,453.9 | 3.17× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,974,274.6 | 1,254,696.2 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.9 | 1,168.3 | 3.17× faster |
| ix | 1,024 elements | 1,931.9 | 609.6 | 3.17× faster |
| broadcast arrays | 1,024 elements | 1,138.8 | 359.3 | 3.17× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,874.4 | 4,691.0 | 3.17× faster |
| integer operator.true divide | 3 elements, int64 | 853.3 | 268.8 | 3.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,536.8 | 1,428.5 | 3.18× faster |
| Output reuse: positive | 8 × 3, float64 | 330.0 | 103.9 | 3.18× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,974,590.8 | 1,249,892.6 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,953.5 | 1,242.5 | 3.18× faster |
| logical or | 3 elements | 379.3 | 119.2 | 3.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,857.0 | 1,526.0 | 3.18× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,097.9 | 344.9 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,208.8 | 1,007.8 | 3.18× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,455.3 | 1,085.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,031.0 | 1,579.5 | 3.19× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,341.0 | 1,048.6 | 3.19× faster |
| squared length | 1,024 elements | 723.2 | 226.8 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,425.5 | 3,582.5 | 3.19× faster |
| broadcast arrays | 3 elements | 1,127.7 | 353.6 | 3.19× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,103.5 | 1,600.0 | 3.19× faster |
| flatnonzero | 3 elements | 910.8 | 285.4 | 3.19× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,096.2 | 343.3 | 3.19× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,772.8 | 2,434.2 | 3.19× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,819.6 | 173,618.7 | 3.20× faster |
| bitwise xor | 3 elements | 370.9 | 116.0 | 3.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,094.6 | 1,593.4 | 3.20× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 927.3 | 290.0 | 3.20× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,324.6 | 414.2 | 3.20× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,410.7 | 1,066.1 | 3.20× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,869.4 | 1,209.1 | 3.20× faster |
| integer equal | 3 elements, int64 | 372.4 | 116.4 | 3.20× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,773.3 | 2,428.6 | 3.20× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,496.7 | 779.8 | 3.20× faster |
| nanmax | 1,024 elements, finite/NaN | 2,936.8 | 917.2 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,876.9 | 1,210.2 | 3.20× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,556.9 | 798.2 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,543.0 | 1,416.7 | 3.21× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,998.6 | 172,764.9 | 3.21× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,528.8 | 788.2 | 3.21× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,189.1 | 1,617.4 | 3.21× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 29,918.9 | 9,325.0 | 3.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,059.4 | 953.5 | 3.21× faster |
| array equal | 1,024 elements | 1,647.2 | 513.0 | 3.21× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,719.0 | 4,895.1 | 3.21× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,527.7 | 1,097.6 | 3.21× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,835.2 | 570.7 | 3.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 676.3 | 210.3 | 3.22× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,686.6 | 7,980.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,347.5 | 3,524.5 | 3.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,843.7 | 1,503.6 | 3.22× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,563.8 | 795.8 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,503.0 | 3,880.9 | 3.22× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 30,018.7 | 9,317.5 | 3.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,209.0 | 375.0 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,952.9 | 1,225.6 | 3.23× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 926.4 | 287.0 | 3.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,487.2 | 460.7 | 3.23× faster |
| Output reuse: fabs | 8 × 3, float64 | 342.2 | 106.0 | 3.23× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 168,615.2 | 52,164.9 | 3.23× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,577.4 | 797.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,222.5 | 4,085.5 | 3.24× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,551.2 | 787.6 | 3.24× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,105.4 | 341.0 | 3.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,298.7 | 7,801.5 | 3.24× faster |
| integer not equal | 3 elements, int64 | 371.7 | 114.6 | 3.24× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,555.2 | 787.7 | 3.24× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,358.0 | 1,035.0 | 3.24× faster |
| Output reuse: isfinite | 8 × 3, float64 | 336.8 | 103.8 | 3.25× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,456.0 | 756.2 | 3.25× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,043.6 | 628.8 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,170.5 | 975.3 | 3.25× faster |
| not equal | 3 elements | 382.3 | 117.6 | 3.25× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 187,891.2 | 57,784.6 | 3.25× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,457.3 | 755.3 | 3.25× faster |
| Output reuse: isinf | 8 × 3, float64 | 337.3 | 103.7 | 3.25× faster |
| greater equal | 3 elements | 383.6 | 117.8 | 3.26× faster |
| Output reuse: invert | 8 × 3, int64 | 319.3 | 98.0 | 3.26× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,047.3 | 321.0 | 3.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,572.6 | 1,094.7 | 3.26× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,380.0 | 4,710.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,552.9 | 3,841.5 | 3.27× faster |
| integer less | 3 elements, int64 | 372.6 | 113.9 | 3.27× faster |
| ix | 3 elements | 1,926.0 | 589.0 | 3.27× faster |
| greater | 3 elements | 384.7 | 117.5 | 3.27× faster |
| array equiv | 1,024 elements | 1,937.3 | 591.6 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,019.2 | 920.8 | 3.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,297.5 | 7,104.0 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,378.1 | 1,639.8 | 3.28× faster |
| integer less equal | 3 elements, int64 | 372.1 | 113.4 | 3.28× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,854.5 | 565.3 | 3.28× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,169.5 | 1,270.6 | 3.28× faster |
| bitwise or | 3 elements | 373.9 | 113.9 | 3.28× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,692.0 | 4,474.9 | 3.28× faster |
| outer | 1,024 elements | 12,054.3 | 3,669.4 | 3.29× faster |
| equal | 3 elements | 385.4 | 117.3 | 3.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,657.3 | 7,803.9 | 3.29× faster |
| eye | 2 × 2 | 1,068.7 | 325.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,806.0 | 1,157.1 | 3.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,584.0 | 1,392.2 | 3.29× faster |
| integer operator.positive | 1,024 elements, int64 | 596.4 | 181.1 | 3.29× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,164.1 | 1,871.2 | 3.29× faster |
| less equal | 3 elements | 383.6 | 116.4 | 3.29× faster |
| fmin.different | 3 elements | 405.8 | 123.2 | 3.30× faster |
| less | 3 elements | 384.4 | 116.6 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,238.0 | 1,285.1 | 3.30× faster |
| integer greater | 3 elements, int64 | 373.0 | 112.8 | 3.31× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,409.2 | 1,031.1 | 3.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,293.1 | 1,297.8 | 3.31× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,769.4 | 1,139.1 | 3.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,002.0 | 1,511.0 | 3.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,634.2 | 1,097.8 | 3.31× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,018.1 | 609.6 | 3.31× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,756.0 | 1,134.5 | 3.31× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,551.4 | 770.4 | 3.31× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,468.0 | 443.0 | 3.31× faster |
| integer subtract | 3 elements, int64 | 368.1 | 111.0 | 3.32× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 19,080.1 | 5,751.0 | 3.32× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,066.0 | 321.2 | 3.32× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,084.5 | 2,737.0 | 3.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,287.4 | 1,291.6 | 3.32× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 187,813.6 | 56,538.2 | 3.32× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 39,633.1 | 11,925.9 | 3.32× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,977.0 | 895.7 | 3.32× faster |
| integer multiply | 3 elements, int64 | 369.6 | 111.0 | 3.33× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,501.1 | 450.7 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 493.3 | 148.0 | 3.33× faster |
| 3D vector negation | pre-existing rows | 363.2 | 108.9 | 3.33× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,489.3 | 446.5 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,866.0 | 3,257.5 | 3.34× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,517.8 | 1,054.5 | 3.34× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,510.5 | 751.8 | 3.34× faster |
| integer add | 3 elements, int64 | 371.1 | 111.0 | 3.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,794.0 | 1,134.5 | 3.34× faster |
| 2D vector negation | pre-existing rows | 362.5 | 108.3 | 3.35× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,824.8 | 544.9 | 3.35× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 39,766.9 | 11,869.1 | 3.35× faster |
| right shift | 3 elements | 369.4 | 110.2 | 3.35× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,892.0 | 1,160.9 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,046.1 | 1,206.5 | 3.35× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,508.6 | 747.2 | 3.36× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,079.2 | 321.4 | 3.36× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,866.8 | 555.5 | 3.36× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 979.5 | 291.4 | 3.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,863.0 | 4,124.0 | 3.36× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,017.8 | 2,383.5 | 3.36× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,992.0 | 1,186.6 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,902.0 | 3,533.5 | 3.37× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,461.1 | 7,852.5 | 3.37× faster |
| Array method: prod | 1,024 elements | 1,711.5 | 507.6 | 3.37× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,239.4 | 367.6 | 3.37× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,179.8 | 5,389.5 | 3.37× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,015.1 | 2,076.7 | 3.38× faster |
| distance | 1,024 elements | 2,367.5 | 700.1 | 3.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,604.8 | 1,361.6 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,996.0 | 1,180.0 | 3.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,676.4 | 1,085.5 | 3.39× faster |
| trace | 32 × 32 | 995.5 | 293.9 | 3.39× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,264.4 | 1,848.6 | 3.39× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,666.2 | 1,081.4 | 3.39× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 483,808.6 | 142,705.2 | 3.39× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 13,827.0 | 4,076.8 | 3.39× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 484,226.9 | 142,521.9 | 3.40× faster |
| hstack | 1,024 elements | 1,771.0 | 521.2 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,969.5 | 3,227.0 | 3.40× faster |
| logical and: int64 / int scalar first | 10,000 elements | 13,940.2 | 4,096.7 | 3.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,417.0 | 1,885.5 | 3.40× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,766.8 | 4,042.5 | 3.41× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,144.5 | 923.0 | 3.41× faster |
| left shift | 3 elements | 374.0 | 109.7 | 3.41× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 301.6 | 88.4 | 3.41× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,446.8 | 1,009.6 | 3.41× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 174,970.1 | 51,142.2 | 3.42× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 310,564.6 | 90,741.8 | 3.42× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,290.0 | 1,837.7 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,914.0 | 3,479.5 | 3.42× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 15,264.1 | 4,455.0 | 3.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,792.5 | 3,441.5 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,789.0 | 4,022.5 | 3.43× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,928.0 | 2,312.6 | 3.43× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,421.4 | 706.0 | 3.43× faster |
| logical and: int64 / int scalar | 10,000 elements | 13,953.6 | 4,067.8 | 3.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,652.7 | 1,064.7 | 3.43× faster |
| diff | 3 elements | 1,745.9 | 508.8 | 3.43× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,119.2 | 617.1 | 3.43× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 912,098.8 | 265,148.6 | 3.44× faster |
| Output reuse: round | 512 × 3, float64 | 1,372.1 | 398.4 | 3.44× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 13,984.8 | 4,057.5 | 3.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,577.0 | 1,327.5 | 3.45× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 935.0 | 271.2 | 3.45× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,530.2 | 3,924.1 | 3.45× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 908,984.2 | 263,146.6 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,169.9 | 3,228.0 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,017.4 | 3,469.5 | 3.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,434.0 | 1,280.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,887.0 | 3,142.5 | 3.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,471.5 | 1,290.5 | 3.47× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 307.1 | 88.5 | 3.47× faster |
| Arguments: take wrap | 8 × 3, float64 | 993.9 | 286.1 | 3.47× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,999.7 | 2,589.4 | 3.48× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 921,211.6 | 265,010.8 | 3.48× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,476.6 | 1,574.2 | 3.48× faster |
| arange: float dtype | 576 elements | 992.0 | 285.0 | 3.48× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,149.2 | 2,047.2 | 3.49× faster |
| in-place left shift | 1,024 elements | 1,219.5 | 349.0 | 3.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,592.5 | 1,313.5 | 3.50× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,809.8 | 1,947.2 | 3.50× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,722.3 | 1,921.6 | 3.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 303.0 | 86.6 | 3.50× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,954.1 | 2,271.7 | 3.50× faster |
| cross | 1,024 × 3 | 22,595.0 | 6,445.6 | 3.51× faster |
| linalg.norm | 1,024 elements | 1,122.3 | 319.8 | 3.51× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 936,551.6 | 266,808.4 | 3.51× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,791.4 | 7,905.3 | 3.52× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,772.6 | 1,641.0 | 3.52× faster |
| Arguments: take clip | 8 × 3, float64 | 983.1 | 279.4 | 3.52× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,819.7 | 8,758.1 | 3.52× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,100.9 | 2,017.8 | 3.52× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,068.9 | 2,576.0 | 3.52× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 298.4 | 84.7 | 3.52× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,598.1 | 1,870.3 | 3.53× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,168.2 | 4,014.2 | 3.53× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,987.6 | 1,129.6 | 3.53× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 428,648.9 | 121,418.3 | 3.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,111.5 | 1,731.0 | 3.53× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,603.1 | 1,020.5 | 3.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,871.1 | 5,344.7 | 3.53× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 305.8 | 86.6 | 3.53× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 309.4 | 87.6 | 3.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,806.5 | 1,360.5 | 3.53× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 980.9 | 277.2 | 3.54× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 428,903.9 | 121,157.4 | 3.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,244.0 | 3,458.5 | 3.54× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 75,398.8 | 21,286.0 | 3.54× faster |
| full | 1,024 elements | 1,071.8 | 302.6 | 3.54× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,945.8 | 1,113.1 | 3.54× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 476.4 | 134.3 | 3.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,566.3 | 1,005.3 | 3.55× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 964.1 | 271.8 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,949.6 | 3,086.0 | 3.55× faster |
| rollaxis | 16 × 64 | 613.9 | 172.9 | 3.55× faster |
| copy | 1,024 elements | 774.9 | 218.2 | 3.55× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 495,663.7 | 139,588.0 | 3.55× faster |
| Arguments: allclose atol | 512 × 3, float64 | 20,164.7 | 5,676.6 | 3.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,834.5 | 1,361.0 | 3.55× faster |
| full like | 1,024 elements | 1,236.2 | 347.5 | 3.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,359.0 | 1,506.2 | 3.56× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,821.8 | 1,074.0 | 3.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 476.6 | 133.8 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,871.5 | 1,367.5 | 3.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 943.2 | 264.8 | 3.56× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 75,866.5 | 21,295.9 | 3.56× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 13,801.2 | 3,873.5 | 3.56× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,804.8 | 1,067.8 | 3.56× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,306.2 | 87,074.2 | 3.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,610.6 | 3,538.0 | 3.56× faster |
| vstack | 3 elements | 1,743.2 | 488.4 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,712.0 | 3,841.0 | 3.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,755.5 | 1,331.5 | 3.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,520.1 | 985.3 | 3.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 937.0 | 262.3 | 3.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,368.5 | 1,502.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,787.9 | 3,857.5 | 3.57× faster |
| trace | 1 × 3 | 982.1 | 274.7 | 3.58× faster |
| int64 | scalar 1,024 | 291.8 | 81.5 | 3.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,120.5 | 1,990.0 | 3.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,392.5 | 1,506.6 | 3.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 498,688.5 | 139,315.9 | 3.58× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 59,314.5 | 16,569.5 | 3.58× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 20,340.6 | 5,681.1 | 3.58× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,859.4 | 2,194.0 | 3.58× faster |
| rollaxis | 1 × 3 | 616.9 | 172.1 | 3.58× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,504.6 | 12,410.1 | 3.59× faster |
| intp | scalar 1,024 | 291.7 | 81.3 | 3.59× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,569.8 | 2,108.5 | 3.59× faster |
| eye | 32 × 32 | 1,516.0 | 422.3 | 3.59× faster |
| intp | scalar 3 | 291.9 | 81.2 | 3.60× faster |
| int64 | scalar 3 | 291.8 | 81.1 | 3.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,689.0 | 1,302.0 | 3.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,392.1 | 1,496.5 | 3.60× faster |
| Array method: sum | 1,024 elements | 777.6 | 215.5 | 3.61× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,837.4 | 1,063.1 | 3.61× faster |
| integer operator.bitwise and | 3 elements, int64 | 405.4 | 112.3 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,074.4 | 3,064.0 | 3.61× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 13,767.8 | 3,805.4 | 3.62× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,528.9 | 153,245.0 | 3.62× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 11,974.6 | 3,306.2 | 3.62× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,226.9 | 338.4 | 3.63× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,677.3 | 2,115.7 | 3.63× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,286.1 | 354.2 | 3.63× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,535.4 | 972.9 | 3.63× faster |
| Arguments: full dtype | 8 × 3, int64 | 928.8 | 255.4 | 3.64× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,888.5 | 519.3 | 3.64× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 554,661.8 | 152,410.9 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,076.5 | 1,668.5 | 3.64× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,949,297.0 | 535,025.2 | 3.64× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,926.3 | 1,077.4 | 3.64× faster |
| stack | 1,024 elements | 2,595.9 | 711.3 | 3.65× faster |
| Array method: min | 3 elements | 546.7 | 149.8 | 3.65× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,957,042.0 | 536,100.2 | 3.65× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,387.6 | 379.9 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,519.9 | 5,341.8 | 3.65× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,283.2 | 351.1 | 3.66× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,557.9 | 1,793.4 | 3.66× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 48,078.0 | 13,135.4 | 3.66× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,798.0 | 8,687.0 | 3.66× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,184.3 | 1,688.3 | 3.66× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,817.5 | 495.8 | 3.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 939.6 | 256.2 | 3.67× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 30,416.9 | 8,293.1 | 3.67× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,925.0 | 1,069.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,639.6 | 1,263.5 | 3.67× faster |
| Array method: max | 3 elements | 552.7 | 150.5 | 3.67× faster |
| integer operator.greater equal | 3 elements, int64 | 399.9 | 108.8 | 3.68× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,286.0 | 1,981.6 | 3.68× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,959.1 | 1,076.5 | 3.68× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,410.5 | 383.5 | 3.68× faster |
| Array method: any | 3 elements | 1,121.7 | 304.9 | 3.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,331.6 | 1,176.7 | 3.68× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,002.8 | 1,087.3 | 3.68× faster |
| Output reuse: sum | 512 × 3, float64 | 8,866.7 | 2,408.2 | 3.68× faster |
| integer operator.less | 3 elements, int64 | 399.7 | 108.5 | 3.69× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,245.4 | 54,270.8 | 3.69× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,880.3 | 1,591.9 | 3.69× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,197.0 | 324.0 | 3.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 565.3 | 153.0 | 3.70× faster |
| count nonzero | 128 values, packed bool | 245.1 | 66.3 | 3.70× faster |
| integer operator.equal | 3 elements, int64 | 400.3 | 108.3 | 3.70× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,046.1 | 823.3 | 3.70× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 371,730.6 | 100,474.4 | 3.70× faster |
| ravel multi index | 3 elements | 966.9 | 261.3 | 3.70× faster |
| integer operator.less equal | 3 elements, int64 | 400.3 | 108.2 | 3.70× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,429.0 | 386.0 | 3.70× faster |
| array equiv | 3 elements | 1,511.8 | 407.9 | 3.71× faster |
| Array protocol: iter | 1,024 int64 elements | 28,849.9 | 7,781.5 | 3.71× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,582.5 | 964.4 | 3.71× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 75,371.8 | 20,260.3 | 3.72× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,058.4 | 2,433.6 | 3.72× faster |
| integer operator.greater | 3 elements, int64 | 400.2 | 107.5 | 3.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,343.8 | 1,165.4 | 3.73× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 39,903.3 | 10,696.2 | 3.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,994.1 | 3,480.5 | 3.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,672.5 | 1,251.5 | 3.73× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,287.3 | 344.7 | 3.73× faster |
| integer operator.not equal | 3 elements, int64 | 400.2 | 107.1 | 3.74× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 201,506.9 | 53,907.2 | 3.74× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,347.7 | 1,163.0 | 3.74× faster |
| Output reuse: fmax | 8 × 3, float64 | 567.8 | 151.8 | 3.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,290.4 | 345.0 | 3.74× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,579.0 | 1,223.0 | 3.74× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,258.9 | 16,622.8 | 3.75× faster |
| operator.xor | 3 elements | 400.4 | 106.9 | 3.75× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,201.9 | 1,388.1 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,486.0 | 1,197.0 | 3.75× faster |
| amin | 1,024 elements | 1,419.4 | 378.6 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,373.1 | 1,166.6 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,182.3 | 315.4 | 3.75× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,496.1 | 2,264.6 | 3.75× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,970.4 | 10,385.3 | 3.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,288.1 | 1,409.1 | 3.75× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 39,671.6 | 10,568.8 | 3.75× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 842.4 | 224.3 | 3.76× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,397.0 | 16,612.7 | 3.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,383.2 | 1,166.2 | 3.76× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 75,372.7 | 20,046.0 | 3.76× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 25,515.0 | 6,767.1 | 3.77× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,048.7 | 2,398.5 | 3.77× faster |
| around | 1,024 elements | 1,356.4 | 359.5 | 3.77× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,517.7 | 402.0 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,905.5 | 3,415.5 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,476.0 | 390.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,596.0 | 1,214.5 | 3.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,407.1 | 1,164.4 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,122.0 | 3,463.5 | 3.79× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,963.1 | 2,099.4 | 3.79× faster |
| integer operator.bitwise or | 3 elements, int64 | 397.0 | 104.6 | 3.80× faster |
| argwhere | 1,024 elements | 5,185.8 | 1,365.9 | 3.80× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,207.5 | 318.0 | 3.80× faster |
| array equal | 3 elements | 1,269.9 | 334.3 | 3.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,381.6 | 1,416.4 | 3.80× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,002.1 | 263.5 | 3.80× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,887.8 | 1,021.9 | 3.80× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,913.8 | 1,028.5 | 3.81× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 939.3 | 246.6 | 3.81× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 621,623.0 | 163,150.8 | 3.81× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,544.8 | 405.0 | 3.81× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,150.8 | 301.6 | 3.82× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,631.4 | 1,737.6 | 3.82× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,845.5 | 745.3 | 3.82× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,254.2 | 327.8 | 3.83× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,126.7 | 2,122.5 | 3.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,892.6 | 494.3 | 3.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,157.5 | 301.3 | 3.84× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,328.9 | 2,425.5 | 3.85× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,177.7 | 306.0 | 3.85× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,446.0 | 70,258.2 | 3.85× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,121.6 | 291.3 | 3.85× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,852.0 | 1,518.8 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,120.9 | 1,329.0 | 3.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,755.0 | 1,233.0 | 3.86× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,358.1 | 611.2 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,366.5 | 1,390.6 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,065.0 | 3,384.0 | 3.86× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,969.4 | 5,170.5 | 3.86× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,965.5 | 1,284.9 | 3.86× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,686.0 | 1,470.4 | 3.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,646.5 | 1,718.5 | 3.87× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,210.4 | 1,605.2 | 3.87× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,480.5 | 382.5 | 3.87× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,446.3 | 69,831.1 | 3.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,463.5 | 1,924.5 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 804.5 | 207.3 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,910.5 | 492.1 | 3.88× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,744.6 | 1,733.7 | 3.89× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,087,425.6 | 793,294.8 | 3.89× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 61,136.2 | 15,689.6 | 3.90× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,182.1 | 303.3 | 3.90× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,627.2 | 8,880.5 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,235.3 | 1,341.6 | 3.90× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,457,043.0 | 629,457.4 | 3.90× faster |
| degrees | 1,024 elements | 1,729.3 | 442.8 | 3.91× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,138.9 | 803.4 | 3.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,847.9 | 2,263.6 | 3.91× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,550,961.0 | 396,677.0 | 3.91× faster |
| integer operator.add | 3 elements, int64 | 398.6 | 101.8 | 3.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,552.2 | 1,161.9 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,755.5 | 1,212.5 | 3.92× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,404,610.4 | 613,036.6 | 3.92× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,666.8 | 2,464.1 | 3.92× faster |
| operator.right shift | 3 elements | 397.8 | 101.3 | 3.93× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,517.0 | 895.7 | 3.93× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,559.8 | 1,159.2 | 3.93× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,667.6 | 932.2 | 3.93× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 61,730.5 | 15,672.2 | 3.94× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,215.9 | 1,324.1 | 3.94× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 536.7 | 136.2 | 3.94× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,188.4 | 808.3 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 832.1 | 211.0 | 3.94× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 47,996.0 | 12,155.9 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 830.2 | 210.2 | 3.95× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,810.5 | 964.4 | 3.95× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,624.6 | 915.7 | 3.96× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,855.6 | 721.1 | 3.96× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,468.1 | 370.5 | 3.96× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,305.7 | 581.9 | 3.96× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,657.6 | 418.0 | 3.97× faster |
| identity | 2 × 2 | 1,449.4 | 365.5 | 3.97× faster |
| integer operator.multiply | 3 elements, int64 | 399.0 | 100.4 | 3.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,126.1 | 1,288.5 | 3.98× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 31,681.1 | 7,956.9 | 3.98× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,676.0 | 671.6 | 3.98× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,328.1 | 1,086.1 | 3.99× faster |
| round | 1,024 elements | 1,268.5 | 318.2 | 3.99× faster |
| operator.left shift | 3 elements | 402.4 | 100.9 | 3.99× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,283.5 | 1,074.0 | 3.99× faster |
| Output reuse: argmin | 8 × 3, float64 | 855.7 | 214.5 | 3.99× faster |
| Output reuse: argmax | 8 × 3, float64 | 842.0 | 210.9 | 3.99× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 742,468.6 | 185,733.0 | 4.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,907.6 | 727.3 | 4.00× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,581.0 | 895.4 | 4.00× faster |
| integer operator.subtract | 3 elements, int64 | 395.4 | 98.7 | 4.01× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 526.3 | 131.3 | 4.01× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,721.5 | 1,675.5 | 4.01× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,325.4 | 1,077.8 | 4.01× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 528.0 | 131.5 | 4.02× faster |
| rad2deg | 1,024 elements | 1,731.1 | 430.6 | 4.02× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 2,859.9 | 711.3 | 4.02× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,443.5 | 607.6 | 4.02× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,481.9 | 1,611.5 | 4.02× faster |
| squared length | 128 values, stepped bool | 279.5 | 69.4 | 4.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,131.0 | 1,769.5 | 4.03× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,210.5 | 1,540.0 | 4.03× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 128,823.4 | 31,936.4 | 4.03× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,219.0 | 1,541.5 | 4.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,125.0 | 1,269.0 | 4.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,168.5 | 1,277.0 | 4.05× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,567.7 | 387.3 | 4.05× faster |
| Arguments: searchsorted right | 8 elements | 902.5 | 222.9 | 4.05× faster |
| in-place bitwise and | 1,024 elements | 1,101.0 | 271.5 | 4.06× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 851.5 | 209.9 | 4.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,477.5 | 4,799.9 | 4.06× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,044,806.0 | 1,242,380.2 | 4.06× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,209.3 | 542.8 | 4.07× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 2,887.4 | 709.2 | 4.07× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,252.0 | 2,025.0 | 4.07× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 906.7 | 222.4 | 4.08× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,727.5 | 668.8 | 4.08× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,050,082.6 | 1,237,902.2 | 4.08× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 517.0 | 126.6 | 4.08× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 634,049.5 | 155,218.7 | 4.08× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,594.3 | 1,369.4 | 4.09× faster |
| 2D vector addition | indexed row, tuple as left operand | 860.6 | 210.4 | 4.09× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,294.9 | 561.0 | 4.09× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 768.3 | 187.7 | 4.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 862.6 | 210.6 | 4.10× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,759.2 | 1,403.4 | 4.10× faster |
| determinant | 32 × 32 | 9,547.8 | 2,322.5 | 4.11× faster |
| identity | 32 × 32 | 1,924.2 | 467.9 | 4.11× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 949.1 | 230.7 | 4.11× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,961.3 | 1,205.5 | 4.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,419.4 | 1,072.9 | 4.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 951.5 | 230.7 | 4.12× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,948.4 | 472.1 | 4.13× faster |
| Output reuse: minimum | 8 × 3, float64 | 562.4 | 136.2 | 4.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 901.8 | 218.3 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 859.9 | 208.1 | 4.13× faster |
| logical or | 1,024 elements | 1,597.6 | 386.3 | 4.14× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,262.3 | 546.9 | 4.14× faster |
| linalg.det | 32 × 32 | 9,568.7 | 2,311.7 | 4.14× faster |
| ones | 1,024 elements | 1,049.8 | 253.5 | 4.14× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,459.3 | 593.8 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,197.3 | 289.1 | 4.14× faster |
| Output reuse: copysign | 8 × 3, float64 | 555.9 | 134.2 | 4.14× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,372.5 | 2,020.8 | 4.14× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,156.5 | 761.6 | 4.14× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,423.4 | 825.8 | 4.15× faster |
| Output reuse: maximum | 8 × 3, float64 | 562.6 | 135.7 | 4.15× faster |
| Arguments: fromiter count | 512 Python integers | 10,325.6 | 2,488.4 | 4.15× faster |
| in-place bitwise or | 1,024 elements | 1,145.0 | 275.9 | 4.15× faster |
| Array protocol: iter | 3 int64 elements | 569.1 | 137.1 | 4.15× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 4,055.4 | 976.9 | 4.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 867.6 | 209.0 | 4.15× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,838.1 | 1,404.0 | 4.16× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,929.7 | 2,146.8 | 4.16× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,073.3 | 1,460.0 | 4.16× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,857.6 | 2,128.4 | 4.16× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 199,945.5 | 48,032.6 | 4.16× faster |
| 2D vector addition | indexed row, tuple as right operand | 884.5 | 212.4 | 4.16× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 33,027.6 | 7,932.4 | 4.16× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,489.4 | 597.7 | 4.17× faster |
| full like | 3 elements | 876.9 | 210.5 | 4.17× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,447.9 | 48,592.4 | 4.17× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,393.6 | 1,774.6 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 915.1 | 219.6 | 4.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,133.5 | 271.5 | 4.17× faster |
| integer operator.power | 1,024 elements, int64 | 2,372.5 | 568.2 | 4.18× faster |
| 3D vector addition | indexed row, tuple as right operand | 889.3 | 213.0 | 4.18× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,788.3 | 1,623.3 | 4.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,242.1 | 296.9 | 4.18× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,621.3 | 1,341.3 | 4.19× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,083.0 | 1,212.5 | 4.19× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,281.8 | 542.9 | 4.20× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 876.3 | 208.4 | 4.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,567.4 | 848.4 | 4.21× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 33,995.4 | 8,081.6 | 4.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,558.0 | 5,124.4 | 4.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,489.6 | 1,066.4 | 4.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,741.0 | 5,162.0 | 4.21× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 167,083.3 | 39,654.8 | 4.21× faster |
| positive | 1,024 elements | 804.1 | 190.8 | 4.21× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 199,732.0 | 47,370.7 | 4.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,160.5 | 1,222.5 | 4.22× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,274.1 | 538.7 | 4.22× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,540.6 | 601.3 | 4.22× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,333.4 | 47,599.7 | 4.23× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,972.6 | 939.1 | 4.23× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,412.7 | 569.6 | 4.24× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 4,461.3 | 1,053.0 | 4.24× faster |
| 3D vector addition | indexed row, tuple as left operand | 896.1 | 211.3 | 4.24× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,357.5 | 1,499.3 | 4.24× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 881.0 | 207.8 | 4.24× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,355.5 | 1,734.5 | 4.24× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,231.0 | 1,233.0 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,758.2 | 6,307.2 | 4.24× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,395.4 | 1,507.1 | 4.24× faster |
| amax | 1,024 elements | 1,424.0 | 335.5 | 4.24× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,931.6 | 1,162.0 | 4.24× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,798.2 | 1,598.2 | 4.25× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,951.8 | 1,164.0 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,187.0 | 278.9 | 4.26× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,412.2 | 1,506.4 | 4.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,164.4 | 1,213.0 | 4.26× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.0 | 274.1 | 4.26× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,181.5 | 277.2 | 4.26× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,162.1 | 1,680.3 | 4.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 211.1 | 4.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 20,911.0 | 4,903.0 | 4.26× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,160.4 | 271.8 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,845.5 | 900.5 | 4.27× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,993.0 | 466.6 | 4.27× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,921.5 | 1,385.2 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,141.3 | 6,348.5 | 4.28× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,113.6 | 728.1 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,083.3 | 486.9 | 4.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 905.6 | 211.7 | 4.28× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,881.2 | 1,607.8 | 4.28× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,231.3 | 521.3 | 4.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,855.5 | 5,339.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,484.0 | 1,281.0 | 4.28× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,270.5 | 530.0 | 4.28× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,357.9 | 550.4 | 4.28× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,995.3 | 465.5 | 4.29× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,609.8 | 608.6 | 4.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 39,650.5 | 9,240.5 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,170.0 | 272.6 | 4.29× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,439.4 | 568.0 | 4.29× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 896.6 | 208.5 | 4.30× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 864.4 | 201.0 | 4.30× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,235.4 | 519.5 | 4.30× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.3 | 494.2 | 4.31× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,587.7 | 599.9 | 4.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,180.8 | 273.6 | 4.32× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 906.9 | 210.1 | 4.32× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,599.1 | 602.0 | 4.32× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,597.9 | 601.6 | 4.32× faster |
| vecdot | 3 elements | 701.2 | 162.4 | 4.32× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,116.1 | 489.7 | 4.32× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,371.6 | 1,473.9 | 4.32× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,184.1 | 273.9 | 4.32× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,221.8 | 282.5 | 4.32× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 189,539.7 | 43,825.2 | 4.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,890.9 | 437.2 | 4.32× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,163.3 | 269.0 | 4.33× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,602.1 | 601.0 | 4.33× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 879.5 | 203.1 | 4.33× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,793.2 | 413.8 | 4.33× faster |
| take | 1,024 elements | 2,315.4 | 534.2 | 4.33× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,122.2 | 1,642.9 | 4.34× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,925.2 | 1,366.7 | 4.34× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,382.5 | 780.0 | 4.34× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,119.5 | 488.7 | 4.34× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,953.9 | 1,141.2 | 4.34× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,123.9 | 489.0 | 4.34× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,177.6 | 271.1 | 4.34× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,477.0 | 570.0 | 4.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 30,031.0 | 6,907.5 | 4.35× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 169,059.8 | 38,859.2 | 4.35× faster |
| fromiter | 1,024 elements | 20,021.6 | 4,601.5 | 4.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,265.6 | 1,208.3 | 4.36× faster |
| Arguments: ones dtype | 8 × 3, int64 | 882.1 | 202.4 | 4.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,536.0 | 4,940.0 | 4.36× faster |
| Output reuse: positive | 512 × 3, float64 | 978.3 | 224.4 | 4.36× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 195,034.1 | 44,673.1 | 4.37× faster |
| interp | 1,024 elements | 7,381.3 | 1,690.3 | 4.37× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,283.7 | 1,438.8 | 4.37× faster |
| full | 3 elements | 722.3 | 165.3 | 4.37× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,205.7 | 504.6 | 4.37× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,912.7 | 1,123.1 | 4.37× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,112.9 | 1,168.8 | 4.37× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.3 | 277.4 | 4.37× faster |
| divmod | 3 elements | 941.2 | 215.0 | 4.38× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 75,788.9 | 17,306.9 | 4.38× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,170.4 | 723.9 | 4.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.5 | 280.1 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,448.5 | 1,243.0 | 4.38× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,513.2 | 1,485.9 | 4.38× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,453.7 | 785.8 | 4.40× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,919.7 | 1,346.3 | 4.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,552.0 | 5,125.9 | 4.40× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 378,598.6 | 85,911.9 | 4.41× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,164.4 | 1,398.0 | 4.41× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,800,045.6 | 1,088,093.6 | 4.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,873.5 | 877.5 | 4.41× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,523.9 | 571.4 | 4.42× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,127.0 | 255.1 | 4.42× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,664.7 | 828.9 | 4.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,473.0 | 5,307.5 | 4.42× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 378,780.0 | 85,600.0 | 4.42× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 76,299.7 | 17,235.3 | 4.43× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,401.7 | 1,897.1 | 4.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,048.0 | 4,974.5 | 4.43× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,130.7 | 254.6 | 4.44× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,681.9 | 1,503.7 | 4.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,366.7 | 1,207.7 | 4.44× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,234.3 | 727.8 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,267.5 | 1,184.5 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,465.5 | 1,229.0 | 4.45× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,828,635.8 | 1,085,725.8 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,534.0 | 1,243.5 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,212.0 | 1,170.5 | 4.45× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,702.1 | 1,501.7 | 4.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,867.0 | 865.5 | 4.47× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,734.8 | 1,505.2 | 4.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,723.4 | 1,502.6 | 4.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,542.0 | 1,237.5 | 4.48× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 903.3 | 201.7 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,035.6 | 231.2 | 4.48× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 474,295.1 | 105,839.3 | 4.48× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,560.0 | 1,239.0 | 4.49× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 429,155.3 | 95,586.7 | 4.49× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,518.1 | 560.5 | 4.49× faster |
| in-place bitwise xor | 1,024 elements | 1,114.0 | 248.0 | 4.49× faster |
| Output reuse: not equal | 8 × 3, float64 | 545.8 | 121.5 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,039.1 | 231.0 | 4.50× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 819.6 | 182.1 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,333.5 | 1,185.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,524.0 | 338.6 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,377.0 | 528.1 | 4.50× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 32,582.6 | 7,237.1 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,032.2 | 229.0 | 4.51× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 429,501.1 | 95,220.6 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,025.7 | 227.3 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,031.8 | 228.6 | 4.51× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,581.0 | 571.5 | 4.52× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,942.2 | 1,757.7 | 4.52× faster |
| coplanar: integer points | 10,000 elements | 122,792.5 | 27,143.9 | 4.52× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,530.5 | 559.0 | 4.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,534.5 | 559.0 | 4.53× faster |
| Output reuse: equal | 8 × 3, float64 | 540.6 | 119.2 | 4.53× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,542.5 | 559.5 | 4.54× faster |
| repeat | 3 elements | 868.5 | 191.1 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,030.3 | 226.7 | 4.55× faster |
| Output reuse: greater | 8 × 3, float64 | 547.7 | 120.5 | 4.55× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,485.0 | 545.4 | 4.56× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,102.7 | 1,775.3 | 4.56× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 195,826.5 | 42,904.6 | 4.56× faster |
| Array method: any | 1,024 elements | 1,435.7 | 314.4 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,434.0 | 532.9 | 4.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,544.9 | 1,213.7 | 4.57× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,141.9 | 1,343.3 | 4.57× faster |
| Arguments: index range | 512 × 3, float64 | 26,899.3 | 5,880.5 | 4.57× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 18,177.9 | 3,973.2 | 4.58× faster |
| Output reuse: less | 8 × 3, float64 | 545.2 | 119.0 | 4.58× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 195,653.1 | 42,696.3 | 4.58× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 476,716.8 | 104,022.6 | 4.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,260.0 | 1,147.4 | 4.58× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,421.0 | 527.9 | 4.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 544.7 | 118.7 | 4.59× faster |
| moveaxis | 1 × 3 | 2,079.8 | 453.3 | 4.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,403.5 | 523.5 | 4.59× faster |
| where | 3 elements | 754.3 | 164.3 | 4.59× faster |
| matmul | 3 elements | 726.9 | 158.3 | 4.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 548.0 | 119.3 | 4.59× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 200,912.8 | 43,727.0 | 4.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,583.0 | 4,476.0 | 4.60× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,895.8 | 2,804.0 | 4.60× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,027.6 | 223.3 | 4.60× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,525.8 | 1,200.7 | 4.60× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,559.0 | 556.0 | 4.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,827.4 | 1,047.6 | 4.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,748.0 | 812.9 | 4.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,965.5 | 1,726.4 | 4.61× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,566.5 | 556.0 | 4.62× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,566.1 | 3,800.1 | 4.62× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 199,864.9 | 43,217.4 | 4.62× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,693.1 | 798.4 | 4.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,063.1 | 1,094.6 | 4.63× faster |
| Arguments: isclose atol | 512 × 3, float64 | 18,418.5 | 3,968.8 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,036.1 | 223.2 | 4.64× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 15,517.7 | 3,338.7 | 4.65× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 13,175.1 | 2,834.2 | 4.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,880.5 | 1,264.0 | 4.65× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 4,912.2 | 1,055.1 | 4.66× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 196,718.9 | 42,252.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,420.4 | 519.5 | 4.66× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,850.7 | 1,041.0 | 4.66× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,582.8 | 1,196.5 | 4.67× faster |
| meshgrid | two 32-element vectors | 11,739.9 | 2,514.5 | 4.67× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,624.1 | 1,204.4 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,458.5 | 525.0 | 4.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,764.4 | 1,230.5 | 4.68× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 196,617.9 | 41,949.4 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,046.8 | 223.3 | 4.69× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 199,983.9 | 42,648.6 | 4.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,324.5 | 1,774.5 | 4.69× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,484.2 | 316.3 | 4.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,168.0 | 888.0 | 4.69× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 199,954.4 | 42,578.4 | 4.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,084.7 | 869.6 | 4.70× faster |
| Output reuse: stack | 8 × 3, float64 | 2,065.8 | 439.5 | 4.70× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,172.0 | 1,100.0 | 4.70× faster |
| moveaxis | 16 × 64 | 2,119.7 | 450.6 | 4.70× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 757.5 | 160.5 | 4.72× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,001.7 | 212.1 | 4.72× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,290.4 | 485.0 | 4.72× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 196,495.7 | 41,601.0 | 4.72× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,499.9 | 1,164.0 | 4.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,745.6 | 1,215.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,445.5 | 517.0 | 4.73× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,008.5 | 847.0 | 4.73× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 519,189.4 | 109,656.2 | 4.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,947.5 | 4,421.5 | 4.74× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,969.3 | 1,048.0 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,984.0 | 839.0 | 4.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,112.3 | 234.1 | 4.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,289.5 | 4,480.9 | 4.75× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,969.0 | 2,097.7 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,310.1 | 1,116.5 | 4.76× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,769.1 | 8,144.5 | 4.76× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 949.6 | 199.4 | 4.76× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,455.5 | 515.5 | 4.76× faster |
| broadcast shapes | 1,024 elements | 1,165.7 | 244.5 | 4.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,823.7 | 1,219.7 | 4.77× faster |
| random.randint | 1,024 elements | 11,505.9 | 2,408.7 | 4.78× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,885.2 | 8,130.1 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,639.0 | 551.5 | 4.79× faster |
| 2D vector addition | existing row, tuple as right operand | 674.2 | 140.7 | 4.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,025.0 | 4,387.5 | 4.79× faster |
| Output reuse: remainder | 512 × 3, float64 | 11,996.2 | 2,500.9 | 4.80× faster |
| interp.unordered | 1,024 elements | 61,862.6 | 12,888.7 | 4.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,921.0 | 816.1 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,363.0 | 491.6 | 4.81× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,123.1 | 233.4 | 4.81× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 526,973.9 | 109,425.4 | 4.82× faster |
| count nonzero | 1,024 elements | 781.6 | 162.3 | 4.82× faster |
| Output reuse: mean | 512 × 3, float64 | 11,515.4 | 2,388.4 | 4.82× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,070.1 | 1,051.0 | 4.82× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 526,456.9 | 108,902.7 | 4.83× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,988.4 | 8,055.5 | 4.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 520,134.1 | 107,344.2 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,690.9 | 555.0 | 4.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,386.2 | 903.1 | 4.86× faster |
| broadcast shapes | 3 elements | 1,193.6 | 245.7 | 4.86× faster |
| bincount | 1,024 elements | 1,310.1 | 269.4 | 4.86× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,052.9 | 55,608.9 | 4.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,308.0 | 1,088.9 | 4.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,187.0 | 4,546.5 | 4.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,518.9 | 516.1 | 4.88× faster |
| 2D vector subtraction | existing row, tuple as left operand | 676.4 | 138.5 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,278.5 | 1,080.5 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,112.5 | 432.4 | 4.89× faster |
| broadcast to | 3 elements | 2,053.9 | 420.1 | 4.89× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 153,817.1 | 31,455.5 | 4.89× faster |
| integer power | 1,024 elements, int64 | 2,372.8 | 484.7 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 657.2 | 134.2 | 4.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,495.5 | 509.5 | 4.90× faster |
| 2D vector addition | existing row, tuple as left operand | 681.4 | 139.1 | 4.90× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 481,918.3 | 98,298.6 | 4.90× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,262.1 | 8,007.2 | 4.90× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,043.3 | 416.6 | 4.90× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 543,197.5 | 110,670.9 | 4.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,288.5 | 4,539.5 | 4.91× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,901,018.0 | 997,150.2 | 4.92× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,632.9 | 1,959.4 | 4.92× faster |
| clip | 1,024 elements | 2,155.7 | 437.9 | 4.92× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 333,459.7 | 67,711.8 | 4.92× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,803.9 | 54,975.0 | 4.93× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,757.7 | 2,386.8 | 4.93× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,326.9 | 13,258.7 | 4.93× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,265.1 | 1,474.5 | 4.93× faster |
| 2D vector subtraction | existing row, tuple as right operand | 667.9 | 135.6 | 4.93× faster |
| integer pow | 1,024 elements, int64 | 2,372.5 | 481.4 | 4.93× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,500.3 | 1,116.1 | 4.93× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 41,455.8 | 8,409.6 | 4.93× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,827.3 | 1,181.9 | 4.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 673.1 | 136.4 | 4.93× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 333,413.9 | 67,514.4 | 4.94× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 334,661.2 | 67,742.7 | 4.94× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 334,228.8 | 67,579.9 | 4.95× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 78,891.5 | 15,945.8 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,338.5 | 1,077.5 | 4.95× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,095.0 | 2,642.2 | 4.96× faster |
| array | 1,024 elements | 30,208.8 | 6,091.9 | 4.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,693.0 | 4,575.5 | 4.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,159.4 | 838.5 | 4.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,293.0 | 865.3 | 4.96× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,966.5 | 1,001.0 | 4.96× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 181,212.5 | 36,504.3 | 4.96× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 503.5 | 4.97× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,886.7 | 1,185.5 | 4.97× faster |
| Array protocol: repr | 1,024 int64 elements | 29,422.9 | 5,921.8 | 4.97× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 539,584.1 | 108,598.7 | 4.97× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 383,229.2 | 77,115.8 | 4.97× faster |
| repeat | 1,024 elements | 2,923.9 | 588.3 | 4.97× faster |
| linspace: dtype=bool | 512 samples | 6,082.4 | 1,223.4 | 4.97× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 544,943.0 | 109,473.1 | 4.98× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,629.8 | 2,333.6 | 4.98× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,139.4 | 228.6 | 4.99× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,419.9 | 1,085.7 | 4.99× faster |
| stack | 3 elements | 1,854.4 | 371.5 | 4.99× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,409.0 | 282.0 | 5.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,871.5 | 4,566.6 | 5.01× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,463.5 | 491.6 | 5.01× faster |
| ones like | 1,024 elements | 1,470.1 | 292.8 | 5.02× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,587.5 | 515.0 | 5.02× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,776.2 | 2,342.5 | 5.03× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,599.5 | 517.0 | 5.03× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 21,571.8 | 4,288.6 | 5.03× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,876.4 | 571.8 | 5.03× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 545,691.1 | 108,464.1 | 5.03× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,517.5 | 500.1 | 5.03× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,806.5 | 954.5 | 5.04× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 40,800.6 | 8,097.6 | 5.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,938.6 | 781.4 | 5.04× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 383,806.0 | 76,065.8 | 5.05× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,343.7 | 662.5 | 5.05× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,554.0 | 506.0 | 5.05× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,336.9 | 3,632.7 | 5.05× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,193.1 | 1,423.3 | 5.05× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,661.7 | 1,910.5 | 5.06× faster |
| broadcast to | 1,024 elements | 2,088.4 | 412.9 | 5.06× faster |
| nonzero | 1,024 elements | 2,931.6 | 578.7 | 5.07× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 182,195.9 | 35,959.1 | 5.07× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,802.0 | 947.5 | 5.07× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,787.7 | 1,536.2 | 5.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,838.0 | 559.2 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,604.0 | 1,103.5 | 5.08× faster |
| take | 3 elements | 887.1 | 174.6 | 5.08× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 691.2 | 135.9 | 5.09× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,625.1 | 5,429.9 | 5.09× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,424.5 | 476.0 | 5.09× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,420.0 | 475.0 | 5.09× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,642.0 | 518.5 | 5.10× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,458.5 | 482.5 | 5.10× faster |
| outer | 3 elements | 1,739.4 | 341.1 | 5.10× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,606.7 | 12,464.9 | 5.10× faster |
| 3D vector addition | existing row, tuple as left operand | 713.6 | 139.7 | 5.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 707.4 | 138.2 | 5.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,602.0 | 508.0 | 5.12× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,088.3 | 1,188.2 | 5.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,678.0 | 911.5 | 5.13× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,166,337.0 | 1,978,840.6 | 5.14× faster |
| flatnonzero | 1,024 elements | 3,453.3 | 672.1 | 5.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,927.9 | 1,736.0 | 5.14× faster |
| 3D vector addition | existing row, tuple as right operand | 728.8 | 141.5 | 5.15× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,527.5 | 490.5 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,642.5 | 512.5 | 5.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 706.6 | 136.9 | 5.16× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,723.9 | 1,302.5 | 5.16× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,519.5 | 488.0 | 5.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,952.5 | 1,540.2 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,845.0 | 937.0 | 5.17× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,656.0 | 14,236.6 | 5.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,196.1 | 230.9 | 5.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,142.0 | 1,764.0 | 5.18× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,157.0 | 1,380.9 | 5.18× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,090.5 | 1,174.9 | 5.18× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 352,302.9 | 67,953.7 | 5.18× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,864.7 | 937.8 | 5.19× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 351,951.5 | 67,815.1 | 5.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,635.0 | 891.5 | 5.20× faster |
| integer operator.matmul | 3 elements, int64 | 725.4 | 139.5 | 5.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,189.6 | 228.5 | 5.21× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,871.2 | 359.5 | 5.21× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,328.1 | 51,925.7 | 5.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,921.0 | 752.5 | 5.21× faster |
| radians | 1,024 elements | 1,715.6 | 329.1 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,586.0 | 496.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,383.0 | 457.0 | 5.21× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 183,192.3 | 35,129.9 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,641.0 | 506.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,605.0 | 499.0 | 5.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,730.5 | 905.5 | 5.22× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 676.5 | 129.5 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,598.5 | 496.5 | 5.23× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,209.4 | 230.9 | 5.24× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 2,823.0 | 538.9 | 5.24× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,659.5 | 507.0 | 5.25× faster |
| linspace: dtype=int64 | 512 samples | 6,936.2 | 1,321.9 | 5.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,580.5 | 491.5 | 5.25× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,071.2 | 1,537.3 | 5.25× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,144.1 | 1,550.5 | 5.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,512.0 | 477.9 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,508.5 | 477.0 | 5.26× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,891.2 | 51,507.2 | 5.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,426.6 | 1,220.9 | 5.26× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,485.6 | 472.0 | 5.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,735.8 | 898.0 | 5.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,688.4 | 509.5 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,486.5 | 471.0 | 5.28× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,478.5 | 469.4 | 5.28× faster |
| logical and: int64 / int scalar first | 576 elements | 1,879.8 | 355.7 | 5.28× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,405.0 | 455.0 | 5.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,763.1 | 900.0 | 5.29× faster |
| prod | 1,024 elements | 2,351.6 | 444.2 | 5.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,534.5 | 478.5 | 5.30× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 478,143.5 | 90,264.2 | 5.30× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,212.1 | 228.8 | 5.30× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 2,860.4 | 539.4 | 5.30× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 380,873.7 | 71,816.4 | 5.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 479,871.4 | 90,469.1 | 5.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,561.5 | 482.5 | 5.31× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 381,353.1 | 71,832.5 | 5.31× faster |
| 3D vector subtraction | existing row, tuple as right operand | 725.1 | 136.4 | 5.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 484,821.6 | 91,139.5 | 5.32× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 259,833.3 | 48,837.1 | 5.32× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,190.7 | 223.8 | 5.32× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,809.3 | 1,091.6 | 5.32× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,446.0 | 459.0 | 5.33× faster |
| 3D vector subtraction | existing row, tuple as left operand | 737.3 | 138.3 | 5.33× faster |
| Arguments: index range | 8 × 3, float64 | 2,186.4 | 410.0 | 5.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,835.0 | 905.9 | 5.34× faster |
| Array method: mean | 1,024 elements | 2,268.1 | 424.7 | 5.34× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,657.3 | 870.8 | 5.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 737.5 | 137.9 | 5.35× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,556.4 | 1,599.5 | 5.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,597.3 | 857.9 | 5.36× faster |
| zeros like: dtype=bool | 8 elements | 1,057.5 | 197.3 | 5.36× faster |
| logical and: int64 / int scalar | 576 elements | 1,901.6 | 354.7 | 5.36× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 308,495.6 | 57,485.0 | 5.37× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,440.2 | 454.5 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,968.6 | 1,110.5 | 5.37× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,158,078.8 | 215,124.8 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,855.0 | 1,087.0 | 5.39× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,386.5 | 443.0 | 5.39× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,493.5 | 462.5 | 5.39× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,327,905.8 | 987,894.2 | 5.39× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,372.2 | 439.5 | 5.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,408.0 | 446.0 | 5.40× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,088.6 | 1,312.8 | 5.40× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 642.4 | 118.9 | 5.40× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,087.2 | 1,125.8 | 5.41× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 487,833.0 | 90,104.3 | 5.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,829.0 | 888.9 | 5.43× faster |
| indices | 32 × 32 | 3,440.1 | 633.2 | 5.43× faster |
| mean: empty rows | 10,000 elements | 13,698.6 | 2,521.1 | 5.43× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 642.0 | 118.2 | 5.43× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,911.6 | 351.8 | 5.43× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 710.1 | 130.4 | 5.44× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,815.3 | 4,740.2 | 5.45× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,808.1 | 1,065.4 | 5.45× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 40,534.9 | 7,431.5 | 5.45× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 171,075.7 | 31,320.0 | 5.46× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,166.4 | 1,127.0 | 5.47× faster |
| expand dims | 1,024 elements | 1,278.6 | 233.4 | 5.48× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,480.0 | 2,277.8 | 5.48× faster |
| expand dims | 3 elements | 1,274.9 | 232.6 | 5.48× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 494,134.2 | 90,046.4 | 5.49× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,901.3 | 4,719.1 | 5.49× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,675.8 | 1,398.4 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,574.5 | 469.0 | 5.49× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,020.5 | 1,096.1 | 5.49× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 87,711.5 | 15,955.1 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,912.0 | 347.4 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 1,101.9 | 200.1 | 5.51× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,498.0 | 453.5 | 5.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,581.1 | 831.3 | 5.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,015.0 | 1,090.5 | 5.52× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,108.1 | 1,286.5 | 5.53× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 52,083.8 | 9,416.0 | 5.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,684.0 | 846.0 | 5.54× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,989,731.0 | 1,984,478.6 | 5.54× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,995.6 | 1,082.5 | 5.54× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 654.3 | 118.1 | 5.54× faster |
| in-place left shift | 3 elements | 881.0 | 159.0 | 5.54× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,491.6 | 990.8 | 5.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,708.0 | 848.5 | 5.55× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 183,495.8 | 33,048.4 | 5.55× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 656.3 | 117.9 | 5.57× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,478.5 | 1,163.5 | 5.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,727.5 | 849.0 | 5.57× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,100.7 | 1,274.7 | 5.57× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,516.0 | 990.2 | 5.57× faster |
| around | 3 elements | 933.6 | 167.5 | 5.58× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 658.8 | 118.1 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,726.0 | 847.0 | 5.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,890.7 | 338.4 | 5.59× faster |
| searchsorted | 3 elements | 892.8 | 159.8 | 5.59× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,518.9 | 1,344.9 | 5.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,474.6 | 1,158.0 | 5.59× faster |
| zeros like: dtype=int | 8 elements | 1,053.0 | 188.0 | 5.60× faster |
| deg2rad | 1,024 elements | 1,726.3 | 307.9 | 5.61× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,404.9 | 1,142.3 | 5.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,341.6 | 1,130.8 | 5.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,983.0 | 1,066.0 | 5.61× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,924.0 | 2,119.0 | 5.63× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,573.8 | 1,165.6 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,731.5 | 838.0 | 5.65× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,965.7 | 347.4 | 5.66× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,525.1 | 1,328.9 | 5.66× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,151.6 | 1,613.3 | 5.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 757.5 | 133.5 | 5.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 585.6 | 103.2 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,438.0 | 429.0 | 5.68× faster |
| Output reuse: radians | 512 × 3, float64 | 2,359.6 | 415.2 | 5.68× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 307,498.8 | 54,086.6 | 5.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,393.6 | 946.0 | 5.70× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,779.6 | 662.1 | 5.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,164.4 | 903.3 | 5.72× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,475.9 | 10,049.9 | 5.72× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,968.1 | 1,392.9 | 5.72× faster |
| zeros like: dtype=int | 512 elements | 1,275.1 | 222.7 | 5.73× faster |
| zeros like: dtype=float | 8 elements | 1,064.9 | 185.8 | 5.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,444.5 | 426.5 | 5.73× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,738.6 | 651.6 | 5.74× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,864.7 | 1,022.0 | 5.74× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,480.3 | 432.2 | 5.74× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,986.5 | 2,082.2 | 5.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,482.0 | 2,168.0 | 5.76× faster |
| Arguments: interp period | 8 elements | 8,938.8 | 1,551.3 | 5.76× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,275,285.6 | 1,782,858.0 | 5.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,392.0 | 415.0 | 5.76× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,679.9 | 2,023.8 | 5.77× faster |
| Output reuse: right shift | 8 × 3, int64 | 653.2 | 113.2 | 5.77× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,478,541.2 | 429,171.4 | 5.78× faster |
| fabs | 1,024 elements | 1,818.2 | 314.5 | 5.78× faster |
| zeros like: dtype=float | 512 elements | 1,277.3 | 220.6 | 5.79× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,313.5 | 1,606.2 | 5.80× faster |
| in-place bitwise xor | 3 elements | 823.0 | 141.9 | 5.80× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 763.0 | 131.5 | 5.80× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,787.5 | 479.6 | 5.81× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,174.4 | 1,578.4 | 5.81× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,774.9 | 993.3 | 5.81× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,125.2 | 193.3 | 5.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,333.5 | 916.0 | 5.82× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,648.0 | 454.7 | 5.82× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,791.1 | 991.8 | 5.84× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,139.9 | 1,050.4 | 5.84× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,431.0 | 414.6 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,698.5 | 801.0 | 5.87× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 158,843.1 | 27,061.9 | 5.87× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,514.7 | 427.9 | 5.88× faster |
| argsort | 3 elements, non-monotonic | 1,186.5 | 201.5 | 5.89× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,484.8 | 1,099.6 | 5.90× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,057.3 | 1,195.9 | 5.90× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,671.8 | 2,146.4 | 5.90× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,559.0 | 432.9 | 5.91× faster |
| operator.matmul | 3 elements | 767.3 | 129.8 | 5.91× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,634.9 | 445.5 | 5.91× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,192.0 | 1,046.7 | 5.92× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,050.0 | 1,022.5 | 5.92× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,074.1 | 53,039.9 | 5.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,499.5 | 421.9 | 5.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,666.5 | 449.5 | 5.93× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,217.3 | 1,047.3 | 5.94× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 318,635.8 | 53,650.8 | 5.94× faster |
| Output reuse: stack | 512 × 3, float64 | 6,925.3 | 1,166.0 | 5.94× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,391.5 | 402.5 | 5.94× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,464.5 | 414.5 | 5.95× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,320.3 | 2,070.3 | 5.95× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,951.4 | 999.7 | 5.95× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 313,720.5 | 52,667.8 | 5.96× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,410.0 | 404.5 | 5.96× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,188.1 | 199.4 | 5.96× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 314,622.9 | 52,738.7 | 5.97× faster |
| in-place right shift | 3 elements | 850.5 | 142.0 | 5.99× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 314,479.1 | 52,487.2 | 5.99× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,305.1 | 718.5 | 5.99× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,187.4 | 198.2 | 5.99× faster |
| in-place bitwise or | 3 elements | 846.5 | 141.1 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,433.5 | 405.5 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,515.0 | 419.0 | 6.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 660.6 | 109.7 | 6.02× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,284.9 | 2,038.1 | 6.03× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,096.5 | 679.5 | 6.03× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,440.0 | 404.5 | 6.03× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,365.0 | 392.0 | 6.03× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,588.5 | 429.0 | 6.03× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 751,092.3 | 124,439.6 | 6.04× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,577.5 | 427.0 | 6.04× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,454.7 | 240.8 | 6.04× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,338.9 | 717.8 | 6.04× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,804.6 | 1,125.7 | 6.04× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 751,762.0 | 124,261.2 | 6.05× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,903,704.2 | 1,800,994.0 | 6.05× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,955.5 | 323.0 | 6.05× faster |
| in-place bitwise and | 3 elements | 861.0 | 142.0 | 6.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,629.2 | 597.7 | 6.07× faster |
| Array method: sum | 3 elements | 542.6 | 89.4 | 6.07× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,401.2 | 2,040.8 | 6.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,377.5 | 391.0 | 6.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,548.5 | 419.0 | 6.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,520.4 | 906.6 | 6.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,717.9 | 938.5 | 6.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,502.5 | 1,067.0 | 6.09× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,433.3 | 2,040.1 | 6.09× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 159,672.1 | 26,190.7 | 6.10× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,890.3 | 309.1 | 6.12× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,385.5 | 389.1 | 6.13× faster |
| split | 1,024 elements | 6,323.2 | 1,031.1 | 6.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,973.2 | 1,136.5 | 6.14× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,309.2 | 1,027.2 | 6.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,412.6 | 1,368.5 | 6.15× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,039.6 | 819.1 | 6.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,445.5 | 1,371.0 | 6.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,389.0 | 387.5 | 6.16× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,128.5 | 1,152.2 | 6.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,699.5 | 1,405.0 | 6.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,419.0 | 1,359.5 | 6.19× faster |
| in-place mod | 3 elements | 861.0 | 139.0 | 6.19× faster |
| interp.periodic | 3 elements | 9,071.0 | 1,459.9 | 6.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,408.1 | 387.5 | 6.21× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,692.4 | 2,042.1 | 6.22× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,995.6 | 1,125.3 | 6.22× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,117.4 | 501.4 | 6.22× faster |
| array split | 1,024 elements | 5,812.5 | 934.6 | 6.22× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,042.8 | 1,453.1 | 6.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,562.5 | 411.5 | 6.23× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,585.8 | 3,144.8 | 6.23× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,946.3 | 794.1 | 6.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,447.5 | 1,034.5 | 6.23× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,322.5 | 372.5 | 6.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,610.0 | 1,381.0 | 6.23× faster |
| unique: return index | 512 elements | 14,519.7 | 2,328.3 | 6.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,496.5 | 1,359.5 | 6.25× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,298.7 | 3,236.3 | 6.27× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,340.0 | 373.0 | 6.27× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,519.0 | 401.5 | 6.27× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,103.7 | 335.2 | 6.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,779.1 | 920.9 | 6.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,627.4 | 418.5 | 6.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,480.5 | 395.0 | 6.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,062.5 | 646.0 | 6.29× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,821.0 | 1,243.3 | 6.29× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,801.1 | 921.5 | 6.30× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,639.8 | 260.2 | 6.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,660.0 | 421.9 | 6.30× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,648.4 | 893.3 | 6.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,393.0 | 378.0 | 6.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,419.5 | 382.1 | 6.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,598.5 | 410.0 | 6.34× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,395.5 | 377.4 | 6.35× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,549.0 | 401.5 | 6.35× faster |
| meshgrid | two 3-element vectors | 10,417.7 | 1,639.6 | 6.35× faster |
| inner | 3 elements | 747.8 | 117.5 | 6.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,420.0 | 380.0 | 6.37× faster |
| split | 3 elements | 5,528.5 | 867.0 | 6.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,279.1 | 357.0 | 6.38× faster |
| argmin | 3 elements | 914.0 | 143.0 | 6.39× faster |
| Array method: mean | 3 elements | 1,879.3 | 294.0 | 6.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,365.0 | 1,307.5 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,484.1 | 1,324.0 | 6.41× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,448.5 | 382.0 | 6.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,301.5 | 358.4 | 6.42× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,773.6 | 898.0 | 6.43× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,720.3 | 889.4 | 6.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,308.8 | 669.7 | 6.43× faster |
| array split | 3 elements | 4,991.1 | 775.4 | 6.44× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,709.7 | 265.5 | 6.44× faster |
| ptp | 3 elements | 2,004.2 | 311.1 | 6.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,636.0 | 409.1 | 6.44× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,086.7 | 323.6 | 6.45× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,830.4 | 1,213.4 | 6.45× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,025.3 | 54,181.3 | 6.46× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 349,805.5 | 54,077.2 | 6.47× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,837.9 | 1,211.4 | 6.47× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,785.2 | 430.4 | 6.47× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 728,848.0 | 112,100.0 | 6.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,005.0 | 1,077.0 | 6.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,472.5 | 380.0 | 6.51× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,529.5 | 388.5 | 6.51× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 728,875.6 | 111,509.0 | 6.54× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,845.2 | 1,198.6 | 6.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,504.0 | 382.0 | 6.56× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 361,867.8 | 55,061.4 | 6.57× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 584,069.6 | 88,818.4 | 6.58× faster |
| argmax | 3 elements | 944.9 | 143.6 | 6.58× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 13,118.0 | 1,986.9 | 6.60× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,571.9 | 389.4 | 6.61× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 333,049.7 | 50,309.4 | 6.62× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,369.2 | 24,072.9 | 6.62× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,701.7 | 1,611.6 | 6.64× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 333,148.2 | 50,157.5 | 6.64× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,552.0 | 383.9 | 6.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,985.5 | 1,050.5 | 6.65× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,482.0 | 373.0 | 6.65× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,819.6 | 1,175.1 | 6.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,754.0 | 562.5 | 6.67× faster |
| 2D vector cross product | pre-existing rows | 468.7 | 70.1 | 6.69× faster |
| hstack | 3 elements | 1,223.5 | 182.8 | 6.69× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,753.2 | 12,212.6 | 6.69× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 489,459.5 | 73,111.8 | 6.69× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 59,803.3 | 8,932.2 | 6.70× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 160,986.6 | 24,038.6 | 6.70× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,920.5 | 734.2 | 6.70× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,682.7 | 1,591.9 | 6.71× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 488,199.4 | 72,747.4 | 6.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,567.5 | 382.5 | 6.71× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 59,871.1 | 8,914.8 | 6.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,798.0 | 565.0 | 6.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,561.4 | 380.5 | 6.73× faster |
| zeros like | 1,024 elements | 1,185.0 | 176.0 | 6.73× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,951.6 | 1,767.7 | 6.76× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,632.6 | 1,571.6 | 6.77× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 7,619.3 | 1,126.0 | 6.77× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 31,169.0 | 4,599.3 | 6.78× faster |
| sum | 1,024 elements | 1,512.1 | 223.1 | 6.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 31,167.5 | 4,597.6 | 6.78× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 120,660.4 | 17,784.0 | 6.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,521.5 | 371.5 | 6.79× faster |
| mod | 1,024 elements | 8,046.4 | 1,182.9 | 6.80× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,664.9 | 1,567.8 | 6.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,489.0 | 365.0 | 6.82× faster |
| ones like | 3 elements | 1,069.2 | 156.7 | 6.82× faster |
| round | 3 elements | 849.0 | 124.3 | 6.83× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,832.5 | 1,141.8 | 6.86× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 31,643.6 | 4,601.2 | 6.88× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 31,397.5 | 4,565.4 | 6.88× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,685.4 | 826.4 | 6.88× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,984.5 | 1,879.0 | 6.91× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 733.9 | 106.0 | 6.93× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,324.9 | 479.8 | 6.93× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,658.9 | 9,759.0 | 6.93× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,629.3 | 666.8 | 6.94× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 372,959.4 | 53,597.6 | 6.96× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,503.5 | 359.5 | 6.96× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,014.5 | 576.0 | 6.97× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 90,193.4 | 12,933.0 | 6.97× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,952.1 | 1,713.1 | 6.98× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 90,437.0 | 12,953.6 | 6.98× faster |
| cumsum | 3 elements | 1,282.3 | 183.5 | 6.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,596.0 | 371.5 | 6.99× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,525.8 | 933.5 | 6.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,747.7 | 820.7 | 7.00× faster |
| linspace: endpoint=False | 512 samples | 4,479.2 | 638.9 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,549.5 | 363.5 | 7.01× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 377,459.0 | 53,784.2 | 7.02× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,455.1 | 206.4 | 7.05× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,543.0 | 926.6 | 7.06× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 87,418.3 | 12,362.4 | 7.07× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,259.6 | 319.5 | 7.07× faster |
| linspace | 1,024 elements | 5,317.4 | 751.3 | 7.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,111.1 | 862.2 | 7.09× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,138.8 | 583.8 | 7.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,463.2 | 488.4 | 7.09× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,910.1 | 269.2 | 7.10× faster |
| allclose | 1,024 elements | 19,451.2 | 2,737.5 | 7.11× faster |
| remainder | 1,024 elements | 8,412.5 | 1,182.4 | 7.11× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,738.3 | 804.1 | 7.14× faster |
| Output reuse: take | 512 × 3, float64 | 3,547.8 | 497.1 | 7.14× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,074.4 | 9,674.6 | 7.14× faster |
| ravel multi index | 1,024 elements | 5,835.2 | 815.3 | 7.16× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 168,960.5 | 23,600.4 | 7.16× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,086.6 | 989.1 | 7.16× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 170,184.5 | 23,742.4 | 7.17× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,141.3 | 5,170.3 | 7.18× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,958,600.6 | 272,147.2 | 7.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,203.5 | 306.0 | 7.20× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,154,757.2 | 714,479.0 | 7.21× faster |
| Output reuse: prod | 512 × 3, float64 | 8,582.3 | 1,189.2 | 7.22× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,117.0 | 5,138.0 | 7.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,406.1 | 333.0 | 7.23× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 26,817.2 | 3,701.7 | 7.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,982.5 | 548.5 | 7.26× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,727.0 | 512.5 | 7.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,926.4 | 401.5 | 7.29× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,436.8 | 470.3 | 7.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,790.7 | 381.0 | 7.32× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,501.9 | 477.8 | 7.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,369.5 | 323.1 | 7.33× faster |
| indices | 2 × 2 | 2,306.5 | 314.4 | 7.34× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,872.0 | 2,433.5 | 7.34× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,801.3 | 381.4 | 7.35× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,689.3 | 1,443.7 | 7.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,842.5 | 383.7 | 7.41× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,485.5 | 873.8 | 7.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,482.0 | 333.5 | 7.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,291.5 | 307.5 | 7.45× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,721.9 | 231.1 | 7.45× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,371,284.6 | 719,675.8 | 7.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,832.5 | 379.0 | 7.47× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 169,681.9 | 22,695.2 | 7.48× faster |
| random.uniform | 3 elements | 1,697.5 | 227.0 | 7.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,790.5 | 373.0 | 7.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,775.5 | 1,574.0 | 7.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,411.5 | 322.0 | 7.49× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,497.5 | 8,191.2 | 7.51× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 711.0 | 94.6 | 7.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,309.4 | 440.1 | 7.52× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 182,545.0 | 24,245.2 | 7.53× faster |
| Output reuse: round | 8 × 3, float64 | 886.4 | 117.7 | 7.53× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,512.2 | 864.7 | 7.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,688.8 | 1,019.0 | 7.55× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,464.5 | 325.4 | 7.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,082.0 | 538.9 | 7.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,993.5 | 395.0 | 7.58× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,069,471.8 | 273,036.0 | 7.58× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 182,532.6 | 24,075.4 | 7.58× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,115.7 | 936.0 | 7.60× faster |
| ones | 3 elements | 774.2 | 101.6 | 7.62× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,183.5 | 54,198.0 | 7.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,454.3 | 8,190.6 | 7.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,785.6 | 1,019.8 | 7.63× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,891.7 | 54,055.3 | 7.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,278.0 | 691.0 | 7.64× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,221.7 | 552.5 | 7.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,354.0 | 308.0 | 7.64× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,672.4 | 1,396.0 | 7.64× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,992.5 | 391.0 | 7.65× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 185,449.7 | 24,226.9 | 7.65× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 185,339.0 | 24,137.2 | 7.68× faster |
| tile | 1,024 elements | 3,040.1 | 394.5 | 7.71× faster |
| clip | 3 elements | 1,696.5 | 220.0 | 7.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,746.0 | 355.1 | 7.73× faster |
| linspace: retstep=True | 512 samples | 5,137.0 | 663.2 | 7.75× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,444.7 | 186.4 | 7.75× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,764.0 | 227.3 | 7.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,002.9 | 515.5 | 7.77× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,144.4 | 533.4 | 7.77× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 733.8 | 94.3 | 7.78× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 738.0 | 94.9 | 7.78× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 13,427.1 | 1,721.3 | 7.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,168.0 | 277.0 | 7.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 741.8 | 94.7 | 7.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,226.0 | 283.5 | 7.85× faster |
| squared length | 16,384 values, stepped bool | 5,927.2 | 754.0 | 7.86× faster |
| var | 1,024 elements | 10,387.4 | 1,321.2 | 7.86× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,926.3 | 244.9 | 7.86× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 743.0 | 94.3 | 7.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,003.0 | 381.0 | 7.88× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 405,018.3 | 51,366.6 | 7.88× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,295.4 | 417.7 | 7.89× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 823.3 | 104.1 | 7.91× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,327.0 | 293.9 | 7.92× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 749.9 | 94.5 | 7.93× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,187.4 | 275.0 | 7.95× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,440.5 | 306.5 | 7.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,076.0 | 386.0 | 7.97× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,403.9 | 176.0 | 7.98× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,795.5 | 2,727.5 | 7.99× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,215.0 | 277.1 | 7.99× faster |
| isneginf | 3 elements | 1,239.7 | 155.0 | 8.00× faster |
| Output reuse: amin | 512 × 3, float64 | 18,812.1 | 2,346.3 | 8.02× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,745.5 | 591.0 | 8.03× faster |
| dot | 3 elements | 533.3 | 66.4 | 8.03× faster |
| 3D vector dot product | pre-existing rows | 533.7 | 66.4 | 8.04× faster |
| Output reuse: std | 512 × 3, float64 | 29,418.8 | 3,660.5 | 8.04× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,314.0 | 287.5 | 8.05× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 307,931.9 | 38,212.8 | 8.06× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 308,356.3 | 38,260.6 | 8.06× faster |
| Output reuse: sum | 8 × 3, float64 | 1,778.8 | 220.5 | 8.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,881.5 | 356.5 | 8.08× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,237.6 | 37,869.3 | 8.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,464.0 | 427.7 | 8.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,180.5 | 639.5 | 8.10× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 306,796.3 | 37,852.7 | 8.11× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,127.2 | 262.1 | 8.12× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,764.5 | 3,174.0 | 8.12× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,400.3 | 2,510.3 | 8.13× faster |
| std | 1,024 elements | 11,104.7 | 1,361.3 | 8.16× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 25,386.1 | 3,094.1 | 8.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,299.1 | 645.1 | 8.21× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,179.0 | 508.1 | 8.23× faster |
| diagflat | 32 elements | 4,337.6 | 526.9 | 8.23× faster |
| 2D vector dot product | pre-existing rows | 543.7 | 65.9 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,905.5 | 351.5 | 8.27× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,447.1 | 45,112.4 | 8.28× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,172.7 | 44,959.3 | 8.30× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,442.4 | 1,015.8 | 8.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,244.0 | 269.5 | 8.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,234.4 | 628.5 | 8.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,550.5 | 306.0 | 8.33× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,475,488.4 | 535,394.0 | 8.36× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,476,971.0 | 535,097.2 | 8.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,284.5 | 1,826.0 | 8.37× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,810.2 | 693.2 | 8.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,908.5 | 347.0 | 8.38× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,236.9 | 3,484.7 | 8.39× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,127.4 | 729.2 | 8.40× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,477.0 | 293.5 | 8.44× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,771.3 | 48,906.8 | 8.44× faster |
| mean | 1,024 elements | 2,521.2 | 298.4 | 8.45× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,157.1 | 728.4 | 8.45× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,860.4 | 692.1 | 8.47× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,412.9 | 402.6 | 8.48× faster |
| operator.divmod | 1,024 elements | 10,206.4 | 1,203.1 | 8.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,887.5 | 576.0 | 8.48× faster |
| mean: empty rows | 576 elements | 7,001.6 | 825.0 | 8.49× faster |
| isclose | 1,024 elements | 17,368.5 | 2,038.8 | 8.52× faster |
| zeros like | 3 elements | 920.7 | 108.1 | 8.52× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,819.8 | 3,496.1 | 8.53× faster |
| Arguments: std correction | 512 × 3, float64 | 29,511.4 | 3,459.5 | 8.53× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 654,648.8 | 76,502.1 | 8.56× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,744.1 | 320.4 | 8.57× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 655,331.3 | 76,270.1 | 8.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,647.1 | 540.1 | 8.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,312.0 | 268.5 | 8.61× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,433.8 | 166.2 | 8.63× faster |
| linspace: dtype=int64 | 8 samples | 5,576.0 | 645.5 | 8.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,888.1 | 218.5 | 8.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,524.5 | 292.0 | 8.64× faster |
| Output reuse: amax | 512 × 3, float64 | 18,735.6 | 2,165.3 | 8.65× faster |
| linspace: dtype=float64 | 512 samples | 5,560.5 | 642.1 | 8.66× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,703.1 | 40,572.2 | 8.69× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,584.4 | 40,551.2 | 8.69× faster |
| integer divmod | 1,024 elements, int64 | 10,064.0 | 1,157.0 | 8.70× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,358.5 | 271.0 | 8.70× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,424.8 | 163.4 | 8.72× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,695.5 | 538.2 | 8.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,507.1 | 287.0 | 8.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,856.6 | 554.0 | 8.77× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,819.4 | 47,091.9 | 8.77× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 352,593.0 | 40,159.4 | 8.78× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 351,849.2 | 40,038.8 | 8.79× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,556.0 | 53,069.9 | 8.79× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,221.8 | 252.7 | 8.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,567.8 | 2,897.2 | 8.82× faster |
| diagflat | 3 elements | 3,814.1 | 431.4 | 8.84× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,235.7 | 252.8 | 8.84× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,831.1 | 52,695.6 | 8.86× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,844.0 | 320.9 | 8.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,326.5 | 262.0 | 8.88× faster |
| linalg.det | 3 × 3 | 2,336.0 | 262.9 | 8.88× faster |
| determinant | 3 × 3 | 2,338.0 | 263.1 | 8.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,915.0 | 327.5 | 8.90× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,525.0 | 281.0 | 8.99× faster |
| Output reuse: prod | 8 × 3, float64 | 1,724.2 | 190.8 | 9.04× faster |
| Output reuse: var | 512 × 3, float64 | 28,318.0 | 3,132.9 | 9.04× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,025.3 | 36,608.1 | 9.04× faster |
| prod | 3 elements | 1,244.5 | 137.6 | 9.05× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,389.4 | 2,250.5 | 9.06× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,693.0 | 297.1 | 9.06× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,973.2 | 217.3 | 9.08× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 729,979.1 | 80,395.3 | 9.08× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,690.5 | 516.0 | 9.09× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 730,051.0 | 80,275.7 | 9.09× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,551.0 | 170.3 | 9.11× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,191.8 | 36,370.7 | 9.11× faster |
| squared length | 3 elements | 587.0 | 64.5 | 9.11× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,703.6 | 51,167.5 | 9.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,065.8 | 1,650.3 | 9.13× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,406.3 | 263.1 | 9.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,237.5 | 353.6 | 9.16× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 656,137.3 | 71,613.0 | 9.16× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 655,887.8 | 71,537.0 | 9.17× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 293,313.8 | 31,966.2 | 9.18× faster |
| any | 3 elements | 1,714.8 | 186.2 | 9.21× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,322.5 | 35,614.8 | 9.22× faster |
| 2D vector squared length | pre-existing rows | 590.3 | 64.0 | 9.22× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,354.5 | 50,769.2 | 9.23× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,077.1 | 35,554.3 | 9.23× faster |
| 3D vector squared length | pre-existing rows | 592.8 | 64.1 | 9.25× faster |
| cumprod | 3 elements | 1,276.6 | 137.5 | 9.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 323.0 | 9.29× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,759.3 | 189.3 | 9.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,523.5 | 271.0 | 9.31× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,630.6 | 604.7 | 9.31× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,327.0 | 249.5 | 9.33× faster |
| unique: return index | 8 elements | 4,727.2 | 506.8 | 9.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,920.5 | 527.5 | 9.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,599.6 | 277.0 | 9.38× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,242.5 | 3,003.0 | 9.40× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,630.8 | 598.7 | 9.41× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,419.6 | 3,018.4 | 9.42× faster |
| Output reuse: amin | 8 × 3, float64 | 2,010.1 | 213.5 | 9.42× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,840.9 | 514.0 | 9.42× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 327,926.7 | 34,790.9 | 9.43× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,166.1 | 34,770.3 | 9.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,569.9 | 590.1 | 9.44× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,350.2 | 884.4 | 9.44× faster |
| Output reuse: amax | 8 × 3, float64 | 1,973.4 | 208.9 | 9.44× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,605.4 | 2,074.5 | 9.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,218.5 | 339.9 | 9.47× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,658.7 | 490.5 | 9.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,405.0 | 2,986.1 | 9.51× faster |
| Output reuse: all | 8 × 3, float64 | 1,774.8 | 186.3 | 9.53× faster |
| Arguments: var correction | 512 × 3, float64 | 28,416.9 | 2,976.0 | 9.55× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,184.0 | 333.0 | 9.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,013.1 | 314.0 | 9.59× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,118.4 | 324.9 | 9.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,595.1 | 270.3 | 9.60× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,282.6 | 2,940.6 | 9.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,543.1 | 576.0 | 9.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,594.0 | 268.5 | 9.66× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,754.0 | 181.5 | 9.66× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,181.0 | 48,318.9 | 9.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,195.0 | 227.0 | 9.67× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,615.5 | 48,150.6 | 9.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,264.0 | 233.0 | 9.72× faster |
| linspace: dtype=bool | 8 samples | 5,206.7 | 533.7 | 9.76× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,407.5 | 246.5 | 9.77× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,722.8 | 176.1 | 9.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,240.5 | 228.9 | 9.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 372,457.6 | 38,014.4 | 9.80× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,539.7 | 258.8 | 9.81× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,412.3 | 143.5 | 9.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,239.4 | 227.5 | 9.84× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,134.1 | 216.6 | 9.85× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 372,388.3 | 37,659.7 | 9.89× faster |
| Output reuse: any | 8 × 3, float64 | 1,799.7 | 182.0 | 9.89× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,296.5 | 232.0 | 9.90× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,974.0 | 299.9 | 9.92× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 378,446.0 | 38,056.5 | 9.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 374,336.1 | 37,641.6 | 9.94× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 373,485.7 | 37,551.6 | 9.95× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,527.1 | 555.1 | 9.96× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,004.6 | 901.7 | 9.99× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 380,588.8 | 37,934.1 | 10.03× faster |
| Output reuse: all | 512 × 3, float64 | 8,292.3 | 825.6 | 10.04× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 381,167.9 | 37,937.0 | 10.05× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,686.1 | 465.9 | 10.06× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 383,200.8 | 37,943.2 | 10.10× faster |
| isposinf | 3 elements | 1,599.0 | 156.7 | 10.20× faster |
| linspace: endpoint=False | 8 samples | 3,886.4 | 380.8 | 10.21× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 23,192.4 | 2,262.9 | 10.25× faster |
| Output reuse: take | 8 × 3, float64 | 1,507.6 | 147.0 | 10.26× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,426.4 | 7,905.5 | 10.30× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 158,203.0 | 15,250.4 | 10.37× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,295.8 | 220.1 | 10.43× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 655,897.1 | 62,765.3 | 10.45× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,037.1 | 194.9 | 10.45× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,449.5 | 329.6 | 10.47× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 656,102.0 | 62,547.4 | 10.49× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 696.6 | 66.3 | 10.51× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 693.7 | 65.9 | 10.53× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,441.0 | 231.6 | 10.54× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,475.0 | 232.5 | 10.65× faster |
| Output reuse: clip | 8 × 3, float64 | 1,781.0 | 165.9 | 10.74× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,140.5 | 106.2 | 10.74× faster |
| unravel index | 1,024 elements | 15,451.3 | 1,435.4 | 10.76× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,410.7 | 38,251.5 | 10.78× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,745.4 | 38,039.3 | 10.85× faster |
| Array method: all | 3 elements | 1,009.5 | 93.0 | 10.85× faster |
| any | 1,024 elements | 2,081.8 | 191.7 | 10.86× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,047,956.2 | 460,874.4 | 10.95× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,793.9 | 344.5 | 11.01× faster |
| Arguments: unique options | 512 elements | 30,370.1 | 2,740.7 | 11.08× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,483.9 | 2,812.3 | 11.19× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 173,756.9 | 15,403.4 | 11.28× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 89,380.9 | 7,919.0 | 11.29× faster |
| linspace: retstep=True | 8 samples | 4,555.1 | 403.1 | 11.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,841.3 | 339.3 | 11.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,544.0 | 1,193.0 | 11.35× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,675,150.2 | 930,043.4 | 11.48× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,979.2 | 32,346.4 | 11.53× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,965.7 | 32,285.0 | 11.55× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,847.0 | 246.1 | 11.57× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,481.2 | 643.6 | 11.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,081.4 | 1,290.4 | 11.69× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,689.0 | 228.5 | 11.77× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,816.8 | 26,876.2 | 11.79× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 343,463.7 | 29,030.4 | 11.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,108.0 | 1,275.8 | 11.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,588.0 | 1,058.0 | 11.90× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,859.3 | 26,593.6 | 11.91× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,116,468.8 | 928,445.8 | 11.97× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,540,018.6 | 462,255.2 | 11.98× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,380.2 | 28,465.6 | 12.03× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,481.8 | 26,375.6 | 12.04× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,635.8 | 218.9 | 12.04× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,703.0 | 2,377.0 | 12.08× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,792.5 | 231.2 | 12.08× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,553.6 | 26,219.6 | 12.11× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,251.3 | 513.8 | 12.17× faster |
| mean | 3 elements | 2,135.4 | 174.2 | 12.26× faster |
| amax | 3 elements | 1,197.7 | 97.5 | 12.28× faster |
| linspace: dtype=float64 | 8 samples | 4,714.8 | 383.9 | 12.28× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,995.5 | 2,191.5 | 12.32× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,805.2 | 27,720.5 | 12.37× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 344,021.9 | 27,742.4 | 12.40× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,654.4 | 213.7 | 12.42× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 343,198.6 | 27,568.6 | 12.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,581.1 | 367.5 | 12.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,758.0 | 1,022.0 | 12.48× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 885,890.8 | 70,703.2 | 12.53× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 863,146.6 | 68,787.8 | 12.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,510.9 | 1,634.2 | 12.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,453.3 | 27,251.8 | 12.57× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,579.8 | 1,395.7 | 12.60× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 345,254.0 | 27,383.4 | 12.61× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 343,223.6 | 27,176.8 | 12.63× faster |
| integer mod | 1,024 elements, int64 | 8,471.6 | 668.5 | 12.67× faster |
| integer remainder | 1,024 elements, int64 | 8,467.3 | 666.7 | 12.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,773.0 | 374.0 | 12.76× faster |
| sum | 3 elements | 1,252.8 | 97.9 | 12.79× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,237.7 | 954.8 | 12.82× faster |
| linalg.norm | 3 elements | 1,019.6 | 79.5 | 12.82× faster |
| amin | 3 elements | 1,242.3 | 96.8 | 12.83× faster |
| 3D vector length (norm) | pre-existing rows | 1,019.8 | 79.5 | 12.84× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 12,401.8 | 964.8 | 12.85× faster |
| argwhere | 3 elements | 1,906.6 | 147.7 | 12.91× faster |
| 2D vector length (norm) | pre-existing rows | 1,019.6 | 78.9 | 12.92× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,422.3 | 28,872.5 | 12.93× faster |
| Arguments: randint dtype | 8 Boolean elements | 4,675.7 | 361.1 | 12.95× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,459.4 | 28,840.0 | 12.95× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,414.0 | 648.7 | 12.97× faster |
| random.seed | seed value | 1,385.6 | 106.4 | 13.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,444.0 | 4,613.1 | 13.10× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,581.7 | 959.1 | 13.12× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 943,572.6 | 71,790.8 | 13.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,689.6 | 1,497.8 | 13.15× faster |
| integer floor divide | 1,024 elements, int64 | 8,358.4 | 634.9 | 13.17× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 277,815.8 | 21,041.0 | 13.20× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,533.9 | 4,573.6 | 13.24× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,756.9 | 132.3 | 13.28× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 37,526.5 | 2,819.8 | 13.31× faster |
| tile | 3 elements | 2,452.6 | 183.8 | 13.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,236.8 | 1,516.8 | 13.34× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 944,825.0 | 70,474.6 | 13.41× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 12,966.5 | 965.3 | 13.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,938.9 | 1,034.1 | 13.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,686.5 | 1,012.5 | 13.52× faster |
| unique: axis=0, return counts | 512 × 2 | 196,564.2 | 14,500.4 | 13.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,597.6 | 4,542.1 | 13.56× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,694.6 | 2,702.7 | 13.58× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,450.0 | 4,524.2 | 13.58× faster |
| 3D vector distance | pre-existing rows | 1,541.3 | 113.3 | 13.60× faster |
| operator.floordiv | 1,024 elements | 8,312.5 | 611.1 | 13.60× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,979.8 | 219.1 | 13.60× faster |
| 2D vector distance | pre-existing rows | 1,522.1 | 111.7 | 13.63× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,872.2 | 1,162.0 | 13.66× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,195.8 | 4,624.7 | 13.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,552.9 | 333.0 | 13.67× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 11,853.8 | 865.3 | 13.70× faster |
| distance | 3 elements | 1,547.1 | 112.9 | 13.71× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,382.7 | 4,604.7 | 13.76× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,634.0 | 336.5 | 13.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,994.0 | 1,013.0 | 13.81× faster |
| 3D vector squared distance | pre-existing rows | 980.4 | 70.9 | 13.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,739.5 | 342.5 | 13.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,657.6 | 4,582.7 | 13.89× faster |
| squared distance | 3 elements | 986.1 | 70.8 | 13.92× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,506.9 | 107.8 | 13.97× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,771.4 | 4,552.4 | 14.01× faster |
| 2D vector squared distance | pre-existing rows | 989.4 | 70.0 | 14.14× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,962.7 | 4,443.4 | 14.17× faster |
| roll | 1,024 elements | 6,470.0 | 456.4 | 14.17× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 20,802.1 | 1,463.4 | 14.21× faster |
| unique: axis=0, return index | 512 × 2 | 206,605.3 | 14,346.3 | 14.40× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,093.5 | 4,349.9 | 14.73× faster |
| Output reuse: any | 512 × 3, float64 | 7,618.2 | 516.7 | 14.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,560.5 | 309.0 | 14.76× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 4,706.9 | 318.9 | 14.76× faster |
| random.randint | 3 elements | 4,078.3 | 275.5 | 14.80× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,514.2 | 168.0 | 14.97× faster |
| normalize | 3 elements | 1,748.1 | 116.1 | 15.06× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,180.6 | 1,538.6 | 15.07× faster |
| all | 3 elements | 1,653.8 | 109.6 | 15.09× faster |
| 3D vector normalization | pre-existing rows | 1,760.6 | 114.1 | 15.43× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,976.4 | 14,749.9 | 15.52× faster |
| 2D vector normalization | pre-existing rows | 1,744.4 | 112.3 | 15.54× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,520.2 | 4,377.2 | 15.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,947.0 | 759.6 | 15.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,086.0 | 768.0 | 15.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,833.0 | 744.5 | 15.89× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,080.2 | 4,341.0 | 15.91× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,864.4 | 20,796.5 | 15.96× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,026.5 | 189.4 | 15.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,709.0 | 732.5 | 15.99× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 176,836.7 | 10,886.6 | 16.24× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 329,418.1 | 20,177.9 | 16.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,044.5 | 920.9 | 16.34× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,072.5 | 922.4 | 16.34× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,473.4 | 20,294.7 | 16.38× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,761.6 | 20,253.9 | 16.43× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 29,070.9 | 1,759.5 | 16.52× faster |
| nansum | 1,024 elements, finite/NaN | 7,194.8 | 434.5 | 16.56× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,845.0 | 292.4 | 16.57× faster |
| sum | 128 values, packed bool | 2,037.1 | 122.8 | 16.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,533.0 | 1,056.5 | 16.59× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 334,954.7 | 20,180.4 | 16.60× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 29,036.5 | 1,726.5 | 16.82× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,945.1 | 293.2 | 16.87× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,958.3 | 19,572.4 | 16.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,180.0 | 19,531.8 | 16.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 333,522.6 | 19,654.6 | 16.97× faster |
| roll | 3 elements | 5,800.6 | 340.1 | 17.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,784.0 | 337.0 | 17.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,894.5 | 749.9 | 17.19× faster |
| linspace | 3 elements | 4,212.6 | 244.7 | 17.21× faster |
| Output reuse: mean | 8 × 3, float64 | 3,877.1 | 224.2 | 17.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,913.0 | 341.6 | 17.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 754.5 | 17.36× faster |
| nanmin | 3 elements, finite/NaN | 2,448.0 | 140.9 | 17.37× faster |
| nanmax | 3 elements, finite/NaN | 2,493.9 | 142.0 | 17.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,489.2 | 196.0 | 17.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,084.5 | 733.0 | 17.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,072.5 | 720.5 | 18.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,719.9 | 148.7 | 18.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,588.3 | 195.6 | 18.35× faster |
| unique | 1,024 elements | 10,095.7 | 538.1 | 18.76× faster |
| unique: return counts | 8 elements | 8,673.9 | 459.7 | 18.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,658.5 | 298.5 | 18.96× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,152.3 | 271.2 | 19.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,482.6 | 760.9 | 19.03× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,752.0 | 302.0 | 19.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,778.6 | 195.7 | 19.31× faster |
| Output reuse: var | 8 × 3, float64 | 9,487.4 | 481.8 | 19.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,932.0 | 555.0 | 19.70× faster |
| allclose | 16 × 16, strided float64, broadcast column | 21,203.4 | 1,075.0 | 19.72× faster |
| Arguments: unique equal nan | 8 elements | 8,053.0 | 398.3 | 20.22× faster |
| coplanar: integer points | 576 elements | 33,094.0 | 1,623.6 | 20.38× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,319.5 | 1,154.0 | 21.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 21,561.5 | 1,022.5 | 21.09× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,332.0 | 2,856.6 | 21.47× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,796.1 | 2,869.1 | 21.54× faster |
| Output reuse: std | 8 × 3, float64 | 10,042.8 | 463.1 | 21.69× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,603.8 | 212.2 | 21.70× faster |
| isclose | 16 × 16, strided float64, broadcast column | 19,308.0 | 887.5 | 21.76× faster |
| Array protocol: contains | 3 int64 elements | 1,446.7 | 66.4 | 21.78× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,721.6 | 2,811.4 | 21.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,342.5 | 513.5 | 22.09× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,009.4 | 2,799.2 | 22.15× faster |
| sum | 16,384 values, packed bool | 9,853.9 | 441.8 | 22.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,279.5 | 504.5 | 22.36× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,154.0 | 1,122.5 | 22.41× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,931.0 | 218.1 | 22.61× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,737.0 | 430.0 | 22.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,815.0 | 550.0 | 23.30× faster |
| Arguments: var correction | 8 × 3, float64 | 9,400.0 | 395.7 | 23.75× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,772.2 | 738.6 | 24.06× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,285.0 | 838.0 | 24.21× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 32,882.7 | 1,357.0 | 24.23× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 12,977.3 | 532.6 | 24.37× faster |
| Arguments: isclose atol | 8 × 3, float64 | 13,159.7 | 531.6 | 24.75× faster |
| Arguments: unique options | 8 elements | 16,902.4 | 674.3 | 25.07× faster |
| nansum | 3 elements, finite/NaN | 3,549.7 | 141.0 | 25.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,252.3 | 397.1 | 25.81× faster |
| in-place mod | 1,024 elements | 9,027.4 | 339.0 | 26.63× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,604.0 | 473.1 | 26.64× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,626.9 | 356.1 | 27.03× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,380.7 | 2,118.7 | 27.08× faster |
| Arguments: std correction | 8 × 3, float64 | 9,948.4 | 362.6 | 27.44× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,792.3 | 2,087.3 | 27.69× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,334.5 | 444.0 | 27.78× faster |
| isclose | 3 elements | 13,192.5 | 474.8 | 27.78× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,067.2 | 352.9 | 28.52× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,388.8 | 2,044.5 | 28.56× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,665.5 | 2,030.6 | 28.89× faster |
| unique: return counts | 512 elements | 11,974.1 | 397.5 | 30.12× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,884.5 | 460.5 | 30.15× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 14,755.7 | 483.7 | 30.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,151.5 | 452.5 | 31.27× faster |
| unique | 3 elements | 7,258.0 | 228.5 | 31.77× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 14,634.9 | 404.4 | 36.19× faster |
| Arguments: allclose atol | 8 × 3, float64 | 14,870.8 | 404.2 | 36.79× faster |
| allclose | 3 elements | 15,052.2 | 351.2 | 42.86× faster |
| std | 3 elements | 9,518.6 | 199.9 | 47.61× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 16,639.6 | 342.3 | 48.61× faster |
| unique: axis=0, return index | 8 × 2 | 32,177.5 | 658.1 | 48.89× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 118,415.1 | 2,395.3 | 49.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 40,855.3 | 778.4 | 52.48× faster |
| var | 3 elements | 8,852.6 | 163.0 | 54.32× faster |
| unique: axis=0, return counts | 8 × 2 | 38,223.0 | 670.4 | 57.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,729.1 | 860.3 | 58.97× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,254.3 | 258.9 | 116.87× faster |
| cross | 3 elements | 14,548.6 | 116.6 | 124.76× faster |
| 3D vector cross product | pre-existing rows | 14,646.4 | 116.7 | 125.51× faster |
| Array protocol: repr | 3 int64 elements | 18,954.1 | 100.0 | 189.49× faster |
| coplanar | 4 points | 20,436.8 | 72.3 | 282.50× faster |
| coplanar | 1,024 points | 1,133,616.8 | 2,332.6 | 485.98× faster |
| get vector math | Python setting | — | 57.8 | — |
| set vector math | Python setting | — | 54.3 | — |
| vector math | Python setting | — | 1,056.5 | — |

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

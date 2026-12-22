# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-22 07:46 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**8813 benchmark measurements** · **4405 NumPy comparisons**

nvarray faster than NumPy: **4007/4405**
Output reuse at or above 2.0× NumPy: **745/1070**
Median nvarray vs NumPy: **2.72× faster** · Average nvarray vs NumPy: **3.98× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 4,966.7 | 62,900.0 | 12.66× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 2,425.0 | 16,625.0 | 6.86× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 320,333.3 | 1,492,533.4 | 4.66× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 2,136.4 | 9,190.9 | 4.30× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,100.0 | 12,800.0 | 4.13× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 16,315.0 | 51,275.0 | 3.14× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,100.0 | 8,399.9 | 2.71× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,183.7 | 3,180.0 | 2.69× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,198.5 | 3,213.8 | 2.68× slower |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,191.7 | 3,177.8 | 2.67× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,207.7 | 3,211.3 | 2.66× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,210.7 | 3,218.5 | 2.66× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,211.5 | 3,199.2 | 2.64× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 20,110.0 | 51,310.0 | 2.55× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,133.3 | 50,966.7 | 2.53× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,200.0 | 51,000.0 | 2.52× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,433.3 | 51,100.0 | 2.50× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,466.7 | 51,066.7 | 2.50× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,500.0 | 51,100.0 | 2.49× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,533.3 | 51,100.0 | 2.49× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,566.7 | 51,133.3 | 2.49× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 20,633.3 | 51,066.7 | 2.47× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,666.7 | 51,100.0 | 2.47× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 20,800.0 | 51,066.7 | 2.46× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 1,532,233.3 | 3,552,100.0 | 2.32× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,171.4 | 6,819.0 | 2.15× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,171.4 | 6,814.3 | 2.15× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 665,200.0 | 1,365,200.0 | 2.05× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,333.3 | 6,828.6 | 2.05× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 77,400.0 | 155,466.7 | 2.01× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 1,491,800.0 | 2,978,333.3 | 2.00× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,428.6 | 6,814.3 | 1.99× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 652,733.3 | 1,292,033.3 | 1.98× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,666.7 | 115,833.4 | 1.97× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 58,733.4 | 115,866.7 | 1.97× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,461.9 | 6,809.5 | 1.97× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,900.0 | 115,833.3 | 1.97× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 59,000.0 | 115,966.7 | 1.97× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 58,966.7 | 115,900.0 | 1.97× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 59,000.0 | 115,933.4 | 1.96× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 58,966.7 | 115,866.7 | 1.96× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,490.5 | 6,857.1 | 1.96× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 59,100.0 | 115,866.7 | 1.96× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 59,166.7 | 115,866.7 | 1.96× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 59,233.4 | 115,866.7 | 1.96× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,566.7 | 6,828.6 | 1.91× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,203.5 | 25,249.2 | 1.91× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,571.4 | 6,795.2 | 1.90× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,614.3 | 6,847.6 | 1.89× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 638,133.3 | 1,200,066.6 | 1.88× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,570.0 | 6,690.0 | 1.87× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,747.6 | 6,823.8 | 1.82× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,371.4 | 14,942.9 | 1.78× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,385.7 | 14,942.9 | 1.78× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 9,487.5 | 16,650.0 | 1.75× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 23,966.7 | 41,733.3 | 1.74× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 24,100.0 | 41,766.6 | 1.73× slower |
| stack: rank 1, bool, contiguous, axis=0 **NumPy wins** | 4,097 elements | 1,745.8 | 3,025.0 | 1.73× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 308.3 | 531.7 | 1.73× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 9,650.0 | 16,637.5 | 1.72× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,742.9 | 15,071.4 | 1.72× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,771.4 | 15,085.7 | 1.72× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,814.3 | 15,071.4 | 1.71× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 320,333.3 | 547,500.0 | 1.71× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 1,766.7 | 3,008.3 | 1.70× slower |
| Output reuse: stack: rank 1, bool, column, axis=0 **Below 2.0×** | 4,097 elements | 1,762.5 | 3,000.0 | 1.70× slower |
| stack: rank 1, bool, column, axis=0 **NumPy wins** | 4,097 elements | 1,775.0 | 3,020.8 | 1.70× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,857.1 | 15,071.4 | 1.70× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 325.0 | 550.0 | 1.69× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 8,914.3 | 15,071.4 | 1.69× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 8,900.0 | 15,042.9 | 1.69× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 9,014.3 | 15,042.9 | 1.67× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 9,071.4 | 15,057.1 | 1.66× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 326,733.3 | 531,766.7 | 1.63× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 1,677.2 | 2,684.2 | 1.60× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 77,233.3 | 119,766.6 | 1.55× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 53.3 | 82.4 | 1.55× slower |
| argmin: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 76,666.7 | 118,000.0 | 1.54× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 53.3 | 81.9 | 1.54× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 77,066.6 | 117,666.7 | 1.53× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 76,766.7 | 116,900.0 | 1.52× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 76,666.7 | 115,933.3 | 1.51× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 76,833.3 | 114,700.0 | 1.49× slower |
| argmin: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 4,097 × 128 | 744,533.3 | 1,096,433.3 | 1.47× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 1,507,000.0 | 2,208,433.3 | 1.47× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 76,833.3 | 112,066.7 | 1.46× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,845.4 | 12,854.5 | 1.45× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,872.7 | 12,890.9 | 1.45× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 39,633.3 | 57,333.3 | 1.45× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 43,700.0 | 62,933.3 | 1.44× slower |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 35,937 × 3 × 3 | 305,020.0 | 438,740.0 | 1.44× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 44,200.0 | 63,333.3 | 1.43× slower |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,550.0 | 9,261.0 | 1.41× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,845.5 | 12,500.0 | 1.41× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 39,700.0 | 56,033.3 | 1.41× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,575.0 | 14,925.0 | 1.41× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,163.6 | 12,918.2 | 1.41× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,587.5 | 14,912.5 | 1.41× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,918.2 | 12,527.3 | 1.40× slower |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,602.5 | 9,259.3 | 1.40× slower |
| logical and: int64 / float scalar first **NumPy wins** | 10,000 elements | 6,605.0 | 9,256.5 | 1.40× slower |
| argmin: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 80,633.4 | 112,833.3 | 1.40× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 8,091.7 | 11,316.7 | 1.40× slower |
| logical and: int64 / float scalar **NumPy wins** | 10,000 elements | 6,638.5 | 9,255.8 | 1.39× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 45,266.7 | 63,066.6 | 1.39× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 39,366.7 | 54,833.3 | 1.39× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 8,141.7 | 11,325.0 | 1.39× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,872.7 | 12,336.4 | 1.39× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,063.6 | 12,572.7 | 1.39× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,890.9 | 12,236.4 | 1.38× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 82,100.0 | 112,366.6 | 1.37× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,154.5 | 12,509.1 | 1.37× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,900.0 | 12,109.1 | 1.36× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 39,466.7 | 53,466.6 | 1.35× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 4,097 × 64 | 321,700.0 | 432,733.3 | 1.35× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 4,818.2 | 6,436.4 | 1.34× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,464.8 | 1,956.3 | 1.34× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,945.5 | 11,927.3 | 1.33× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 81,766.7 | 108,233.3 | 1.32× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,127.3 | 12,036.4 | 1.32× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 4,945.5 | 6,481.8 | 1.31× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 8,091.7 | 10,500.0 | 1.30× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,887.5 | 11,510.0 | 1.30× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 8,150.0 | 10,500.0 | 1.29× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,050.0 | 15,462.5 | 1.28× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,190.9 | 9,209.1 | 1.28× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 8,100.0 | 10,341.7 | 1.28× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 8,108.3 | 10,341.7 | 1.28× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 7,254.5 | 9,245.5 | 1.27× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 662.5 | 842.2 | 1.27× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 8,158.3 | 10,350.0 | 1.27× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 7,254.5 | 9,190.9 | 1.27× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 8,200.0 | 10,333.3 | 1.26× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 79,533.4 | 99,633.4 | 1.25× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 657.8 | 820.3 | 1.25× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 12,075.0 | 15,050.0 | 1.25× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 79,533.3 | 98,933.3 | 1.24× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 1,401,266.7 | 1,736,600.0 | 1.24× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,025.0 | 14,887.5 | 1.24× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,025.0 | 14,850.0 | 1.23× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,625.0 | 10,650.0 | 1.23× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 8,616.7 | 10,608.3 | 1.23× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 82,233.3 | 99,533.3 | 1.21× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,641.7 | 10,433.3 | 1.21× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 8,633.3 | 10,416.7 | 1.21× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 82,266.7 | 98,766.7 | 1.20× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,395.5 | 8,872.5 | 1.20× slower |
| argmin: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 4,097 × 64 | 318,333.4 | 381,533.3 | 1.20× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 15,866.7 | 18,983.3 | 1.20× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 15,900.0 | 18,983.3 | 1.19× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 80,000.0 | 95,433.3 | 1.19× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 576 × 2 × 3 × 3 | 12,023.5 | 14,338.5 | 1.19× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,933.3 | 18,983.3 | 1.19× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 15,916.7 | 18,950.0 | 1.19× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 79,900.0 | 94,933.4 | 1.19× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 12,037.5 | 14,275.0 | 1.19× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 12,050.0 | 14,287.5 | 1.19× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 12,075.0 | 14,287.5 | 1.18× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 12,087.5 | 14,300.0 | 1.18× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 13,187.5 | 15,550.0 | 1.18× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 19,650.0 | 23,016.7 | 1.17× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,883.3 | 18,516.7 | 1.17× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 19,833.3 | 23,050.0 | 1.16× slower |
| argmin: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 19,400.0 | 22,516.7 | 1.16× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 100,766.7 | 116,866.7 | 1.16× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 15,900.0 | 18,433.3 | 1.16× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,758.1 | 4,349.0 | 1.16× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 82,700.0 | 95,533.3 | 1.16× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 15,866.7 | 18,300.0 | 1.15× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 15,883.3 | 18,283.3 | 1.15× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,640.5 | 3,030.0 | 1.15× slower |
| argmin: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 40,200.0 | 46,100.0 | 1.15× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 82,666.6 | 94,733.4 | 1.15× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 47,300.0 | 54,200.0 | 1.15× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 47,566.7 | 54,433.4 | 1.14× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 19,650.0 | 22,483.3 | 1.14× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,853.1 | 10,108.2 | 1.14× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 4,097 × 64 | 317,000.0 | 360,733.3 | 1.14× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,175.0 | 14,912.5 | 1.13× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 4,097 × 64 | 363,133.3 | 409,200.0 | 1.13× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 19,800.0 | 22,166.7 | 1.12× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 19,633.3 | 21,966.7 | 1.12× slower |
| argmax: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 4,097 × 32 | 187,300.0 | 209,466.7 | 1.12× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 89,100.0 | 99,633.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,100.0 | 101,500.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,133.4 | 101,466.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 91,133.3 | 101,433.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,133.4 | 101,433.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,200.0 | 101,500.0 | 1.11× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 88,866.6 | 98,900.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,200.0 | 101,433.3 | 1.11× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 38,333.3 | 42,633.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 92,200.0 | 102,533.3 | 1.11× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 40,400.0 | 44,900.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,566.7 | 101,633.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,966.7 | 35,466.7 | 1.11× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 19,416.7 | 21,533.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,633.3 | 101,566.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,633.3 | 101,533.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,666.7 | 101,566.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 92,133.3 | 102,066.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,666.7 | 101,500.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,700.0 | 101,533.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,766.7 | 101,566.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 92,333.3 | 102,166.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,800.0 | 101,566.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,766.7 | 101,500.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 92,033.3 | 101,733.3 | 1.11× slower |
| stack: rank 2, float64, column, axis=0 **NumPy wins** | 4,097 × 3 | 6,425.0 | 7,100.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 92,700.0 | 102,433.3 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,833.3 | 101,466.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,833.3 | 101,466.7 | 1.10× slower |
| stack: rank 2, int64, column, axis=0 **NumPy wins** | 4,097 × 3 | 6,437.5 | 7,112.5 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 91,866.7 | 101,466.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 91,866.7 | 101,466.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 92,466.7 | 102,033.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,000.0 | 34,200.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,100.0 | 34,300.0 | 1.10× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 40,066.7 | 44,166.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,033.3 | 34,200.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,100.0 | 34,266.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,066.7 | 34,200.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,066.7 | 34,200.0 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 92,666.7 | 101,700.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,333.3 | 34,366.7 | 1.10× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 93,733.3 | 102,700.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,333.3 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,366.7 | 34,333.3 | 1.09× slower |
| argmin: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 4,097 × 32 | 182,933.3 | 200,200.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,142.9 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,400.0 | 34,333.3 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,128.6 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,128.6 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,014.3 | 13,128.6 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,028.6 | 13,142.9 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,400.0 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,433.3 | 34,333.4 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,433.3 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,071.4 | 13,171.4 | 1.09× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 19,583.3 | 21,350.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,500.0 | 34,333.4 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,500.0 | 34,333.3 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,500.0 | 34,333.3 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,500.0 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,566.6 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,566.7 | 34,300.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,600.0 | 34,333.4 | 1.09× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 94,133.4 | 102,266.7 | 1.09× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 4,097 × 64 | 317,400.0 | 344,766.7 | 1.09× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,233.3 | 42,600.0 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 31,633.3 | 34,333.4 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 31,633.3 | 34,333.3 | 1.09× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,187.5 | 14,312.5 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 31,600.0 | 34,266.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,633.3 | 34,300.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,700.0 | 34,333.4 | 1.08× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,200.0 | 43,533.3 | 1.08× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 88,000.0 | 95,180.0 | 1.08× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 13,187.5 | 14,262.5 | 1.08× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 35,200.0 | 38,033.3 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 31,800.0 | 34,333.3 | 1.08× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,833.3 | 34,333.4 | 1.08× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 35,133.3 | 37,866.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 31,833.3 | 34,300.0 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 31,833.3 | 34,300.0 | 1.08× slower |
| 2D reflected addition **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,400.0 | 1.08× slower |
| 2D reflected subtraction **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,400.0 | 1.08× slower |
| 2D reflected power **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 5,800.0 | 1.07× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,142.9 | 5,523.8 | 1.07× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 88,933.4 | 95,500.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,385.7 | 13,271.4 | 1.07× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,147.6 | 5,514.3 | 1.07× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 35,133.4 | 37,633.3 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,414.3 | 13,285.7 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 76.5 | 81.8 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.8 | 1.07× slower |
| concatenate: rank 4, int64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,532.0 | 10,178.0 | 1.07× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 40,100.0 | 42,800.0 | 1.07× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 35,200.0 | 37,566.6 | 1.07× slower |
| concatenate: rank 4, float64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,549.0 | 10,187.5 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,442.9 | 13,271.4 | 1.07× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,768.2 | 4,015.1 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,471.4 | 13,285.7 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,485.7 | 13,300.0 | 1.07× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,419.0 | 4,704.8 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,428.6 | 4,709.5 | 1.06× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 89,033.4 | 94,633.4 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,433.3 | 4,709.5 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,438.1 | 4,714.3 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,485.7 | 13,257.1 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,500.0 | 13,271.4 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,500.0 | 13,257.1 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,500.0 | 13,257.1 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 9 | 4,438.1 | 4,704.8 | 1.06× slower |
| 2D reflected power **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 4,999.9 | 5,300.0 | 1.06× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,100.0 | 42,500.0 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,500.0 | 13,242.9 | 1.06× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 89,660.0 | 94,980.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.8 | 81.3 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,542.9 | 13,271.4 | 1.06× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 40,333.3 | 42,666.7 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,447.6 | 4,704.8 | 1.06× slower |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 54,200.0 | 57,333.3 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,628.6 | 13,357.1 | 1.06× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,114.3 | 5,404.8 | 1.06× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 40,366.7 | 42,633.3 | 1.06× slower |
| argmin: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 4,097 × 32 | 169,866.6 | 179,400.0 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,557.1 | 13,257.1 | 1.06× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,585.7 | 13,285.7 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,600.0 | 13,285.7 | 1.05× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,142.9 | 5,404.8 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 97,166.7 | 102,066.7 | 1.05× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 4,097 × 32 | 165,133.3 | 173,333.3 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,671.4 | 13,300.0 | 1.05× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 4,625.0 | 4,854.2 | 1.05× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,562.9 | 8,984.5 | 1.05× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 4,670.8 | 4,895.8 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 97,366.7 | 102,033.3 | 1.05× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 4,679.2 | 4,900.0 | 1.05× slower |
| argmin: axis=0, width 64, float64, packed, periodic **NumPy wins** | 4,097 × 64 | 376,966.7 | 394,266.7 | 1.05× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,700.0 | 13,271.4 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,728.6 | 13,300.0 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 12,700.0 | 13,257.1 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,685.7 | 13,228.6 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 12,700.0 | 13,242.9 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 12,714.3 | 13,257.1 | 1.04× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 30,600.0 | 31,860.0 | 1.04× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 40,466.7 | 42,100.0 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 12,742.9 | 13,257.1 | 1.04× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 18,250.0 | 18,983.3 | 1.04× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 18,266.7 | 19,000.0 | 1.04× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,249.2 | 8,580.2 | 1.04× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,810.5 | 7,078.5 | 1.04× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 40,400.0 | 41,966.7 | 1.04× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 4,097 × 32 | 163,900.0 | 170,166.6 | 1.04× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 4,918.2 | 5,100.0 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 12,757.1 | 13,228.6 | 1.04× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 4,687.5 | 4,858.3 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,054.3 | 9,350.0 | 1.03× slower |
| Temporary arrays: add **NumPy wins** | 35,937 × 3, float64, matrix/matrix | 26,767.0 | 27,636.0 | 1.03× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 4,927.3 | 5,081.8 | 1.03× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 35,200.0 | 36,300.0 | 1.03× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 35,233.3 | 36,300.0 | 1.03× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 4,097 × 32 | 174,000.0 | 179,266.7 | 1.03× slower |
| argmin: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 44,800.0 | 46,100.0 | 1.03× slower |
| log10 **NumPy wins** | 1,024 elements | 4,720.0 | 4,850.0 | 1.03× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 480,581.2 | 493,671.3 | 1.03× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 31,020.0 | 31,820.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,647.6 | 4,766.7 | 1.03× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 5,281.0 | 5,414.3 | 1.03× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,788.8 | 10,034.8 | 1.03× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 9,442.0 | 9,678.0 | 1.02× slower |
| Slice assignment **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,578.6 | 14,940.6 | 1.02× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 4,097 × 32 | 173,933.3 | 178,000.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,728.6 | 4,833.3 | 1.02× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 41,600.0 | 42,500.0 | 1.02× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 2,960.5 | 3,023.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,657.1 | 4,752.4 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,738.1 | 4,833.3 | 1.02× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 5,323.8 | 5,428.6 | 1.02× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,718.3 | 6,847.7 | 1.02× slower |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 576 × 3 × 3 | 7,135.0 | 7,270.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,652.4 | 4,738.1 | 1.02× slower |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 490,855.0 | 499,208.0 | 1.02× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 7,818.2 | 7,945.5 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 9 | 4,690.5 | 4,766.7 | 1.02× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 7,872.7 | 7,981.8 | 1.01× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,881.8 | 7,972.7 | 1.01× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 2,989.0 | 3,023.0 | 1.01× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,152.4 | 5,209.5 | 1.01× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,157.1 | 5,214.3 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,876.7 | 6,948.6 | 1.01× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 576 × 3 × 5 | 7,900.0 | 7,981.8 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,875.0 | 6,946.2 | 1.01× slower |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 404.3 | 408.2 | 1.01× slower |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 398.8 | 402.5 | 1.01× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 576 × 3 × 5 | 7,872.7 | 7,945.5 | 1.01× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,881.8 | 7,954.6 | 1.01× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 18,233.3 | 18,400.0 | 1.01× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 155,280.0 | 156,500.0 | 1.01× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,123.5 | 7,147.8 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,728.6 | 4,742.9 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,738.1 | 4,752.4 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,804.8 | 4,819.1 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.4 | 51.5 | 1.00× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 35,133.3 | 35,233.3 | 1.00× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 576.0 | 577.5 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 9 | 4,723.8 | 4,733.3 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,728.6 | 4,738.1 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.5 | 51.6 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,814.3 | 4,819.0 | 1.00× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 40,433.3 | 40,466.7 | 1.00× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 18,250.0 | 18,250.0 | 1.00× slower |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 35,200.0 | 35,200.0 | same speed |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 40,433.3 | 40,433.3 | same speed |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 40,466.7 | 40,466.7 | same speed |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 40,466.7 | 40,433.3 | 1.00× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 510,209.5 | 509,582.5 | 1.00× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 44,166.7 | 44,100.0 | 1.00× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,691.7 | 4,683.3 | 1.00× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,183.3 | 23,116.7 | 1.00× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,776.2 | 4,757.1 | 1.00× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,206.5 | 7,177.5 | 1.00× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,214.5 | 7,172.5 | 1.01× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 45,033.3 | 44,766.7 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,104.8 | 10,035.8 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,861.9 | 4,828.6 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,785.7 | 4,752.4 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,766.7 | 4,733.3 | 1.01× faster |
| sinh | 1,024 elements | 4,925.3 | 4,890.7 | 1.01× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,257.1 | 5,214.3 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,785.7 | 4,742.9 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,032.2 | 6,964.3 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,137.0 | 6,073.7 | 1.01× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 402.0 | 397.8 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,487.0 | 4,438.7 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,458.0 | 4,408.2 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,160.5 | 5,100.5 | 1.01× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 181,833.3 | 179,633.3 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,866.7 | 4,804.8 | 1.01× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 184,133.3 | 181,700.0 | 1.01× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,281.0 | 5,209.5 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,323.5 | 4,265.0 | 1.01× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,916.7 | 4,850.0 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,400.0 | 1.02× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 50,833.3 | 50,033.3 | 1.02× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 173,866.7 | 170,966.7 | 1.02× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,937.5 | 4,854.2 | 1.02× faster |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 590.0 | 580.0 | 1.02× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,770.2 | 2,721.1 | 1.02× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,192.5 | 3,133.7 | 1.02× faster |
| log1p | 1,024 elements | 4,855.5 | 4,764.5 | 1.02× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,319.0 | 5,219.0 | 1.02× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,770.8 | 4,675.0 | 1.02× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,333.3 | 5,223.8 | 1.02× faster |
| arcsin | 1,024 elements | 4,241.5 | 4,150.8 | 1.02× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 174,000.0 | 170,200.0 | 1.02× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 497,488.0 | 486,562.7 | 1.02× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,392.3 | 7,228.5 | 1.02× faster |
| arctan2 | 1,024 elements | 8,696.6 | 8,493.2 | 1.02× faster |
| arctan | 1,024 elements | 3,608.3 | 3,517.5 | 1.03× faster |
| log2 | 1,024 elements | 3,141.8 | 3,059.3 | 1.03× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,691.7 | 4,566.7 | 1.03× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,225.0 | 8,975.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 199.1 | 193.7 | 1.03× faster |
| log | 1,024 elements | 3,166.5 | 3,079.0 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,288.8 | 9,025.0 | 1.03× faster |
| expm1 | 1,024 elements | 2,991.0 | 2,904.2 | 1.03× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,080.0 | 3,960.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,332.3 | 10,995.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,461.0 | 5,294.3 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,150.0 | 7,899.9 | 1.03× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 22,916.7 | 22,200.0 | 1.03× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 43,900.0 | 42,500.0 | 1.03× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,794.7 | 2,705.3 | 1.03× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,250.0 | 22,500.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.0 | 1.03× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,087.5 | 8,787.5 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,895.2 | 4,733.3 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,890.5 | 4,723.8 | 1.04× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 408.8 | 394.5 | 1.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,985.7 | 4,809.5 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 10,900.1 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,143.3 | 3,995.5 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,540.0 | 4,377.8 | 1.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,895.2 | 4,719.1 | 1.04× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,519.5 | 7,243.0 | 1.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,985.7 | 4,800.0 | 1.04× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,233.3 | 36,800.0 | 1.04× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 212,541.2 | 204,540.7 | 1.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,914.3 | 4,728.6 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,492.7 | 4,320.3 | 1.04× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,750.0 | 4,566.7 | 1.04× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 44,200.0 | 42,466.7 | 1.04× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,050.0 | 10,615.5 | 1.04× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 395.5 | 379.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 8,900.0 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.1 | 6,500.0 | 1.05× faster |
| exp | 1,024 elements | 2,323.2 | 2,220.8 | 1.05× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 4,097 × 9 | 20,600.0 | 19,633.3 | 1.05× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,212.5 | 8,762.5 | 1.05× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,799.9 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 4,097 × 9 | 20,700.0 | 19,633.3 | 1.05× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 22,900.0 | 21,716.7 | 1.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 23,733.4 | 22,500.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.1 | 9,000.0 | 1.06× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,252.7 | 2,130.5 | 1.06× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 4,097 × 9 | 20,733.3 | 19,600.0 | 1.06× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,437.2 | 3,248.5 | 1.06× faster |
| sin | 1,024 elements | 4,128.4 | 3,899.8 | 1.06× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 385,133.3 | 363,766.7 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,700.0 | 11,050.0 | 1.06× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,437.5 | 8,912.5 | 1.06× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 24,866.7 | 23,466.7 | 1.06× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 399.5 | 377.0 | 1.06× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,475.0 | 8,925.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,350.0 | 8,800.1 | 1.06× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,312.5 | 8,762.5 | 1.06× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 23,666.7 | 22,266.7 | 1.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 4,097 × 9 | 20,833.3 | 19,600.0 | 1.06× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,157.5 | 8,601.0 | 1.06× faster |
| tan | 1,024 elements | 3,729.7 | 3,501.6 | 1.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 4,097 × 9 | 20,533.3 | 19,266.7 | 1.07× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,233.3 | 37,733.3 | 1.07× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 4,097 × 9 | 20,566.7 | 19,266.7 | 1.07× faster |
| Array method: tolist | 3 elements | 104.2 | 97.5 | 1.07× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 44,900.0 | 42,000.0 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,740.0 | 2,560.0 | 1.07× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 44,966.7 | 41,933.3 | 1.07× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 463.0 | 431.8 | 1.07× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 368,733.3 | 343,766.7 | 1.07× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,333.4 | 37,600.0 | 1.07× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 4,097 × 9 | 20,633.3 | 19,233.3 | 1.07× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 165,120.0 | 153,820.0 | 1.07× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,667.0 | 7,134.0 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,499.9 | 7,899.9 | 1.08× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,137.5 | 5,699.5 | 1.08× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 24,266.7 | 22,500.0 | 1.08× faster |
| cos | 1,024 elements | 2,858.8 | 2,650.5 | 1.08× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 4,097 × 9 | 20,766.7 | 19,233.3 | 1.08× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 3,871.5 | 3,584.0 | 1.08× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 978.8 | 905.3 | 1.08× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 37,911.5 | 35,037.0 | 1.08× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 707.5 | 653.8 | 1.08× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,552.2 | 6,973.8 | 1.08× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 4,954.2 | 4,570.8 | 1.08× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,909.1 | 6,363.6 | 1.09× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 4,970.8 | 4,575.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 84.2 | 77.4 | 1.09× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,017,533.3 | 2,771,100.0 | 1.09× faster |
| Arguments: array copy | 8 × 3, float64 | 94.0 | 86.2 | 1.09× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 6,936.4 | 6,363.6 | 1.09× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,750.0 | 2,522.9 | 1.09× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,284.5 | 9,430.0 | 1.09× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,313.0 | 9,419.0 | 1.09× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,570.5 | 3,259.8 | 1.10× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,316.9 | 2,112.3 | 1.10× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,777.1 | 2,531.2 | 1.10× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,027.3 | 6,400.0 | 1.10× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 224,326.0 | 204,295.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 92.0 | 83.8 | 1.10× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,045.5 | 6,409.1 | 1.10× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,406.5 | 5,815.0 | 1.10× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 74,666.7 | 67,766.7 | 1.10× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,900.0 | 1.10× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 3,907.0 | 3,542.5 | 1.10× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,683.5 | 6,964.8 | 1.10× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 224,404.3 | 203,347.0 | 1.10× faster |
| Arguments: ravel multi index modes | 512 elements | 2,280.0 | 2,065.0 | 1.10× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,787.5 | 2,518.7 | 1.11× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,321.5 | 2,096.9 | 1.11× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 439,722.7 | 396,803.0 | 1.11× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,797.9 | 2,520.8 | 1.11× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 450.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 54,500.3 | 49,029.0 | 1.11× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,336.2 | 92,818.5 | 1.11× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,352.3 | 2,112.3 | 1.11× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,206.5 | 92,646.5 | 1.11× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 45,133.3 | 40,466.7 | 1.12× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 45,100.0 | 40,433.3 | 1.12× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,176.5 | 7,322.7 | 1.12× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,818.7 | 2,522.9 | 1.12× faster |
| stack: rank 3, bool, inner step, axis=0 | 4,097 × 3 × 5 | 41,200.0 | 36,833.3 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,439.0 | 44,184.7 | 1.12× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,825.0 | 2,520.8 | 1.12× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,009.1 | 6,245.4 | 1.12× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,556.0 | 92,251.0 | 1.12× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,125.0 | 8,125.0 | 1.12× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,281,166.7 | 2,918,466.7 | 1.12× faster |
| arccos | 1,024 elements | 4,581.4 | 4,056.5 | 1.13× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,009.1 | 6,200.0 | 1.13× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,127.3 | 6,281.8 | 1.13× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,313.8 | 2,036.9 | 1.14× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,312.5 | 8,162.5 | 1.14× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 44,133.3 | 38,666.7 | 1.14× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,320.0 | 2,029.2 | 1.14× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 40,333.3 | 35,266.7 | 1.14× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 40,300.0 | 35,200.0 | 1.14× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,027.5 | 3,511.0 | 1.15× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,909.1 | 6,009.1 | 1.15× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,344.6 | 2,036.9 | 1.15× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,040.0 | 3,509.5 | 1.15× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,822.9 | 2,452.1 | 1.15× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,300.0 | 40,166.7 | 1.15× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,847.0 | 2,468.5 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,694.5 | 10,129.0 | 1.15× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,833.3 | 2,452.1 | 1.16× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,821.6 | 1,571.1 | 1.16× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,824.7 | 1,570.1 | 1.16× faster |
| Array method: reshape | 1,024 elements | 151.1 | 129.8 | 1.16× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 238,153.5 | 204,156.0 | 1.17× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,531.2 | 3,027.0 | 1.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.1 | 7,199.9 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.1 | 7,099.9 | 1.17× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 192.0 | 163.8 | 1.17× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,879.2 | 2,450.0 | 1.18× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,670.0 | 2,260.0 | 1.18× faster |
| arange: integer step | 10,000 elements | 2,018.2 | 1,706.5 | 1.18× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 444,821.5 | 375,231.5 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 161.0 | 135.8 | 1.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,400.0 | 7,912.5 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 214.4 | 180.4 | 1.19× faster |
| Array method: transpose | 1,024 elements | 176.0 | 148.0 | 1.19× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 265,087.2 | 222,872.0 | 1.19× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,893.7 | 2,431.3 | 1.19× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,902.1 | 2,435.4 | 1.19× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,316.9 | 1,941.5 | 1.19× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,938.5 | 1,622.5 | 1.19× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,323.1 | 1,943.1 | 1.20× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,790.0 | 3,170.0 | 1.20× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,321.5 | 1,936.9 | 1.20× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,475.0 | 7,900.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 360.0 | 300.0 | 1.20× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,323.1 | 1,933.8 | 1.20× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 9,612.5 | 8,000.0 | 1.20× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 446,612.5 | 371,669.3 | 1.20× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,950.0 | 2,450.0 | 1.20× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,673.5 | 3,038.8 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 119.5 | 98.7 | 1.21× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,355.4 | 1,941.5 | 1.21× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 9,687.5 | 7,975.0 | 1.21× faster |
| Arguments: identity dtype | 512 × 512, int64 | 19,680.0 | 16,180.0 | 1.22× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,352.3 | 1,933.8 | 1.22× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 50,900.0 | 41,700.0 | 1.22× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 50,966.7 | 41,733.3 | 1.22× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 51,333.3 | 42,033.3 | 1.22× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 51,200.0 | 41,866.7 | 1.22× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,393.7 | 2,770.3 | 1.23× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,812.4 | 1,471.1 | 1.23× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,026.0 | 1,644.5 | 1.23× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,048.3 | 13,826.3 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,154.5 | 5,800.0 | 1.23× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,252.5 | 8,291.0 | 1.24× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 275,457.2 | 222,371.5 | 1.24× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,822.7 | 1,471.1 | 1.24× faster |
| Array method: transpose | 3 elements | 185.2 | 149.5 | 1.24× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,833.0 | 1,471.1 | 1.25× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 4,393.0 | 3,518.0 | 1.25× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 46,733.3 | 37,400.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,254.5 | 5,800.0 | 1.25× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 212,040.0 | 169,500.0 | 1.25× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,794.5 | 4,626.8 | 1.25× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,818.6 | 1,449.5 | 1.25× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,820.6 | 1,449.5 | 1.26× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,850.5 | 1,473.2 | 1.26× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,280.0 | 4,200.0 | 1.26× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,824.7 | 1,450.5 | 1.26× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,823.7 | 1,449.5 | 1.26× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 251,900.0 | 200,120.0 | 1.26× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,829.9 | 1,447.4 | 1.26× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,830.9 | 1,447.4 | 1.26× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 27,260.0 | 21,520.0 | 1.27× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 7,409.1 | 5,845.5 | 1.27× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,284.5 | 5,743.5 | 1.27× faster |
| Array method: ravel | 3 elements | 100.4 | 79.1 | 1.27× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 365.0 | 287.3 | 1.27× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 7,418.2 | 5,836.4 | 1.27× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,406.7 | 39,657.5 | 1.27× faster |
| minimum | 512 × 1, float64 | 450.7 | 354.2 | 1.27× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,334.2 | 5,759.5 | 1.27× faster |
| Array method: ravel | 1,024 elements | 100.5 | 78.9 | 1.27× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,114.0 | 2,443.9 | 1.27× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,343.5 | 5,755.0 | 1.28× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 3,133.3 | 2,447.4 | 1.28× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 251,804.3 | 196,642.8 | 1.28× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 217,304.5 | 169,275.0 | 1.28× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,910.0 | 8,495.5 | 1.28× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 4,748.5 | 3,691.0 | 1.29× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 10,911.0 | 8,476.5 | 1.29× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 4,755.0 | 3,690.5 | 1.29× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 218,453.7 | 169,212.5 | 1.29× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,096.3 | 1,622.5 | 1.29× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 252,937.0 | 195,655.5 | 1.29× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 67,133.3 | 51,800.0 | 1.30× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 55,100.0 | 42,400.0 | 1.30× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,868.5 | 39,903.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 104.0 | 80.0 | 1.30× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 27,960.0 | 21,500.0 | 1.30× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,480.7 | 6,517.3 | 1.30× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,666.7 | 42,000.0 | 1.30× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 317.8 | 244.0 | 1.30× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,696.1 | 2,066.9 | 1.30× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 872.2 | 668.0 | 1.31× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,291.0 | 1,754.5 | 1.31× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 289,911.3 | 222,009.7 | 1.31× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 290,936.0 | 222,456.0 | 1.31× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 690,020.0 | 526,700.0 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,790.2 | 38,760.8 | 1.31× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,640.0 | 1,250.0 | 1.31× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 872.0 | 663.8 | 1.31× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 317.7 | 241.5 | 1.32× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 231,560.0 | 175,760.0 | 1.32× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 259,399.7 | 196,732.0 | 1.32× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,323.5 | 19,175.2 | 1.32× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,205.5 | 6,209.0 | 1.32× faster |
| Array method: reshape | 3 elements | 151.0 | 114.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,586.0 | 35,007.2 | 1.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 83,900.0 | 63,000.0 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,984.0 | 4,492.2 | 1.33× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,131.5 | 19,610.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 450.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 83,833.4 | 62,866.7 | 1.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 83,933.4 | 62,900.0 | 1.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 83,900.0 | 62,866.7 | 1.33× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 20,965.0 | 15,695.0 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,499.7 | 3,360.0 | 1.34× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,734.8 | 2,786.0 | 1.34× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 732.3 | 545.5 | 1.34× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,645.5 | 6,436.4 | 1.34× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 6,700.1 | 1.34× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 6,700.1 | 1.34× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 8,745.5 | 6,509.1 | 1.34× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,922.0 | 1,430.5 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,365.4 | 1,015.4 | 1.34× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,480.3 | 6,300.3 | 1.35× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,672.7 | 6,436.4 | 1.35× faster |
| arange: integer step float dtype | 10,000 elements | 3,421.8 | 2,534.3 | 1.35× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,200.0 | 4,587.5 | 1.35× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 716,320.0 | 529,800.0 | 1.35× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 311.8 | 230.5 | 1.35× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 51,166.6 | 37,800.0 | 1.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,556.8 | 3,363.5 | 1.35× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,934.8 | 1,427.3 | 1.36× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 6,225.0 | 4,587.5 | 1.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.1 | 6,700.1 | 1.36× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 8,818.2 | 6,490.9 | 1.36× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 322.0 | 236.8 | 1.36× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,583.0 | 3,364.5 | 1.36× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 447.2 | 326.5 | 1.37× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 289.8 | 211.5 | 1.37× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,420.7 | 1,036.5 | 1.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 6,700.1 | 1.37× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,529.5 | 3,284.7 | 1.38× faster |
| float64 | scalar 1,024 | 108.5 | 78.5 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 650.0 | 1.38× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,531.5 | 3,272.0 | 1.38× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,556.5 | 2,566.3 | 1.39× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 451.2 | 325.5 | 1.39× faster |
| Arguments: ravel multi index modes | 8 elements | 656.5 | 473.5 | 1.39× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 6,450.0 | 4,650.0 | 1.39× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,976.5 | 147,490.8 | 1.39× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 6,487.5 | 4,662.5 | 1.39× faster |
| float64 | scalar 3 | 109.2 | 78.5 | 1.39× faster |
| arange: fractional step | 10,000 elements | 3,498.5 | 2,508.3 | 1.39× faster |
| arange: descending float | 10,000 elements | 3,499.0 | 2,507.5 | 1.40× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 299.0 | 214.2 | 1.40× faster |
| negative | 1,024 elements | 429.6 | 307.3 | 1.40× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 4,800.0 | 3,433.4 | 1.40× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 60,900.0 | 43,500.0 | 1.40× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 500.0 | 1.40× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,631.7 | 3,290.8 | 1.41× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 360.0 | 255.0 | 1.41× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 849.9 | 1.41× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 238,310.0 | 168,781.3 | 1.41× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 61,366.7 | 43,366.7 | 1.42× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 5,000.0 | 3,533.4 | 1.42× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 4,097 × 3 | 23,500.0 | 16,562.5 | 1.42× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 4,097 × 3 | 23,500.0 | 16,562.5 | 1.42× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 4,097 × 3 | 23,575.0 | 16,612.5 | 1.42× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 285.7 | 201.3 | 1.42× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,689.0 | 2,594.5 | 1.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.1 | 7,800.1 | 1.42× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 44,466.7 | 31,066.7 | 1.43× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 789,620.0 | 551,400.0 | 1.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,381.8 | 6,536.4 | 1.44× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 321.3 | 223.7 | 1.44× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,400.0 | 6,545.5 | 1.44× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,525.0 | 7,325.0 | 1.44× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,587.5 | 7,362.5 | 1.44× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,062.5 | 2,825.0 | 1.44× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,333.3 | 32,200.0 | 1.44× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 270.5 | 187.8 | 1.44× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,593,240.0 | 1,103,220.0 | 1.44× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,075.0 | 2,820.8 | 1.44× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 **Below 2.0×** | 576 × 3 × 5 | 13,236.4 | 9,154.5 | 1.45× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 277.0 | 191.5 | 1.45× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 24,814.0 | 17,145.5 | 1.45× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 9,554.6 | 6,600.0 | 1.45× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,533.4 | 51,466.7 | 1.45× faster |
| Arguments: ones dtype | 512 × 3, int64 | 920.0 | 635.0 | 1.45× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 74,533.4 | 51,433.3 | 1.45× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,254.5 | 9,145.5 | 1.45× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,433.3 | 51,300.0 | 1.45× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 74,500.0 | 51,333.3 | 1.45× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 74,500.0 | 51,333.3 | 1.45× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,117.8 | 1,458.5 | 1.45× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 9,572.7 | 6,590.9 | 1.45× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,104.2 | 2,825.0 | 1.45× faster |
| iterable | 1,024 elements | 109.0 | 75.0 | 1.45× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,309.1 | 9,154.6 | 1.45× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 74,666.7 | 51,266.7 | 1.46× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,336.4 | 9,145.5 | 1.46× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,087.5 | 2,795.8 | 1.46× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 25,007.0 | 17,083.0 | 1.46× faster |
| iterable | 3 elements | 109.5 | 74.7 | 1.46× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 233,440.0 | 158,260.0 | 1.48× faster |
| zeros | 1,024 elements | 247.6 | 167.0 | 1.48× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 254.2 | 171.5 | 1.48× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,447.3 | 1,649.8 | 1.48× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 7,750.0 | 1.48× faster |
| arange: integer step float dtype | 576 elements | 504.0 | 339.2 | 1.49× faster |
| Arguments: empty dtype | 8 × 3, int64 | 190.0 | 127.5 | 1.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,350.5 | 93,470.8 | 1.49× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 192.5 | 129.0 | 1.49× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,495.0 | 93,470.5 | 1.49× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 77,000.0 | 51,566.7 | 1.49× faster |
| Arguments: allclose atol | 512 × 3, float64 | 13,050.0 | 8,730.0 | 1.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 2,986.2 | 1,996.9 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 2,983.1 | 1,993.8 | 1.50× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,795.4 | 3,868.2 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 2,987.7 | 1,993.8 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 448.0 | 298.5 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 2,981.5 | 1,986.2 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 2,980.0 | 1,984.6 | 1.50× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,561.5 | 3,701.7 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 2,998.5 | 1,995.4 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 2,989.2 | 1,989.2 | 1.50× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 82,233.3 | 54,700.0 | 1.50× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 328.5 | 218.5 | 1.50× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 2,989.2 | 1,986.2 | 1.51× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 79,800.0 | 53,000.0 | 1.51× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,693.0 | 1,787.7 | 1.51× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 2,990.8 | 1,983.1 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,003.1 | 1,990.8 | 1.51× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 350.5 | 232.3 | 1.51× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,420.0 | 940.0 | 1.51× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 352.2 | 233.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 7,595.2 | 5,023.8 | 1.51× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 216.3 | 143.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 7,600.0 | 5,023.8 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,001.5 | 1,983.1 | 1.51× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,569.8 | 1,036.6 | 1.51× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 4,261.0 | 2,813.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 7,604.8 | 5,019.0 | 1.52× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 7,604.8 | 5,014.3 | 1.52× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 7,604.8 | 5,014.3 | 1.52× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,718.2 | 3,109.1 | 1.52× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 7,619.0 | 5,019.1 | 1.52× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 4,709.1 | 3,100.0 | 1.52× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 4,296.5 | 2,823.0 | 1.52× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,500.0 | 5,581.8 | 1.52× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,018.2 | 6,572.7 | 1.52× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,990.9 | 6,554.5 | 1.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 7,895.2 | 5,171.4 | 1.53× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,282.5 | 8,685.5 | 1.53× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,100.0 | 37,333.3 | 1.53× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 230.0 | 150.0 | 1.53× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,300.0 | 36,700.0 | 1.53× faster |
| nvarray | 1,024 elements | 245.8 | 160.1 | 1.53× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 56,333.3 | 36,700.0 | 1.53× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 4,872.7 | 3,172.7 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,266.7 | 36,633.3 | 1.54× faster |
| integer add | 1,024 elements, int64 | 487.1 | 317.1 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,333.3 | 36,666.7 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 19,512.5 | 12,700.0 | 1.54× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 11,972.7 | 7,790.9 | 1.54× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 4,890.9 | 3,181.8 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,266.7 | 36,600.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 7,914.3 | 5,147.6 | 1.54× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,762.5 | 7,000.0 | 1.54× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 12,090.9 | 7,863.6 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,600.0 | 36,800.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,300.0 | 36,600.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 19,287.5 | 12,537.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 56,566.7 | 36,766.7 | 1.54× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 11,972.7 | 7,781.8 | 1.54× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 12,100.0 | 7,863.6 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 19,275.0 | 12,525.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 19,300.0 | 12,537.5 | 1.54× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,007.3 | 1,303.8 | 1.54× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,190.9 | 6,618.2 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 19,287.5 | 12,525.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 19,287.5 | 12,525.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 56,566.7 | 36,733.3 | 1.54× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 4,188,366.7 | 2,719,166.7 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 57,200.0 | 37,133.3 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 19,300.0 | 12,525.0 | 1.54× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,268.0 | 8,605.0 | 1.54× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,249.8 | 810.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,600.0 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 19,512.5 | 12,650.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 56,766.7 | 36,800.0 | 1.54× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,209.1 | 6,618.2 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,666.7 | 36,733.3 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 19,537.5 | 12,662.5 | 1.54× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 19,587.5 | 12,687.5 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 56,666.7 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 56,666.7 | 36,700.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,666.7 | 36,700.0 | 1.54× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 10,925.0 | 7,075.0 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,766.7 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,766.7 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,063.1 | 1,981.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,733.3 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 19,575.0 | 12,662.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,066.2 | 1,983.1 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 56,800.0 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 56,800.0 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,069.2 | 1,984.6 | 1.55× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,036.4 | 7,781.8 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 56,833.3 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 7,847.6 | 5,071.4 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 56,800.0 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 56,800.0 | 36,700.0 | 1.55× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,800.0 | 6,975.0 | 1.55× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 10,975.0 | 7,087.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,073.8 | 1,984.6 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 19,612.5 | 12,662.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 19,612.5 | 12,662.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,064.6 | 1,978.5 | 1.55× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 12,181.8 | 7,863.6 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 19,625.0 | 12,662.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 56,933.3 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 56,933.3 | 36,733.3 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 19,637.5 | 12,662.5 | 1.55× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,094.5 | 1,350.5 | 1.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,800.1 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 19,650.0 | 12,662.5 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 7,990.5 | 5,147.6 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 57,000.0 | 36,700.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,095.4 | 1,990.8 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 19,675.0 | 12,650.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,084.6 | 1,983.1 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 19,700.0 | 12,662.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 7,847.6 | 5,042.9 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 19,725.0 | 12,675.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 19,687.5 | 12,650.0 | 1.56× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 81,733.3 | 52,500.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 19,725.0 | 12,662.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,019.0 | 5,138.1 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 19,787.5 | 12,675.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,107.7 | 1,989.2 | 1.56× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,787.5 | 6,262.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 8,057.1 | 5,152.4 | 1.56× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,387.5 | 2,804.2 | 1.56× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 9,975.0 | 6,375.0 | 1.56× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,933.5 | 10,177.3 | 1.57× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,825.0 | 6,275.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 19,787.5 | 12,637.5 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 7,919.0 | 5,057.1 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 7,914.3 | 5,052.4 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,095.4 | 1,975.4 | 1.57× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 304.0 | 194.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 19,850.0 | 12,662.5 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 19,812.5 | 12,637.5 | 1.57× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,630.5 | 1,677.5 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 19,800.0 | 12,625.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 8,052.4 | 5,128.6 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 19,862.5 | 12,650.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 19,825.0 | 12,625.0 | 1.57× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 7,933.3 | 5,047.6 | 1.57× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,429.2 | 2,816.7 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,938.1 | 5,047.6 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 7,961.9 | 5,061.9 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,098.5 | 1,969.2 | 1.57× faster |
| nvarray | 3 elements | 134.6 | 85.5 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 7,957.1 | 5,052.4 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,104.6 | 1,970.8 | 1.58× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 13,045.0 | 8,280.0 | 1.58× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,701.8 | 1,714.0 | 1.58× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,545.8 | 2,883.3 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 7,966.7 | 5,052.4 | 1.58× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,800.1 | 1.58× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,283.5 | 17,919.0 | 1.58× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 10,050.0 | 6,362.5 | 1.58× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,654.5 | 1,680.5 | 1.58× faster |
| interp.periodic | 1,024 elements | 25,758.3 | 16,286.5 | 1.58× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 109,463.3 | 69,175.2 | 1.58× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,200.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 7,990.5 | 5,042.9 | 1.58× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,516.0 | 5,373.5 | 1.58× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 85,766.7 | 54,033.3 | 1.59× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,512.3 | 952.3 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 8,181.0 | 5,142.9 | 1.59× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,563.6 | 7,890.9 | 1.59× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 12,727.3 | 7,981.8 | 1.59× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 12,718.2 | 7,972.7 | 1.60× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,590.9 | 7,890.9 | 1.60× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 321.0 | 200.7 | 1.60× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 943,900.0 | 590,200.0 | 1.60× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 85,366.7 | 53,366.7 | 1.60× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,399.9 | 1,500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 8,195.2 | 5,119.0 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 8,085.7 | 5,047.6 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 8,095.2 | 5,052.4 | 1.60× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,547.6 | 3,454.9 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 8,090.5 | 5,038.1 | 1.61× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 8,466.5 | 5,271.0 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 8,095.2 | 5,038.1 | 1.61× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,629.2 | 2,875.0 | 1.61× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,345.3 | 8,905.5 | 1.61× faster |
| empty | 3 elements | 134.8 | 83.5 | 1.61× faster |
| zeros | 3 elements | 134.7 | 83.4 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,190.8 | 1,972.3 | 1.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,189.2 | 1,970.8 | 1.62× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,318.2 | 4,518.2 | 1.62× faster |
| sqrt | 1,024 elements | 630.6 | 388.8 | 1.62× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 6,739.5 | 4,154.0 | 1.62× faster |
| abs | 1,024 elements | 432.1 | 265.9 | 1.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,190.8 | 1,963.1 | 1.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,204.6 | 1,970.8 | 1.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,207.7 | 1,967.7 | 1.63× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 4,607.5 | 2,826.0 | 1.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,209.2 | 1,967.7 | 1.63× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 274,120.0 | 168,060.0 | 1.63× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,200.0 | 5,027.3 | 1.63× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,200.0 | 5,027.3 | 1.63× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 112,283.8 | 68,826.2 | 1.63× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 280.7 | 172.0 | 1.63× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 195,480.0 | 119,720.0 | 1.63× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,480.5 | 1,517.2 | 1.63× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 287.7 | 176.0 | 1.63× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,966.4 | 1,202.3 | 1.64× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 259,200.0 | 158,460.0 | 1.64× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,958.6 | 1,196.9 | 1.64× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,971.1 | 1,202.7 | 1.64× faster |
| integer operator.add | 1,024 elements, int64 | 498.4 | 303.9 | 1.64× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,259.2 | 1,377.3 | 1.64× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 97,233.3 | 59,266.7 | 1.64× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 259,960.0 | 158,440.0 | 1.64× faster |
| absolute | 1,024 elements | 436.3 | 265.9 | 1.64× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 24,337.5 | 14,825.0 | 1.64× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,107.7 | 1,283.5 | 1.64× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 24,350.0 | 14,825.0 | 1.64× faster |
| Arguments: empty dtype | 512 × 3, int64 | 230.0 | 140.0 | 1.64× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,622.7 | 1,596.3 | 1.64× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 8,354.5 | 5,081.8 | 1.64× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 7,139.0 | 4,342.0 | 1.64× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,363.6 | 5,081.8 | 1.65× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,599.7 | 5,224.4 | 1.65× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 7,133.5 | 4,332.0 | 1.65× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 4,639.0 | 2,815.0 | 1.65× faster |
| arange: bool | 1 elements | 217.3 | 131.7 | 1.65× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,500.0 | 4,545.5 | 1.65× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,975.0 | 1,196.1 | 1.65× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,875.8 | 2,952.7 | 1.65× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,045.5 | 7,900.0 | 1.65× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,218.3 | 1,342.0 | 1.65× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 13,045.4 | 7,890.9 | 1.65× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,983.6 | 1,199.2 | 1.65× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 13,272.7 | 8,009.1 | 1.66× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,554.6 | 4,554.5 | 1.66× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 307.3 | 185.0 | 1.66× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 13,281.8 | 7,981.8 | 1.66× faster |
| frombuffer.writable | 3 elements | 171.0 | 102.8 | 1.66× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 318,910.0 | 191,431.3 | 1.67× faster |
| Arguments: isclose atol | 512 × 3, float64 | 11,745.0 | 7,030.0 | 1.67× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 95,966.7 | 57,366.7 | 1.67× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,380.5 | 1,422.3 | 1.67× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,520.0 | 907.7 | 1.67× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,011.7 | 1,199.2 | 1.68× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 402.0 | 239.2 | 1.68× faster |
| frombuffer.writable | 1,024 elements | 172.5 | 102.5 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,596.9 | 947.7 | 1.69× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 17,576.5 | 10,412.0 | 1.69× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 285,649.7 | 169,110.8 | 1.69× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,794,540.0 | 1,058,760.0 | 1.69× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,014.2 | 1,187.0 | 1.70× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,370.7 | 1,396.1 | 1.70× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,379.7 | 1,400.8 | 1.70× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,370.7 | 1,394.9 | 1.70× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,663.6 | 4,509.1 | 1.70× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 7,550.0 | 4,437.5 | 1.70× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 350.8 | 206.0 | 1.70× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 324.0 | 190.2 | 1.70× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,369.5 | 1,389.5 | 1.71× faster |
| sin out **Below 2.0×** | 8 elements | 290.0 | 170.0 | 1.71× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 93,200.0 | 54,500.0 | 1.71× faster |
| frombuffer | 3 elements | 173.8 | 101.5 | 1.71× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,001.5 | 2,919.5 | 1.71× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,080.0 | 630.0 | 1.71× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 307.0 | 179.0 | 1.72× faster |
| arange: bool | 2 elements | 224.7 | 131.0 | 1.72× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 94,166.6 | 54,866.7 | 1.72× faster |
| Arguments: interp boundaries | 512 elements | 1,940.0 | 1,130.0 | 1.72× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 328,917.3 | 191,564.0 | 1.72× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 93,766.6 | 54,600.0 | 1.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 8,600.0 | 1.72× faster |
| Arguments: full dtype | 512 × 3, int64 | 930.0 | 540.0 | 1.72× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,289.5 | 4,232.0 | 1.72× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,729.8 | 1,584.2 | 1.72× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,398.8 | 1,391.4 | 1.72× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,289.5 | 4,227.0 | 1.72× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 576 elements | 1,129.7 | 654.8 | 1.73× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 4,584,233.3 | 2,656,200.0 | 1.73× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,619.0 | 1,515.5 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 8,100.1 | 1.73× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 7,262.5 | 4,200.0 | 1.73× faster |
| frombuffer | 1,024 elements | 172.5 | 99.7 | 1.73× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,958.7 | 2,866.7 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 8,199.9 | 1.73× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,578.1 | 1,486.3 | 1.73× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 293.0 | 168.5 | 1.74× faster |
| sqrt out **Below 2.0×** | 512 elements | 470.0 | 270.0 | 1.74× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 376.7 | 216.3 | 1.74× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 257,420.0 | 147,720.0 | 1.74× faster |
| Column-major output: add | 16 × 8, float64, transposed | 378.0 | 216.8 | 1.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 8,599.9 | 1.74× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 258.7 | 148.2 | 1.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,509.2 | 864.6 | 1.75× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,879.8 | 2,222.2 | 1.75× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,201.0 | 10,990.0 | 1.75× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 258,140.0 | 147,640.0 | 1.75× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 95,466.7 | 54,600.0 | 1.75× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 7,762.5 | 4,437.5 | 1.75× faster |
| Arguments: full array fill | 8 × 3, float64 | 497.8 | 284.5 | 1.75× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 576 elements | 1,138.2 | 650.5 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,735.1 | 1,561.4 | 1.75× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 3,171.4 | 1,809.5 | 1.75× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,593.5 | 13,451.5 | 1.75× faster |
| integer minimum | 1,024 elements, int64 | 525.2 | 299.0 | 1.76× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 278,680.0 | 158,540.0 | 1.76× faster |
| logical and: int64 / float scalar | 576 elements | 1,137.5 | 646.5 | 1.76× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,756.1 | 1,563.2 | 1.76× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 698.4 | 396.1 | 1.76× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,111.1 | 4,597.8 | 1.76× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 395,360.0 | 223,960.0 | 1.77× faster |
| logical and: int64 / float scalar first | 576 elements | 1,145.0 | 648.5 | 1.77× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 868.7 | 491.2 | 1.77× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,277.3 | 5,239.7 | 1.77× faster |
| Arguments: repeat counts | 8 × 3, float64 | 571.0 | 322.2 | 1.77× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,342.1 | 1,321.1 | 1.77× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 **Below 2.0×** | 576 × 3 | 4,677.2 | 2,636.8 | 1.77× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 301.2 | 169.7 | 1.77× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 19,807.0 | 11,159.0 | 1.77× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 **Below 2.0×** | 576 × 3 | 4,708.8 | 2,647.4 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 531.7 | 298.8 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 970.3 | 544.5 | 1.78× faster |
| arange: integer step | 576 elements | 464.0 | 260.2 | 1.78× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 42,100.0 | 23,600.0 | 1.78× faster |
| sinh | 3 elements | 291.0 | 163.0 | 1.79× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 530.3 | 297.0 | 1.79× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,400.0 | 1.79× faster |
| arcsinh | 3 elements | 294.7 | 165.0 | 1.79× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 11,720.0 | 6,560.0 | 1.79× faster |
| empty | 1,024 elements | 159.0 | 88.9 | 1.79× faster |
| integer floor divide | 3 elements, int64 | 274.2 | 153.3 | 1.79× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 **Below 2.0×** | 576 × 3 | 4,715.8 | 2,636.8 | 1.79× faster |
| arange: fractional step | 576 elements | 551.3 | 308.0 | 1.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 7,675.0 | 4,287.5 | 1.79× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,382.5 | 1,329.8 | 1.79× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 405.2 | 226.0 | 1.79× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 721.5 | 402.3 | 1.79× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,087.5 | 2,279.2 | 1.79× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,104.2 | 2,287.5 | 1.79× faster |
| arctan | 3 elements | 285.5 | 159.0 | 1.80× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,209.1 | 7,909.1 | 1.80× faster |
| arcsin | 3 elements | 288.0 | 160.3 | 1.80× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,681.3 | 2,046.2 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,627.7 | 904.6 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 499.9 | 1.80× faster |
| in-place multiply | 1,024 elements | 900.0 | 499.9 | 1.80× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,585.0 | 880.0 | 1.80× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,245.5 | 7,909.1 | 1.80× faster |
| ones | 1,024 elements | 773.5 | 429.1 | 1.80× faster |
| Arguments: searchsorted right | 512 elements | 685.0 | 380.0 | 1.80× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,089.0 | 1,158.8 | 1.80× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,272.7 | 7,909.1 | 1.80× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 321.0 | 177.7 | 1.81× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,159,000.0 | 641,480.0 | 1.81× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,300.0 | 7,909.1 | 1.81× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 75,466.7 | 41,733.3 | 1.81× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 404.0 | 223.2 | 1.81× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,281.8 | 7,890.9 | 1.81× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 75,033.3 | 41,433.3 | 1.81× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 576 × 3 × 5 | 14,290.9 | 7,890.9 | 1.81× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,950.0 | 7,699.9 | 1.81× faster |
| expm1 | 3 elements | 289.2 | 159.5 | 1.81× faster |
| arange: descending float | 576 elements | 547.3 | 301.7 | 1.81× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 7,625.0 | 4,200.0 | 1.82× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 2,740.4 | 1,508.8 | 1.82× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,900.0 | 7,650.0 | 1.82× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,478.0 | 9,061.0 | 1.82× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 507.5 | 279.0 | 1.82× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 20,304.5 | 11,161.5 | 1.82× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 1,400.0 | 1.82× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,924.6 | 1,605.3 | 1.82× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,762.0 | 6,997.0 | 1.82× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,158.3 | 2,279.2 | 1.82× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,938.6 | 1,610.5 | 1.82× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,095.8 | 2,241.7 | 1.83× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 530.0 | 290.0 | 1.83× faster |
| arctan2 | 3 elements | 286.2 | 156.5 | 1.83× faster |
| subtract | 1,024 elements | 507.1 | 277.3 | 1.83× faster |
| add | 1,024 elements | 509.0 | 278.0 | 1.83× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,291.8 | 1,251.2 | 1.83× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 3,166.7 | 1,728.6 | 1.83× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,091.7 | 2,233.3 | 1.83× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,229.5 | 3,400.0 | 1.83× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 549.9 | 300.0 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,170.8 | 2,275.0 | 1.83× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,535.5 | 3,019.0 | 1.83× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,940.5 | 1,058.3 | 1.83× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,761.4 | 1,503.5 | 1.84× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,824.5 | 5,340.5 | 1.84× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 729.3 | 396.1 | 1.84× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 272,280.0 | 147,880.0 | 1.84× faster |
| multiply | 1,024 elements | 510.6 | 277.2 | 1.84× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 128,214.2 | 69,581.0 | 1.84× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,593.8 | 864.6 | 1.84× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 374.3 | 203.0 | 1.84× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 272,820.0 | 147,860.0 | 1.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 707.8 | 383.6 | 1.85× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,960.0 | 2,686.5 | 1.85× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,966.0 | 2,687.0 | 1.85× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 229,900.0 | 124,320.0 | 1.85× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,398.5 | 755.8 | 1.85× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,171.2 | 1,712.0 | 1.85× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,071.9 | 1,657.9 | 1.85× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.3 | 734.0 | 1.85× faster |
| log1p | 3 elements | 294.2 | 158.7 | 1.85× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,733.8 | 935.4 | 1.85× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,091.2 | 1,666.7 | 1.85× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,150.0 | 2,237.5 | 1.85× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 23,512.5 | 12,675.0 | 1.86× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 303,454.8 | 163,581.7 | 1.86× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,521.5 | 820.0 | 1.86× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,816.7 | 2,595.8 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 23,650.0 | 12,725.0 | 1.86× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 398.3 | 214.2 | 1.86× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,511.0 | 2,964.5 | 1.86× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,162.5 | 2,237.5 | 1.86× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,829.2 | 2,595.8 | 1.86× faster |
| Array method: prod | 1,024 elements | 1,728.5 | 928.8 | 1.86× faster |
| integer mod | 3 elements, int64 | 273.7 | 147.0 | 1.86× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,761.4 | 1,482.5 | 1.86× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,495.5 | 2,950.0 | 1.86× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,396.2 | 749.5 | 1.86× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 23,762.5 | 12,750.0 | 1.86× faster |
| size | 1,024 elements | 188.3 | 101.0 | 1.86× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 23,650.0 | 12,687.5 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,827.2 | 2,052.2 | 1.86× faster |
| integer remainder | 3 elements, int64 | 274.4 | 147.0 | 1.87× faster |
| exp | 3 elements | 282.5 | 151.2 | 1.87× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 43,400.0 | 23,233.3 | 1.87× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 306.5 | 164.0 | 1.87× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,383.3 | 1,808.3 | 1.87× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 1,990.9 | 1,063.6 | 1.87× faster |
| size | 3 elements | 188.7 | 100.7 | 1.87× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,300.5 | 4,958.5 | 1.88× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 20,266.7 | 10,800.0 | 1.88× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 319.5 | 170.3 | 1.88× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 213.7 | 113.7 | 1.88× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,324.9 | 4,429.7 | 1.88× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 657.5 | 349.8 | 1.88× faster |
| 2D vector component-wise division | pre-existing rows | 278.9 | 148.3 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 689.5 | 366.4 | 1.88× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,192.6 | 1,165.2 | 1.88× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,190.6 | 1,164.1 | 1.88× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,445.8 | 2,358.3 | 1.89× faster |
| square | 3 elements | 282.0 | 149.5 | 1.89× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 854.5 | 452.7 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| log10 | 3 elements | 288.5 | 152.5 | 1.89× faster |
| Column-major output: square | 16 × 8, float64, transposed | 352.5 | 186.3 | 1.89× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,432.0 | 1,284.7 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 743.0 | 392.2 | 1.89× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,287.5 | 4,900.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 964.1 | 508.6 | 1.90× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 2,275.0 | 1,200.0 | 1.90× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,147.3 | 1,132.5 | 1.90× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,462.7 | 4,455.3 | 1.90× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,425.0 | 1,800.0 | 1.90× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,325.0 | 4,900.0 | 1.90× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 767.2 | 403.1 | 1.90× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,397.2 | 7,565.0 | 1.90× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 301,060.0 | 158,160.0 | 1.90× faster |
| log2 | 3 elements | 281.8 | 148.0 | 1.90× faster |
| copysign | 1,024 elements | 748.2 | 392.8 | 1.91× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 28,117,683.3 | 14,757,200.0 | 1.91× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,304.2 | 1,733.3 | 1.91× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,408.3 | 1,787.5 | 1.91× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,021.5 | 1,058.7 | 1.91× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,387.5 | 1,250.0 | 1.91× faster |
| isnan | 1,024 elements | 452.2 | 236.7 | 1.91× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 2,223.2 | 1,163.0 | 1.91× faster |
| isinf | 1,024 elements | 450.7 | 235.8 | 1.91× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,207.8 | 1,154.7 | 1.91× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,090.0 | 570.0 | 1.91× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,300.0 | 1,725.0 | 1.91× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 402.3 | 210.3 | 1.91× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,320.8 | 1,733.3 | 1.92× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,433.3 | 1,791.7 | 1.92× faster |
| integer operator.power | 3 elements, int64 | 288.2 | 150.4 | 1.92× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,520.8 | 2,358.3 | 1.92× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 325.2 | 169.5 | 1.92× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 7,512.5 | 3,912.5 | 1.92× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 121,459.0 | 63,190.3 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 689.5 | 358.6 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,198.4 | 1,143.0 | 1.92× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,550.0 | 4,962.5 | 1.92× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 121,611.5 | 63,191.7 | 1.92× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,180.9 | 1,133.2 | 1.92× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,196.9 | 1,141.4 | 1.92× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 546.8 | 284.0 | 1.93× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 735.0 | 381.5 | 1.93× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,476.9 | 4,399.3 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 765.6 | 396.9 | 1.93× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,575.0 | 4,962.5 | 1.93× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 96,300.0 | 49,866.7 | 1.93× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 377.0 | 195.0 | 1.93× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 328.3 | 169.7 | 1.93× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 900,360.0 | 465,400.0 | 1.93× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 402.3 | 207.7 | 1.94× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,333.3 | 1,720.8 | 1.94× faster |
| Array method: astype | 3 elements | 215.2 | 111.1 | 1.94× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 407.0 | 210.0 | 1.94× faster |
| Array method: flatten | 3 elements | 175.2 | 90.4 | 1.94× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 737.0 | 379.7 | 1.94× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 736.5 | 379.2 | 1.94× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 737.8 | 379.5 | 1.94× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,191,280.0 | 612,160.0 | 1.95× faster |
| divmod | 1,024 elements | 7,906.7 | 4,062.0 | 1.95× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 12,400.0 | 6,363.6 | 1.95× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 12,400.0 | 6,363.6 | 1.95× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,209.1 | 6,263.6 | 1.95× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 3,547.6 | 1,819.1 | 1.95× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,196,040.0 | 613,020.0 | 1.95× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 12,227.3 | 6,263.6 | 1.95× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 741.8 | 379.7 | 1.95× faster |
| log | 3 elements | 293.0 | 150.0 | 1.95× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 745.7 | 381.7 | 1.95× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 337.8 | 172.8 | 1.96× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 4,654.0 | 2,376.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,990.2 | 1,015.6 | 1.96× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 4,679.0 | 2,376.5 | 1.97× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,015.7 | 1,023.5 | 1.97× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 371.2 | 188.5 | 1.97× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 3,423.8 | 1,738.1 | 1.97× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,698.2 | 2,382.5 | 1.97× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,700.0 | 2,382.5 | 1.97× faster |
| full | 1,024 elements | 717.8 | 363.3 | 1.98× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 271,520.0 | 137,360.0 | 1.98× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,572.5 | 795.5 | 1.98× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,260.9 | 1,143.7 | 1.98× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 958.0 | 484.0 | 1.98× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 48,366.7 | 24,433.3 | 1.98× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,999.9 | 10,100.1 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.1 | 5,199.9 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 732.0 | 369.5 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 378.5 | 1.98× faster |
| Array method: copy | 3 elements | 172.7 | 87.1 | 1.98× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,542.7 | 4,309.1 | 1.98× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,271.8 | 4,172.3 | 1.98× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,262.9 | 1,141.4 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 717.2 | 361.7 | 1.98× faster |
| Array method: flatten | 1,024 elements | 357.0 | 180.0 | 1.98× faster |
| square | 1,024 elements | 461.5 | 232.5 | 1.98× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,267.2 | 1,142.2 | 1.98× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,535.0 | 1,780.5 | 1.99× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 732.8 | 368.8 | 1.99× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,311.8 | 660.0 | 1.99× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,271.9 | 1,142.2 | 1.99× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 388.0 | 195.0 | 1.99× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 4,891.7 | 2,458.3 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 10,200.0 | 1.99× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 272,980.0 | 137,060.0 | 1.99× faster |
| Array method: copy | 1,024 elements | 354.9 | 178.1 | 1.99× faster |
| isscalar | 1,024 elements | 444.5 | 223.0 | 1.99× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 7,450.0 | 3,737.5 | 1.99× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 7,700.0 | 3,862.5 | 1.99× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 20,233.3 | 10,133.3 | 2.00× faster |
| isscalar | 3 elements | 446.0 | 223.2 | 2.00× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,282.4 | 1,141.4 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.1 | 5,400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,250.0 | 2.00× faster |
| squared length | 128 values, packed bool | 209.5 | 104.5 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,407.4 | 1,200.8 | 2.00× faster |
| divide | 1,024 elements | 509.9 | 254.0 | 2.01× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,413.3 | 1,201.6 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 732.8 | 364.8 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,415.2 | 1,202.3 | 2.01× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 733.6 | 364.8 | 2.01× faster |
| arange: float stop | 10,000 elements | 3,448.8 | 1,712.7 | 2.01× faster |
| arccos | 3 elements | 251.8 | 124.9 | 2.02× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 4,707.0 | 2,335.1 | 2.02× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,236.4 | 1,109.1 | 2.02× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 7,562.5 | 3,750.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 5,400.0 | 2.02× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,533.3 | 2,245.8 | 2.02× faster |
| ndim | 3 elements | 157.5 | 78.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,199.9 | 2.02× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 4,705.3 | 2,329.8 | 2.02× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,263.0 | 4,087.8 | 2.02× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,962.5 | 2,454.2 | 2.02× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,420.0 | 2,680.0 | 2.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,428.1 | 1,200.4 | 2.02× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,044.9 | 1,010.9 | 2.02× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,416.0 | 1,193.7 | 2.02× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,778,860.0 | 878,640.0 | 2.02× faster |
| Arguments: empty like shape | 8 × 3, float64 | 284.5 | 140.5 | 2.02× faster |
| sin | 3 elements | 251.5 | 124.2 | 2.03× faster |
| Column-major output: add | 16 × 8, int64, transposed | 371.2 | 183.3 | 2.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 740.2 | 365.2 | 2.03× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 353.2 | 174.3 | 2.03× faster |
| Output reuse: isnan | 512 × 3, float64 | 386.8 | 190.8 | 2.03× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,558.3 | 2,245.8 | 2.03× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,194.0 | 4,528.5 | 2.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,423.8 | 1,193.7 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,776.6 | 1,367.2 | 2.03× faster |
| Arguments: empty like shape | 512 × 3, float64 | 325.0 | 160.0 | 2.03× faster |
| ndim | 1,024 elements | 158.5 | 78.0 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,777.7 | 1,365.6 | 2.03× faster |
| tan | 3 elements | 251.7 | 123.7 | 2.03× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,180.5 | 4,508.0 | 2.04× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,721.5 | 844.6 | 2.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 702.3 | 344.5 | 2.04× faster |
| right shift | 1,024 elements | 535.6 | 262.6 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 718.8 | 352.3 | 2.04× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,629.2 | 798.5 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,302.3 | 1,128.1 | 2.04× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,100.0 | 2.05× faster |
| true divide | 1,024 elements | 519.8 | 253.6 | 2.05× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 142,965.7 | 69,743.3 | 2.05× faster |
| logical and | 3 elements | 270.9 | 132.0 | 2.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,714.3 | 1,809.5 | 2.05× faster |
| maximum | 1,024 elements | 510.6 | 248.6 | 2.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 46,633.3 | 22,700.0 | 2.05× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,062.1 | 1,002.3 | 2.06× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 371.0 | 180.3 | 2.06× faster |
| empty like | 3 elements | 229.8 | 111.5 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 711.7 | 345.3 | 2.06× faster |
| minimum | 1,024 elements | 512.4 | 248.6 | 2.06× faster |
| isinf | 3 elements | 285.5 | 138.5 | 2.06× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 91,133.3 | 44,166.7 | 2.06× faster |
| signbit | 3 elements | 279.3 | 135.2 | 2.06× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,561.9 | 1,723.8 | 2.07× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,152.3 | 3,945.0 | 2.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 3,485.7 | 1,685.7 | 2.07× faster |
| Output reuse: signbit | 512 × 3, float64 | 351.8 | 170.0 | 2.07× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 564.0 | 272.5 | 2.07× faster |
| Column-major output: less | 16 × 8, float64, transposed | 364.0 | 175.8 | 2.07× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 7,225.0 | 3,487.5 | 2.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 41,103.5 | 19,826.5 | 2.07× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 345.8 | 166.8 | 2.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 41,176.5 | 19,846.0 | 2.07× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,071.7 | 998.3 | 2.08× faster |
| Arguments: unravel index order | 8 coordinates, F order | 678.0 | 326.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| nanmin | 1,024 elements, finite/NaN | 1,885.7 | 907.5 | 2.08× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 739.8 | 355.9 | 2.08× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,919.3 | 2,363.2 | 2.08× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| isfinite | 3 elements | 287.5 | 138.0 | 2.08× faster |
| Output reuse: invert | 512 × 3, int64 | 416.0 | 199.5 | 2.09× faster |
| cos | 3 elements | 247.9 | 118.8 | 2.09× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,940.3 | 2,368.4 | 2.09× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 733.6 | 351.6 | 2.09× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 560.9 | 268.8 | 2.09× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,747.8 | 1,795.4 | 2.09× faster |
| isnan | 3 elements | 287.8 | 137.8 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| nanmax | 1,024 elements, finite/NaN | 1,903.0 | 910.0 | 2.09× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,593.8 | 762.0 | 2.09× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 341.5 | 163.3 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,693.4 | 1,286.7 | 2.09× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 415,500.0 | 198,360.0 | 2.09× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 3,361.9 | 1,604.8 | 2.09× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 566.4 | 270.3 | 2.10× faster |
| Output reuse: copysign | 512 × 3, float64 | 942.2 | 449.5 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,937.5 | 924.2 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 266.8 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 400.0 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 554.7 | 264.1 | 2.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 692.6 | 329.7 | 2.10× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 344.0 | 163.8 | 2.10× faster |
| squeeze | 1 × 16 × 64 | 259.3 | 123.3 | 2.10× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 348.3 | 165.5 | 2.10× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,210.0 | 1,050.0 | 2.10× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 365,903.3 | 173,729.7 | 2.11× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,566.0 | 743.0 | 2.11× faster |
| rad2deg | 3 elements | 241.8 | 114.6 | 2.11× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 361.3 | 171.2 | 2.11× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,559.0 | 738.0 | 2.11× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,913.0 | 7,058.2 | 2.11× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 201,297.5 | 95,272.7 | 2.11× faster |
| degrees | 3 elements | 241.9 | 114.5 | 2.11× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 364.0 | 172.2 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,307.4 | 1,091.8 | 2.11× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 440.0 | 2.11× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 372.0 | 176.0 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 361.7 | 171.1 | 2.11× faster |
| fromiter | 3 elements | 402.8 | 190.5 | 2.11× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,050.0 | 2.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 739.1 | 349.2 | 2.12× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 345.8 | 162.8 | 2.12× faster |
| operator.divmod | 3 elements | 598.3 | 281.4 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,013.3 | 946.5 | 2.13× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 321.8 | 151.2 | 2.13× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 363.2 | 170.8 | 2.13× faster |
| fmin | 1,024 elements | 554.8 | 260.7 | 2.13× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,813.2 | 7,428.8 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 745.3 | 350.0 | 2.13× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 364.8 | 171.2 | 2.13× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,820.7 | 7,426.3 | 2.13× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 337,640.0 | 158,440.0 | 2.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 754.7 | 353.9 | 2.13× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,792.0 | 7,404.7 | 2.13× faster |
| hypot | 3 elements | 270.6 | 126.8 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,779.3 | 5,989.3 | 2.13× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 350.0 | 164.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 739.5 | 346.1 | 2.14× faster |
| left shift | 1,024 elements | 520.8 | 243.7 | 2.14× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,822.0 | 7,401.5 | 2.14× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,763.6 | 7,838.2 | 2.14× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 345.5 | 161.5 | 2.14× faster |
| radians | 3 elements | 241.9 | 113.0 | 2.14× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,611.7 | 3,088.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 276.5 | 129.0 | 2.14× faster |
| deg2rad | 3 elements | 242.2 | 113.0 | 2.14× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 245.5 | 114.5 | 2.14× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,613.5 | 3,083.0 | 2.15× faster |
| array | 3 elements | 233.8 | 109.0 | 2.15× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 605.2 | 281.8 | 2.15× faster |
| where(condition): 1d | 8 elements | 290.0 | 135.0 | 2.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 226.7 | 105.5 | 2.15× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 352.5 | 164.0 | 2.15× faster |
| mean: empty rows | 10,000 elements | 7,145.7 | 3,322.7 | 2.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,595.2 | 1,671.4 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 280.0 | 130.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,299.9 | 2.15× faster |
| fmax | 1,024 elements | 562.2 | 261.0 | 2.15× faster |
| arange: float dtype | 10,000 elements | 3,440.0 | 1,595.5 | 2.16× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,956.5 | 906.7 | 2.16× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,606.7 | 5,842.0 | 2.16× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,660.5 | 3,086.2 | 2.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 750.8 | 347.7 | 2.16× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 810.8 | 375.2 | 2.16× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 368.5 | 170.3 | 2.16× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 391.3 | 180.7 | 2.16× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,672.0 | 3,081.7 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 712.9 | 328.9 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 707.0 | 325.8 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,465.6 | 1,135.9 | 2.17× faster |
| concatenate | 3 elements | 445.0 | 204.7 | 2.17× faster |
| Output reuse: sign | 512 × 3, float64 | 952.8 | 438.2 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 744.1 | 342.2 | 2.17× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 397.5 | 182.7 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 707.0 | 325.0 | 2.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 257.4 | 2.18× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 585.5 | 269.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,400.0 | 2.18× faster |
| rint | 3 elements | 278.5 | 127.8 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,411.3 | 1,105.5 | 2.18× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,164.2 | 3,735.4 | 2.19× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 590.0 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 710.9 | 325.0 | 2.19× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 360.3 | 164.5 | 2.19× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,452.4 | 1,576.2 | 2.19× faster |
| full like | 1,024 elements | 883.0 | 403.0 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 698.4 | 318.8 | 2.19× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 21,866.5 | 9,979.0 | 2.19× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 341.7 | 155.8 | 2.19× faster |
| Output reuse: floor divide | 8 × 3, float64 | 594.5 | 270.8 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 367.2 | 167.2 | 2.20× faster |
| fmin.different | 1,024 elements | 524.2 | 238.5 | 2.20× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 380.5 | 173.0 | 2.20× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| Output reuse: fmin | 512 × 3, float64 | 781.0 | 355.0 | 2.20× faster |
| unravel index | 3 elements | 531.0 | 241.3 | 2.20× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 377.5 | 171.5 | 2.20× faster |
| integer divmod | 3 elements, int64 | 589.4 | 267.6 | 2.20× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 56,746.0 | 25,762.8 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 750.8 | 340.6 | 2.20× faster |
| Arguments: interp period | 512 elements | 11,200.0 | 5,080.0 | 2.20× faster |
| operator.floordiv | 3 elements | 291.5 | 132.2 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 368.8 | 167.2 | 2.21× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 376.7 | 170.8 | 2.21× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 187,120.0 | 84,800.0 | 2.21× faster |
| rint | 1,024 elements | 467.0 | 211.5 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 703.9 | 318.8 | 2.21× faster |
| Output reuse: fmax | 512 × 3, float64 | 789.3 | 357.3 | 2.21× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 188,380.0 | 85,220.0 | 2.21× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 280.7 | 127.0 | 2.21× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 4,523.0 | 2,046.0 | 2.21× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,078.8 | 940.2 | 2.21× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 269.8 | 122.0 | 2.21× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 277.5 | 125.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,399.9 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 551.5 | 249.0 | 2.21× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 187,980.0 | 84,820.0 | 2.22× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,945.5 | 877.7 | 2.22× faster |
| shape | 1,024 elements | 174.0 | 78.5 | 2.22× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,508.1 | 3,837.5 | 2.22× faster |
| operator.right shift | 1,024 elements | 560.8 | 252.9 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,600.0 | 2.22× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,002.0 | 3,607.5 | 2.22× faster |
| invert | 3 elements | 244.4 | 110.2 | 2.22× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,059.5 | 477.5 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 753.1 | 339.1 | 2.22× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 392.8 | 176.8 | 2.22× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,580.5 | 6,110.0 | 2.22× faster |
| bitwise invert | 3 elements | 245.0 | 110.2 | 2.22× faster |
| shape | 3 elements | 174.0 | 78.3 | 2.22× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,564.5 | 2,502.4 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,172.3 | 976.6 | 2.22× faster |
| copysign | 3 elements | 299.7 | 134.8 | 2.22× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,237.5 | 12,687.5 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,963.3 | 882.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 777.3 | 349.2 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 725.4 | 325.8 | 2.23× faster |
| bitwise not | 3 elements | 245.7 | 110.4 | 2.23× faster |
| trunc | 1,024 elements | 468.7 | 210.5 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,399.9 | 2.23× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,181.8 | 3,672.7 | 2.23× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 121,060,000.0 | 54,337,416.7 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 604.3 | 271.1 | 2.23× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 339.5 | 152.2 | 2.23× faster |
| Array method: max | 1,024 elements | 515.9 | 231.3 | 2.23× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 28,387.5 | 12,725.0 | 2.23× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 555.5 | 248.4 | 2.24× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,768,940.0 | 1,237,440.0 | 2.24× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,237.5 | 46,114.2 | 2.24× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 556.3 | 248.4 | 2.24× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,027.3 | 3,581.8 | 2.24× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 22,383.0 | 9,978.0 | 2.24× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,954.8 | 871.3 | 2.24× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,200.0 | 3,654.5 | 2.24× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,271.5 | 3,686.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,500.0 | 2.24× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,484.3 | 46,105.5 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 537.8 | 239.5 | 2.25× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,396.5 | 6,852.8 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,569.5 | 1,143.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,567.2 | 1,141.4 | 2.25× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,036.4 | 3,572.7 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,400.0 | 2.25× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 562.5 | 250.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,940.7 | 862.5 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,573.8 | 1,143.0 | 2.25× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,505.1 | 3,776.8 | 2.25× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,371.9 | 2,384.2 | 2.25× faster |
| power | 3 elements | 291.2 | 129.1 | 2.25× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 191,580.0 | 84,960.0 | 2.25× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 554.3 | 245.7 | 2.26× faster |
| Arguments: astype dtype | 8 × 3, float64 | 237.0 | 105.0 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,579.7 | 1,142.2 | 2.26× faster |
| Output reuse: radians | 8 × 3, float64 | 228.2 | 101.0 | 2.26× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 891.0 | 394.3 | 2.26× faster |
| pow | 3 elements | 291.8 | 129.1 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,580.1 | 1,141.4 | 2.26× faster |
| Array method: min | 1,024 elements | 521.9 | 230.8 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 715.6 | 316.4 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 247.7 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 735.2 | 325.0 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 793.8 | 350.8 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,990.6 | 879.7 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 718.0 | 317.2 | 2.26× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 192,260.0 | 84,860.0 | 2.27× faster |
| integer negative | 1,024 elements, int64 | 435.2 | 192.1 | 2.27× faster |
| ones like | 1,024 elements | 1,037.5 | 457.7 | 2.27× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 384,940.0 | 169,820.0 | 2.27× faster |
| result type | 1,024 elements | 152.0 | 67.0 | 2.27× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,866.7 | 21,100.0 | 2.27× faster |
| integer negative | 3 elements, int64 | 247.6 | 109.1 | 2.27× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,593.0 | 702.0 | 2.27× faster |
| result type | 3 elements | 152.1 | 67.0 | 2.27× faster |
| bitwise and | 1,024 elements | 487.1 | 214.5 | 2.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| bitwise or | 1,024 elements | 487.6 | 214.4 | 2.27× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 558.2 | 245.3 | 2.28× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,602.0 | 704.0 | 2.28× faster |
| trunc | 3 elements | 282.8 | 124.2 | 2.28× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,313.0 | 15,515.0 | 2.28× faster |
| Arguments: transpose axes | 8 × 3, float64 | 348.2 | 153.0 | 2.28× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,554.2 | 2,439.3 | 2.28× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,654.5 | 726.3 | 2.28× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,543.3 | 1,116.3 | 2.28× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 272,500.0 | 119,300.0 | 2.28× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 210.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 559.8 | 244.5 | 2.29× faster |
| around.decimals | 3 elements | 1,563.5 | 683.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 721.9 | 315.2 | 2.29× faster |
| isfinite | 1,024 elements | 439.7 | 192.0 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.8 | 349.2 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,268.4 | 989.1 | 2.29× faster |
| maximum | 3 elements | 274.5 | 119.7 | 2.29× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 415,100.0 | 180,900.0 | 2.29× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 5,378.9 | 2,343.9 | 2.29× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,576.7 | 45,127.8 | 2.30× faster |
| floor | 1,024 elements | 430.7 | 187.6 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,350.0 | 2.30× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,792.0 | 6,004.5 | 2.30× faster |
| minimum | 3 elements | 275.2 | 119.7 | 2.30× faster |
| bitwise xor | 1,024 elements | 492.0 | 214.0 | 2.30× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 609.8 | 265.2 | 2.30× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 239.8 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,041.3 | 44,790.2 | 2.30× faster |
| signbit | 1,024 elements | 418.8 | 182.0 | 2.30× faster |
| integer operator.remainder | 3 elements, int64 | 287.2 | 124.8 | 2.30× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 6,810.0 | 2,955.0 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 711.7 | 308.6 | 2.31× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 409.5 | 177.5 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 839.1 | 363.7 | 2.31× faster |
| round.decimals | 3 elements | 1,574.0 | 682.0 | 2.31× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 35,821.0 | 15,512.5 | 2.31× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,039.2 | 1,315.0 | 2.31× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,700.0 | 20,633.3 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,182.4 | 1,376.6 | 2.31× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,023.5 | 3,470.5 | 2.31× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,622.8 | 2,430.8 | 2.31× faster |
| integer absolute | 1,024 elements, int64 | 444.7 | 192.2 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 719.9 | 310.9 | 2.32× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,136.4 | 3,081.8 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 809.8 | 349.6 | 2.32× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,603.5 | 1,555.7 | 2.32× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 111,167.0 | 47,992.7 | 2.32× faster |
| integer subtract | 1,024 elements, int64 | 499.9 | 215.8 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 846.5 | 365.2 | 2.32× faster |
| reshape | 1,024 elements | 468.8 | 202.3 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 728.1 | 314.1 | 2.32× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 589.5 | 254.3 | 2.32× faster |
| integer minimum | 3 elements, int64 | 265.1 | 114.3 | 2.32× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,030.0 | 444.0 | 2.32× faster |
| ceil | 1,024 elements | 423.5 | 182.6 | 2.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 710.5 | 306.3 | 2.32× faster |
| integer maximum | 3 elements, int64 | 268.7 | 115.7 | 2.32× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,404.0 | 4,045.0 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 447.1 | 192.2 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,670.3 | 718.0 | 2.33× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,300.0 | 3,136.4 | 2.33× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,933.0 | 830.0 | 2.33× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,327.3 | 3,145.5 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.3 | 241.8 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 844.5 | 362.5 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.0 | 239.1 | 2.33× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 301.7 | 129.5 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,184.4 | 1,366.4 | 2.33× faster |
| operator.left shift | 1,024 elements | 545.5 | 234.0 | 2.33× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 4,762.0 | 2,042.5 | 2.33× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 342.7 | 147.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 849.6 | 364.1 | 2.33× faster |
| Arguments: sort axis | 8 × 3, float64 | 796.0 | 340.7 | 2.34× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,801.4 | 2,481.3 | 2.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,550.0 | 2,800.0 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.8 | 238.3 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 844.5 | 360.5 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,743.7 | 1,170.3 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 778.5 | 332.0 | 2.34× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 680.0 | 290.0 | 2.34× faster |
| Array protocol: unpickle | 3 int64 elements | 1,993.9 | 850.3 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,752.0 | 1,173.4 | 2.35× faster |
| Arguments: full like array fill | 8 × 3, float64 | 620.5 | 264.5 | 2.35× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 112,111.0 | 47,785.2 | 2.35× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 533.3 | 227.2 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 262.5 | 2.35× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,794.2 | 2,466.1 | 2.35× faster |
| invert | 1,024 elements | 439.8 | 187.0 | 2.35× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 8,711.5 | 3,703.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,755.5 | 1,171.1 | 2.35× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 551.6 | 234.4 | 2.35× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,695.5 | 1,570.0 | 2.35× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,748.4 | 1,166.8 | 2.36× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 880,225.3 | 373,674.0 | 2.36× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,437.5 | 1,883.3 | 2.36× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 795.3 | 337.5 | 2.36× faster |
| empty like | 1,024 elements | 252.7 | 107.2 | 2.36× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,391.7 | 1,862.5 | 2.36× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,706.5 | 1,570.5 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,761.7 | 1,169.5 | 2.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.4 | 239.8 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 609.4 | 257.8 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 851.6 | 360.2 | 2.36× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,340.0 | 6,906.2 | 2.37× faster |
| bitwise not | 1,024 elements | 442.3 | 186.9 | 2.37× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,487.8 | 47,531.2 | 2.37× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 372,449.5 | 157,323.0 | 2.37× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,318.2 | 3,090.9 | 2.37× faster |
| Arguments: fromiter count | 8 Python integers | 521.0 | 220.0 | 2.37× faster |
| integer positive | 1,024 elements, int64 | 442.2 | 186.7 | 2.37× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 460.0 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.8 | 238.3 | 2.37× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,339.5 | 1,408.3 | 2.37× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,020.0 | 430.0 | 2.37× faster |
| arange: float stop | 576 elements | 518.5 | 218.5 | 2.37× faster |
| bitwise invert | 1,024 elements | 443.7 | 187.0 | 2.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 219.8 | 92.5 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 505.0 | 212.5 | 2.38× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,918.8 | 807.3 | 2.38× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 586.0 | 246.5 | 2.38× faster |
| transpose | 16 × 64 | 294.5 | 123.8 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 556.2 | 233.6 | 2.38× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 113,892.0 | 47,824.8 | 2.38× faster |
| integer abs | 3 elements, int64 | 247.6 | 104.0 | 2.38× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 333.5 | 140.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 805.9 | 338.3 | 2.38× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,265.0 | 3,469.1 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 558.6 | 234.4 | 2.38× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,608.0 | 2,771.5 | 2.38× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,355.0 | 1,407.0 | 2.38× faster |
| transpose | 1 × 3 | 295.2 | 123.8 | 2.39× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,706.0 | 7,839.5 | 2.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 964.0 | 404.0 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 614.5 | 257.4 | 2.39× faster |
| Output reuse: sqrt | 8 × 3, float64 | 210.2 | 88.0 | 2.39× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 315.5 | 132.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 547.0 | 228.7 | 2.39× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,560.7 | 6,089.0 | 2.39× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,756.5 | 7,841.5 | 2.39× faster |
| sign | 3 elements | 249.8 | 104.3 | 2.39× faster |
| integer absolute | 3 elements, int64 | 248.8 | 103.9 | 2.40× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,492.2 | 5,212.3 | 2.40× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 99,523.5 | 41,518.5 | 2.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 679.0 | 283.3 | 2.40× faster |
| integer multiply | 1,024 elements, int64 | 796.3 | 332.1 | 2.40× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,337.5 | 1,808.3 | 2.40× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,487.5 | 1,870.8 | 2.40× faster |
| Arguments: eye dtype | 512 × 3, int64 | 960.0 | 400.0 | 2.40× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,708.5 | 6,958.3 | 2.40× faster |
| Arguments: bincount minlength | 8 elements | 342.2 | 142.5 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 809.0 | 336.7 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 559.4 | 232.8 | 2.40× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 413,388.2 | 171,980.7 | 2.40× faster |
| sqrt | 3 elements | 240.5 | 100.0 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 565.6 | 235.2 | 2.41× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,842.3 | 2,428.7 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 562.9 | 234.0 | 2.41× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 409,420.0 | 169,940.0 | 2.41× faster |
| logical xor | 3 elements | 271.5 | 112.7 | 2.41× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,085.0 | 450.0 | 2.41× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 5,015.5 | 2,078.5 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 552.0 | 228.5 | 2.42× faster |
| Output reuse: vecdot | 8 × 3, float64 | 541.8 | 224.2 | 2.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,785.0 | 6,530.0 | 2.42× faster |
| Array protocol: pickle | 3 int64 elements | 3,095.1 | 1,279.4 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,419.5 | 999.6 | 2.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,830.0 | 6,540.0 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.2 | 226.6 | 2.42× faster |
| fabs | 3 elements | 277.8 | 114.5 | 2.43× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 5,054.5 | 2,081.0 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,416.4 | 994.5 | 2.43× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 960.0 | 395.0 | 2.43× faster |
| Output reuse: floor | 8 × 3, float64 | 215.2 | 88.5 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 566.4 | 232.8 | 2.43× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,502.0 | 1,439.0 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 918.8 | 377.3 | 2.43× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,976.0 | 10,665.8 | 2.44× faster |
| prod | 1,024 elements | 2,177.5 | 893.2 | 2.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,070.0 | 6,590.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 524.5 | 215.0 | 2.44× faster |
| bincount | 3 elements | 289.8 | 118.8 | 2.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 757.4 | 310.2 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 516.7 | 211.5 | 2.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| around.decimals | 1,024 elements | 2,190.5 | 895.7 | 2.45× faster |
| fmin | 3 elements | 315.5 | 129.0 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 525.3 | 214.8 | 2.45× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,144.0 | 2,511.2 | 2.45× faster |
| Output reuse: sign | 8 × 3, float64 | 225.2 | 92.0 | 2.45× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,820.0 | 2,783.5 | 2.45× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,086.9 | 2,074.1 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 714.8 | 291.4 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,042.1 | 1,238.6 | 2.46× faster |
| operator.xor | 1,024 elements | 499.1 | 203.2 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.2 | 223.4 | 2.46× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,664.9 | 677.2 | 2.46× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,600.5 | 1,870.5 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 538.8 | 219.0 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 557.4 | 226.6 | 2.46× faster |
| round.decimals | 1,024 elements | 2,199.5 | 893.5 | 2.46× faster |
| arange | 1,024 elements | 492.3 | 200.0 | 2.46× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,991.0 | 2,431.2 | 2.46× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,787.5 | 1,535.3 | 2.47× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,118.5 | 3,290.5 | 2.47× faster |
| Output reuse: isfinite | 8 × 3, float64 | 219.7 | 89.0 | 2.47× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,257.4 | 3,343.3 | 2.47× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,620.2 | 1,870.5 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 750.8 | 303.9 | 2.47× faster |
| logical or | 3 elements | 271.8 | 109.9 | 2.47× faster |
| negative | 3 elements | 248.9 | 100.7 | 2.47× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,325.0 | 4,175.0 | 2.47× faster |
| fmax | 3 elements | 316.0 | 127.7 | 2.47× faster |
| operator.divmod | 1,024 elements | 1,951.7 | 788.3 | 2.48× faster |
| frombuffer.offset | 1,024 elements | 340.5 | 137.5 | 2.48× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,056.1 | 1,233.3 | 2.48× faster |
| Output reuse: add | 512 × 3, float64 | 596.7 | 240.8 | 2.48× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,457.2 | 1,394.5 | 2.48× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,325.0 | 4,162.5 | 2.48× faster |
| absolute | 3 elements | 248.7 | 100.3 | 2.48× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,519.8 | 1,418.0 | 2.48× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 562.5 | 226.5 | 2.48× faster |
| integer less | 1,024 elements, int64 | 458.4 | 184.5 | 2.48× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,956.0 | 786.8 | 2.49× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,674.0 | 673.0 | 2.49× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 555.9 | 223.4 | 2.49× faster |
| Output reuse: ceil | 8 × 3, float64 | 214.0 | 86.0 | 2.49× faster |
| concatenate | 1,024 elements | 950.0 | 381.7 | 2.49× faster |
| count nonzero | 3 elements | 231.5 | 93.0 | 2.49× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 509.2 | 204.2 | 2.49× faster |
| abs | 3 elements | 250.0 | 100.2 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 663.3 | 265.6 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.8 | 227.7 | 2.50× faster |
| 3D vector absolute value | pre-existing rows | 248.8 | 99.6 | 2.50× faster |
| Output reuse: sum | 512 × 3, float64 | 4,109.0 | 1,645.0 | 2.50× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 999.9 | 400.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,750.0 | 4,699.9 | 2.50× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 269,135.8 | 107,645.5 | 2.50× faster |
| Output reuse: isinf | 8 × 3, float64 | 219.5 | 87.8 | 2.50× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,685.0 | 673.5 | 2.50× faster |
| frombuffer.offset | 3 elements | 343.5 | 137.2 | 2.50× faster |
| Output reuse: rint | 8 × 3, float64 | 211.5 | 84.5 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 547.7 | 218.7 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 548.8 | 219.0 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,018.8 | 406.5 | 2.51× faster |
| positive | 3 elements | 248.7 | 99.2 | 2.51× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,475.0 | 11,746.5 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,868.8 | 1,141.8 | 2.51× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 547.7 | 218.0 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,871.5 | 1,142.2 | 2.51× faster |
| integer equal | 1,024 elements, int64 | 466.7 | 185.6 | 2.51× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 513.4 | 204.2 | 2.51× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,340.0 | 930.0 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,870.7 | 1,140.6 | 2.52× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,471.3 | 47,463.7 | 2.52× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,901.8 | 1,152.6 | 2.52× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,121.1 | 1,238.6 | 2.52× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 16,977.2 | 6,737.1 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,882.0 | 1,143.4 | 2.52× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 665.6 | 264.1 | 2.52× faster |
| integer positive | 3 elements, int64 | 247.1 | 98.0 | 2.52× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 385.8 | 153.0 | 2.52× faster |
| reshape | 3 elements | 472.7 | 187.5 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,882.0 | 1,143.0 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 719.1 | 285.2 | 2.52× faster |
| Arguments: tobytes order | 8 × 3, float64 | 249.8 | 99.0 | 2.52× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 553.9 | 219.5 | 2.52× faster |
| Output reuse: concatenate | 8 × 3, float64 | 529.2 | 209.8 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 550.0 | 218.0 | 2.52× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,710,260.0 | 1,073,820.0 | 2.52× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,415.3 | 4,126.2 | 2.52× faster |
| Output reuse: negative | 8 × 3, float64 | 220.2 | 87.3 | 2.52× faster |
| mod | 1,024 elements | 7,497.8 | 2,966.1 | 2.53× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 665.6 | 263.3 | 2.53× faster |
| Output reuse: multiply | 512 × 3, float64 | 596.3 | 235.8 | 2.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,726.2 | 682.4 | 2.53× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,711.0 | 11,742.5 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 551.6 | 218.0 | 2.53× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 7,061.5 | 2,790.0 | 2.53× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 650.8 | 257.0 | 2.53× faster |
| Output reuse: signbit | 8 × 3, float64 | 215.3 | 85.0 | 2.53× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,915.8 | 1,150.9 | 2.53× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 270,335.0 | 106,679.8 | 2.53× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 2,873,533.3 | 1,133,000.0 | 2.54× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,450.8 | 965.5 | 2.54× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,732.6 | 1,470.4 | 2.54× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,736.4 | 3,045.5 | 2.54× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 236.0 | 2.54× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,171.9 | 1,247.4 | 2.54× faster |
| integer operator.negative | 1,024 elements, int64 | 459.0 | 180.5 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 4,599.9 | 2.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 460.4 | 181.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,799.9 | 1,100.0 | 2.55× faster |
| integer operator.subtract | 1,024 elements, int64 | 515.7 | 202.6 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: isnan | 8 × 3, float64 | 220.2 | 86.5 | 2.55× faster |
| integer operator.positive | 1,024 elements, int64 | 456.6 | 179.3 | 2.55× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,963.6 | 3,127.3 | 2.55× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,117,820.0 | 1,223,900.0 | 2.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 420.0 | 2.55× faster |
| divide | 3 elements | 266.6 | 104.6 | 2.55× faster |
| 2D vector absolute value | pre-existing rows | 250.7 | 98.4 | 2.55× faster |
| logical not | 3 elements | 248.4 | 97.5 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 661.7 | 259.4 | 2.55× faster |
| remainder | 1,024 elements | 7,522.6 | 2,946.6 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.invert | 1,024 elements, int64 | 447.1 | 174.9 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 667.2 | 260.9 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 621.5 | 243.0 | 2.56× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 433,620.0 | 169,520.0 | 2.56× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,790.9 | 3,045.5 | 2.56× faster |
| true divide | 3 elements | 267.7 | 104.6 | 2.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.3 | 222.7 | 2.56× faster |
| Arguments: tile reps | 512 × 3, float64 | 8,530.0 | 3,330.0 | 2.56× faster |
| arange | 3 elements | 296.8 | 115.8 | 2.56× faster |
| Output reuse: abs | 8 × 3, float64 | 218.0 | 85.0 | 2.56× faster |
| integer operator.multiply | 1,024 elements, int64 | 817.4 | 318.6 | 2.57× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,679.7 | 46,640.0 | 2.57× faster |
| floor | 3 elements | 246.7 | 96.1 | 2.57× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,276.4 | 3,223.4 | 2.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 626.6 | 243.8 | 2.57× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,446.0 | 40,230.7 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,012.9 | 1,171.1 | 2.57× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 5,374.0 | 2,088.5 | 2.57× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 5,363.0 | 2,083.0 | 2.57× faster |
| floor divide | 3 elements | 295.9 | 114.8 | 2.58× faster |
| integer divmod | 1,024 elements, int64 | 1,952.9 | 757.6 | 2.58× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 555,020.0 | 215,200.0 | 2.58× faster |
| atleast 1d | 3 elements | 234.8 | 91.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 663.3 | 257.0 | 2.58× faster |
| integer less equal | 1,024 elements, int64 | 473.3 | 183.4 | 2.58× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 847.3 | 328.2 | 2.58× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,122.0 | 822.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,021.9 | 1,170.3 | 2.58× faster |
| integer greater equal | 1,024 elements, int64 | 474.8 | 183.9 | 2.58× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,266.2 | 3,197.7 | 2.59× faster |
| atleast 1d | 1,024 elements | 234.0 | 90.5 | 2.59× faster |
| integer greater | 1,024 elements, int64 | 475.8 | 184.0 | 2.59× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,063.5 | 797.7 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 650.8 | 251.6 | 2.59× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 628.9 | 243.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,039.5 | 1,174.2 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 4,399.9 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,568.8 | 991.4 | 2.59× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 631.6 | 243.8 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,734.0 | 669.1 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,027.3 | 1,167.6 | 2.59× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 666.8 | 257.0 | 2.59× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,292.0 | 39,777.5 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 628.9 | 242.2 | 2.60× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 250.5 | 96.4 | 2.60× faster |
| subtract | 3 elements | 266.5 | 102.5 | 2.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 500.0 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 554.7 | 213.3 | 2.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,571.5 | 5,217.6 | 2.60× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 399.5 | 153.5 | 2.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,330.5 | 895.3 | 2.60× faster |
| bool | scalar 1,024 | 200.5 | 77.0 | 2.60× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 8,072.7 | 3,100.0 | 2.60× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,349.3 | 1,670.0 | 2.60× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,238.2 | 45,754.2 | 2.61× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,929.5 | 740.2 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 552.0 | 211.7 | 2.61× faster |
| bool | scalar 3 | 200.8 | 77.0 | 2.61× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,468.5 | 1,330.3 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,049.6 | 1,169.1 | 2.61× faster |
| where | 1,024 elements | 1,147.2 | 439.7 | 2.61× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,742.5 | 1,433.8 | 2.61× faster |
| integer operator.invert | 3 elements, int64 | 257.8 | 98.6 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 657.8 | 251.6 | 2.61× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,067.5 | 1,936.2 | 2.62× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.8 | 239.1 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,499.9 | 2,100.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,653.1 | 5,212.5 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.4 | 241.4 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,649.2 | 5,206.2 | 2.62× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,017.5 | 1,150.9 | 2.62× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,137.5 | 1,959.1 | 2.62× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,857.5 | 2,614.5 | 2.62× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,014.0 | 1,149.1 | 2.62× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,808.7 | 45,657.7 | 2.62× faster |
| unravel index | 1,024 elements | 1,910.7 | 728.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,352.2 | 45,456.3 | 2.63× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,295.0 | 874.0 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 638.3 | 243.0 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 541.5 | 206.0 | 2.63× faster |
| Output reuse: positive | 8 × 3, float64 | 219.5 | 83.5 | 2.63× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,812.5 | 4,112.5 | 2.63× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,057.5 | 45,272.5 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 563.3 | 214.1 | 2.63× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,433.4 | 12,700.0 | 2.63× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 401.5 | 152.5 | 2.63× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 630.9 | 239.5 | 2.63× faster |
| multiply | 3 elements | 266.6 | 101.1 | 2.64× faster |
| normalize | 1,024 elements | 1,990.6 | 754.5 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 757.0 | 286.7 | 2.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 544.0 | 206.0 | 2.64× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,550.2 | 3,236.9 | 2.64× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,357.2 | 45,182.3 | 2.64× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,343.5 | 10,347.5 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 735.2 | 278.1 | 2.64× faster |
| ceil | 3 elements | 247.1 | 93.4 | 2.64× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,812.5 | 4,087.5 | 2.65× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 759.7 | 287.0 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 637.5 | 240.6 | 2.65× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.5 | 239.8 | 2.65× faster |
| integer operator.negative | 3 elements, int64 | 261.3 | 98.6 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 637.9 | 240.6 | 2.65× faster |
| add | 3 elements | 269.5 | 101.6 | 2.65× faster |
| fliplr | 1,024 elements | 284.0 | 107.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,034.0 | 1,142.6 | 2.66× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,090.0 | 1,915.0 | 2.66× faster |
| integer operator.power | 1,024 elements, int64 | 1,340.9 | 504.4 | 2.66× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,292.5 | 1,990.5 | 2.66× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 440.0 | 2.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,038.7 | 1,142.2 | 2.66× faster |
| Arguments: array dtype | 512 × 3, int64 | 84,895.0 | 31,910.0 | 2.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 906.2 | 340.6 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,035.9 | 1,140.6 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.6 | 212.5 | 2.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 783.2 | 293.7 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 750.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place true divide | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,640.0 | 990.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 899.9 | 2.67× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,866.5 | 5,943.0 | 2.67× faster |
| fliplr | 3 elements | 285.0 | 106.8 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,048.0 | 1,141.4 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,054.7 | 1,143.0 | 2.67× faster |
| Array method: all | 1,024 elements | 1,163.0 | 435.0 | 2.67× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,887.5 | 5,941.5 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.5 | 209.4 | 2.68× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,999.0 | 2,613.5 | 2.68× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 8,996.5 | 3,357.0 | 2.68× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,935.0 | 722.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 4,399.9 | 2.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 569.9 | 212.5 | 2.68× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 16,333.8 | 6,088.8 | 2.68× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,435.2 | 1,279.7 | 2.68× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,671.9 | 622.8 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 566.4 | 210.9 | 2.69× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,038.2 | 759.0 | 2.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 610.5 | 227.3 | 2.69× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 567.6 | 211.3 | 2.69× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 564.5 | 210.2 | 2.69× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 573.0 | 213.3 | 2.69× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,476.5 | 1,666.0 | 2.69× faster |
| integer floor divide | 1,024 elements, int64 | 1,439.7 | 535.3 | 2.69× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,492.3 | 926.3 | 2.69× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 567.2 | 210.5 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,900.0 | 5,899.9 | 2.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 566.4 | 210.2 | 2.70× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,503.8 | 928.7 | 2.70× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,677.0 | 1,734.8 | 2.70× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,166.7 | 6,366.7 | 2.70× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,543.7 | 3,166.7 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,000.8 | 741.4 | 2.70× faster |
| sign | 1,024 elements | 968.5 | 358.6 | 2.70× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,948.0 | 721.0 | 2.70× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 33,433.4 | 12,366.7 | 2.70× faster |
| left shift | 3 elements | 264.1 | 97.6 | 2.70× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 371,500.0 | 137,340.0 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.4 | 227.7 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,550.0 | 2,050.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 571.9 | 210.9 | 2.71× faster |
| Output reuse: invert | 8 × 3, int64 | 212.2 | 78.3 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,488.8 | 1,653.5 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 477.3 | 175.8 | 2.72× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 17,200.0 | 6,333.3 | 2.72× faster |
| Arguments: interp boundaries | 8 elements | 1,046.0 | 385.0 | 2.72× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 7,082.0 | 2,605.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,800.0 | 5,800.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 5,800.0 | 2.72× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 226,086.8 | 82,992.3 | 2.72× faster |
| diagonal | 1 × 3 | 489.0 | 179.5 | 2.72× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 215,304.0 | 78,932.5 | 2.73× faster |
| integer not equal | 1,024 elements, int64 | 504.2 | 184.4 | 2.73× faster |
| integer add | 3 elements, int64 | 265.1 | 96.9 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 487.5 | 178.1 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.1 | 3,799.9 | 2.74× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,483.3 | 1,637.5 | 2.74× faster |
| Arguments: bincount weights | 8 elements | 371.0 | 135.5 | 2.74× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,696.3 | 1,714.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,900.0 | 5,800.0 | 2.74× faster |
| Output reuse: trunc | 8 × 3, float64 | 214.0 | 78.0 | 2.74× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,521.5 | 1,646.8 | 2.75× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,760.0 | 640.7 | 2.75× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,487.5 | 1,633.3 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,199.9 | 800.0 | 2.75× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 5,600.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 5,600.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 200.0 | 2.75× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 605.0 | 220.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 5,599.9 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,533.2 | 921.1 | 2.75× faster |
| integer less | 3 elements, int64 | 267.8 | 97.4 | 2.75× faster |
| copy | 1,024 elements | 537.8 | 195.5 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 754.3 | 274.2 | 2.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 673.0 | 244.5 | 2.75× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 271,066.7 | 98,333.3 | 2.76× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 370.0 | 2.76× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 249.5 | 90.5 | 2.76× faster |
| equal | 3 elements | 275.3 | 99.8 | 2.76× faster |
| Arguments: argsort axis | 8 × 3, float64 | 922.5 | 334.5 | 2.76× faster |
| fmin.different | 3 elements | 293.3 | 106.3 | 2.76× faster |
| operator.floordiv | 1,024 elements | 1,441.0 | 521.9 | 2.76× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,321.2 | 43,211.0 | 2.76× faster |
| diagonal | 32 × 32 | 497.0 | 179.7 | 2.76× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 13,909.1 | 5,027.3 | 2.77× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,006.7 | 3,978.0 | 2.77× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 13,863.6 | 5,009.1 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 5,600.0 | 2.77× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,520.8 | 1,633.3 | 2.77× faster |
| squeeze | 1 × 3 | 267.2 | 96.5 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 668.7 | 241.4 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.1 | 4,800.0 | 2.77× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,145.5 | 1,857.0 | 2.77× faster |
| not equal | 3 elements | 274.5 | 99.0 | 2.77× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 481.3 | 173.4 | 2.77× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,701.0 | 2,775.0 | 2.78× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,533.3 | 1,633.3 | 2.78× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,574.2 | 1,647.5 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 899.9 | 2.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 646.9 | 232.8 | 2.78× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 602.2 | 216.8 | 2.78× faster |
| integer mod | 1,024 elements, int64 | 1,434.9 | 516.4 | 2.78× faster |
| integer equal | 3 elements, int64 | 273.5 | 98.4 | 2.78× faster |
| integer remainder | 1,024 elements, int64 | 1,430.7 | 514.6 | 2.78× faster |
| bitwise and | 3 elements | 265.8 | 95.6 | 2.78× faster |
| integer operator.absolute | 3 elements, int64 | 262.8 | 94.5 | 2.78× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,335.8 | 1,198.7 | 2.78× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,996.0 | 717.0 | 2.78× faster |
| less | 3 elements | 280.6 | 100.8 | 2.78× faster |
| atleast 2d | 1,024 elements | 411.5 | 147.7 | 2.79× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 7,245.5 | 2,601.5 | 2.79× faster |
| 2D vector unary plus | pre-existing rows | 257.4 | 92.4 | 2.79× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,656.3 | 84,869.8 | 2.79× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,000.0 | 717.0 | 2.79× faster |
| integer operator.less | 1,024 elements, int64 | 479.1 | 171.7 | 2.79× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,687.7 | 1,675.5 | 2.80× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,050.0 | 3,233.3 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.1 | 221.9 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 664.8 | 237.5 | 2.80× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,130.7 | 5,403.8 | 2.80× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,587.8 | 3,780.8 | 2.80× faster |
| right shift | 3 elements | 265.1 | 94.6 | 2.80× faster |
| integer power | 3 elements, int64 | 269.6 | 96.2 | 2.80× faster |
| bitwise or | 3 elements | 267.9 | 95.6 | 2.80× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 385,100.0 | 137,320.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 672.7 | 239.8 | 2.80× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,266.5 | 1,877.3 | 2.81× faster |
| Arguments: diag offset | 512 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| integer subtract | 3 elements, int64 | 272.4 | 97.0 | 2.81× faster |
| atleast 2d | 3 elements | 414.3 | 147.5 | 2.81× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 788.0 | 280.5 | 2.81× faster |
| 3D vector unary plus | pre-existing rows | 259.0 | 92.2 | 2.81× faster |
| bitwise xor | 3 elements | 267.4 | 95.2 | 2.81× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,992.8 | 1,420.5 | 2.81× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.1 | 3,700.0 | 2.81× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 232,405.5 | 82,675.3 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.1 | 3,450.0 | 2.81× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.9 | 221.1 | 2.81× faster |
| integer operator.equal | 1,024 elements, int64 | 482.4 | 171.5 | 2.81× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.0 | 239.8 | 2.81× faster |
| matmul | 1,024 elements | 931.4 | 330.9 | 2.81× faster |
| integer less equal | 3 elements, int64 | 274.2 | 97.4 | 2.81× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,383.8 | 1,200.5 | 2.82× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 637.5 | 226.0 | 2.82× faster |
| integer pow | 3 elements, int64 | 271.7 | 96.3 | 2.82× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,571.2 | 1,619.3 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,906.0 | 3,862.4 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 671.1 | 237.5 | 2.83× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,569.5 | 1,263.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.4 | 218.0 | 2.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,532.0 | 895.3 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.5 | 236.7 | 2.83× faster |
| integer greater equal | 3 elements, int64 | 275.4 | 97.3 | 2.83× faster |
| integer greater | 3 elements, int64 | 275.7 | 97.4 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 674.6 | 238.3 | 2.83× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,003.5 | 1,060.7 | 2.83× faster |
| integer operator.greater equal | 1,024 elements, int64 | 486.0 | 171.6 | 2.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| integer multiply | 3 elements, int64 | 272.1 | 96.0 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.4 | 237.5 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 668.0 | 235.5 | 2.84× faster |
| integer operator.less equal | 1,024 elements, int64 | 486.3 | 171.5 | 2.84× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,680.7 | 1,649.3 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 671.9 | 236.7 | 2.84× faster |
| integer operator.greater | 1,024 elements, int64 | 488.3 | 172.0 | 2.84× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 489,940.0 | 172,560.0 | 2.84× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 483,140.0 | 170,100.0 | 2.84× faster |
| nonzero | 3 elements | 407.7 | 143.5 | 2.84× faster |
| Array method: min | 3 elements | 411.8 | 144.8 | 2.84× faster |
| Array method: max | 3 elements | 413.2 | 145.3 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 4,500.0 | 2.84× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 548.4 | 192.7 | 2.85× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,691.0 | 945.5 | 2.85× faster |
| where(condition): 2d | 512 × 2 | 4,270.0 | 1,500.0 | 2.85× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,914.8 | 45,972.5 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 4,599.9 | 2.85× faster |
| integer not equal | 3 elements, int64 | 278.4 | 97.7 | 2.85× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,500.3 | 46,158.2 | 2.85× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,275.2 | 46,055.2 | 2.85× faster |
| diag | 32 elements | 1,015.0 | 355.3 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,485.3 | 46,013.5 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 674.2 | 235.9 | 2.86× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,625.3 | 1,618.3 | 2.86× faster |
| less equal | 3 elements | 282.6 | 98.9 | 2.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,118.0 | 740.6 | 2.86× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,376.3 | 1,880.0 | 2.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.7 | 235.2 | 2.86× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,617.7 | 1,613.8 | 2.86× faster |
| Arguments: diag offset | 8 × 3, float64 | 698.5 | 244.0 | 2.86× faster |
| greater | 3 elements | 283.0 | 98.8 | 2.86× faster |
| integer operator.positive | 3 elements, int64 | 264.4 | 92.1 | 2.87× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,957.0 | 682.0 | 2.87× faster |
| flip | 1,024 elements | 360.2 | 125.5 | 2.87× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,050.0 | 3,500.0 | 2.87× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 9,050.0 | 3,150.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 4,381.5 | 1,523.0 | 2.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 240.3 | 83.5 | 2.88× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,117.3 | 1,778.5 | 2.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,340.7 | 3,940.0 | 2.88× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 249,500.5 | 86,625.0 | 2.88× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,296.0 | 1,838.0 | 2.88× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 7,054.5 | 2,445.0 | 2.89× faster |
| flip | 3 elements | 363.8 | 126.0 | 2.89× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,969.0 | 682.0 | 2.89× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 4,391.5 | 1,520.5 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,111.7 | 1,076.5 | 2.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 4,600.0 | 2.89× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,129.8 | 1,772.5 | 2.89× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,467.0 | 852.2 | 2.89× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,995.9 | 1,380.3 | 2.90× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,470.5 | 852.5 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 4,550.0 | 2.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 549.0 | 189.1 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,293.3 | 1,134.5 | 2.90× faster |
| allclose | 1,024 elements | 12,253.0 | 4,219.5 | 2.90× faster |
| greater equal | 3 elements | 286.7 | 98.7 | 2.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 559.4 | 192.5 | 2.91× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,018.5 | 1,726.2 | 2.91× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,019.0 | 694.0 | 2.91× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,437.7 | 494.2 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.4 | 756.2 | 2.91× faster |
| integer operator.not equal | 1,024 elements, int64 | 503.3 | 172.9 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 4,599.9 | 2.91× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,224,740.0 | 420,400.0 | 2.91× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 184,820.0 | 63,440.0 | 2.91× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,773.5 | 3,696.3 | 2.91× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,960.9 | 672.7 | 2.92× faster |
| 2D vector addition | indexed row, tuple as right operand | 554.8 | 190.3 | 2.92× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,143.0 | 4,164.5 | 2.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| Arguments: eye dtype | 8 × 3, int64 | 785.5 | 269.3 | 2.92× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,568.0 | 1,223.0 | 2.92× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 279,638.7 | 95,729.3 | 2.92× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,022.3 | 59,844.5 | 2.92× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,634.0 | 1,584.3 | 2.93× faster |
| Output reuse: left shift | 512 × 3, int64 | 646.5 | 220.7 | 2.93× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,140.0 | 730.0 | 2.93× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 554.3 | 189.1 | 2.93× faster |
| Output reuse: right shift | 512 × 3, int64 | 648.2 | 221.0 | 2.93× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,587.3 | 1,561.7 | 2.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,100.8 | 1,735.7 | 2.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,053.1 | 698.4 | 2.94× faster |
| integer pow | 1,024 elements, int64 | 1,326.6 | 451.3 | 2.94× faster |
| 2D vector negation | pre-existing rows | 263.2 | 89.5 | 2.94× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,409.0 | 1,499.3 | 2.94× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,185.5 | 7,543.5 | 2.94× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 135.9 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| integer power | 1,024 elements, int64 | 1,326.1 | 450.1 | 2.95× faster |
| column stack | 3 elements | 1,309.0 | 444.2 | 2.95× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,199.5 | 59,429.7 | 2.95× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 4,482.0 | 1,520.0 | 2.95× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,246.9 | 3,472.9 | 2.95× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,339.0 | 1,470.5 | 2.95× faster |
| 3D vector negation | pre-existing rows | 266.4 | 90.3 | 2.95× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,127.3 | 1,736.4 | 2.95× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,094,660.0 | 1,047,720.0 | 2.95× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 269,652.3 | 91,289.3 | 2.95× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,250.0 | 1,100.0 | 2.95× faster |
| mod | 3 elements | 287.4 | 97.3 | 2.95× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,064.1 | 698.4 | 2.96× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 271,091.0 | 91,705.0 | 2.96× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 698.8 | 236.3 | 2.96× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.2 | 236.3 | 2.96× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 407.0 | 137.5 | 2.96× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 579.0 | 195.5 | 2.96× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 4,505.5 | 1,521.5 | 2.96× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,754.2 | 17,137.7 | 2.96× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 4,501.0 | 1,519.5 | 2.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 4,250.0 | 2.96× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 655.3 | 221.0 | 2.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.1 | 4,350.0 | 2.97× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 662.2 | 223.3 | 2.97× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,004.0 | 675.0 | 2.97× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 287,222.0 | 96,662.5 | 2.97× faster |
| remainder | 3 elements | 286.5 | 96.4 | 2.97× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,545.8 | 1,529.2 | 2.97× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,575.0 | 1,537.5 | 2.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,250.0 | 2,100.0 | 2.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 4,300.0 | 2.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 558.7 | 187.6 | 2.98× faster |
| Array method: prod | 3 elements | 487.0 | 163.5 | 2.98× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 32,060.0 | 10,760.0 | 2.98× faster |
| eye | 32 × 32 | 1,061.5 | 356.2 | 2.98× faster |
| intp | scalar 1,024 | 223.5 | 75.0 | 2.98× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,023.8 | 1,014.3 | 2.98× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,014.2 | 1,681.7 | 2.98× faster |
| 2D vector addition | indexed row, tuple as left operand | 567.4 | 190.3 | 2.98× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 699.8 | 234.5 | 2.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,223.5 | 1,749.5 | 2.99× faster |
| Output reuse: fmax | 8 × 3, float64 | 382.3 | 128.0 | 2.99× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,566.7 | 1,529.2 | 2.99× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,464.2 | 824.5 | 2.99× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,846.0 | 92,257.3 | 2.99× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,239.3 | 1,752.0 | 2.99× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 277,032.5 | 92,629.3 | 2.99× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 32,200.0 | 10,760.0 | 2.99× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 319,035.2 | 106,561.7 | 2.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 581.4 | 194.2 | 2.99× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 4,552.5 | 1,520.0 | 3.00× faster |
| arange: float dtype | 576 elements | 499.5 | 166.8 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,999.9 | 1,000.0 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 4,200.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| in-place add | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place true divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,390.0 | 1,130.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 899.9 | 3.00× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 7,302.5 | 2,434.0 | 3.00× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,651.3 | 3,216.5 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,276.2 | 1,091.4 | 3.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 669.8 | 222.7 | 3.01× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,452.2 | 3,473.8 | 3.01× faster |
| intp | scalar 3 | 224.3 | 74.5 | 3.01× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,616.7 | 1,533.3 | 3.01× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 278,018.7 | 92,321.7 | 3.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,950.0 | 4,300.0 | 3.01× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 680.9 | 225.8 | 3.02× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,418.8 | 1,465.2 | 3.02× faster |
| sort | 3 elements, non-monotonic | 617.3 | 204.5 | 3.02× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,073.2 | 1,679.7 | 3.02× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 279,319.2 | 92,420.8 | 3.02× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,034.0 | 673.0 | 3.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 4,300.0 | 3.02× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,533.0 | 1,829.0 | 3.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,433.5 | 473.8 | 3.03× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,441.8 | 7,409.2 | 3.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,439.8 | 1,465.7 | 3.03× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 580.3 | 191.6 | 3.03× faster |
| 3D vector addition | indexed row, tuple as right operand | 582.4 | 192.2 | 3.03× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,327.0 | 4,398.0 | 3.03× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,766.7 | 912.5 | 3.03× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,315.0 | 4,391.2 | 3.03× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 5,127.3 | 1,690.9 | 3.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,447.3 | 1,466.0 | 3.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,444.5 | 476.0 | 3.03× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,276.1 | 2,726.3 | 3.04× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 721.1 | 237.5 | 3.04× faster |
| int64 | scalar 3 | 227.7 | 75.0 | 3.04× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 292,919.2 | 96,217.8 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.1 | 2,200.0 | 3.05× faster |
| linalg.norm | 1,024 elements | 1,248.1 | 409.7 | 3.05× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 559.4 | 183.6 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,399.9 | 2,099.9 | 3.05× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 28,416.5 | 9,321.7 | 3.05× faster |
| Array method: astype | 1,024 elements | 651.9 | 213.7 | 3.05× faster |
| int64 | scalar 1,024 | 228.0 | 74.7 | 3.05× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,007.2 | 8,522.0 | 3.05× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,159.9 | 6,276.3 | 3.05× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,996.3 | 981.5 | 3.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,313.3 | 1,085.2 | 3.05× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,064.9 | 1,003.5 | 3.05× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,481.5 | 1,139.5 | 3.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,499.9 | 1,800.0 | 3.06× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,620.0 | 530.0 | 3.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 3,990.2 | 1,303.5 | 3.06× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.8 | 182.8 | 3.06× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 244,876.2 | 79,916.0 | 3.06× faster |
| 3D vector addition | indexed row, tuple as left operand | 581.3 | 189.7 | 3.06× faster |
| diag | 3 elements | 781.0 | 254.7 | 3.07× faster |
| clip | 1,024 elements | 1,986.3 | 647.5 | 3.07× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 270,666.7 | 88,233.3 | 3.07× faster |
| Output reuse: fmin | 8 × 3, float64 | 380.5 | 124.0 | 3.07× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 690.6 | 225.0 | 3.07× faster |
| Output reuse: add | 8 × 3, float64 | 371.5 | 121.0 | 3.07× faster |
| Array method: any | 3 elements | 783.8 | 255.2 | 3.07× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,372.2 | 6,304.3 | 3.07× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 283,240.5 | 92,125.0 | 3.07× faster |
| Output reuse: remainder | 8 × 3, float64 | 593.5 | 193.0 | 3.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,430.0 | 790.0 | 3.08× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,116,360.0 | 1,013,120.0 | 3.08× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,498.0 | 1,787.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 405.5 | 131.6 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,645.7 | 4,429.7 | 3.08× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,030.3 | 1,308.3 | 3.08× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,427.8 | 787.7 | 3.08× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 4,949.5 | 1,604.7 | 3.08× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,429.8 | 787.7 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,116.4 | 685.9 | 3.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,659.0 | 4,424.2 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,118.4 | 685.9 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,206.3 | 714.1 | 3.09× faster |
| Array method: sum | 1,024 elements | 617.9 | 200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.1 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.1 | 2,200.0 | 3.09× faster |
| column stack | 1,024 elements | 2,309.0 | 747.0 | 3.09× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 760.0 | 3.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,943.8 | 4,505.5 | 3.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,445.0 | 1,757.5 | 3.10× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 587.3 | 189.5 | 3.10× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,710.0 | 5,391.5 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| count nonzero | 128 values, packed bool | 207.8 | 67.0 | 3.10× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 342,679.2 | 110,486.2 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,575.5 | 2,117.5 | 3.11× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,766.5 | 567.7 | 3.11× faster |
| eye | 2 × 2 | 774.0 | 248.7 | 3.11× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 813.3 | 261.2 | 3.11× faster |
| squared distance | 1,024 elements | 1,393.7 | 447.7 | 3.11× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,082.4 | 1,631.7 | 3.11× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,114.8 | 678.5 | 3.12× faster |
| Arguments: reshape copy | 8 × 3, float64 | 693.8 | 222.5 | 3.12× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,772.5 | 106,226.8 | 3.12× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 110,724.5 | 35,448.8 | 3.12× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 229,975.2 | 73,618.3 | 3.12× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,129.8 | 1,001.8 | 3.12× faster |
| random.rand | 1,024 elements | 3,891.0 | 1,245.3 | 3.12× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,250.0 | 1,360.0 | 3.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,198.0 | 703.1 | 3.13× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 230,048.0 | 73,582.0 | 3.13× faster |
| Output reuse: divide | 8 × 3, float64 | 370.5 | 118.5 | 3.13× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 557.0 | 178.1 | 3.13× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 568.7 | 181.8 | 3.13× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,000.5 | 639.0 | 3.13× faster |
| outer | 1,024 elements | 7,118.2 | 2,273.3 | 3.13× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 469.8 | 150.0 | 3.13× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 345,775.0 | 110,352.3 | 3.13× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 345,307.2 | 110,192.7 | 3.13× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 333,500.2 | 106,419.3 | 3.13× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 855.0 | 272.7 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,115,980.0 | 992,860.0 | 3.14× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,085.0 | 664.2 | 3.14× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 339,124.2 | 108,029.3 | 3.14× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,425.7 | 772.5 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,199.9 | 700.0 | 3.14× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 111,823.2 | 35,576.7 | 3.14× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 573.9 | 182.3 | 3.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,438.3 | 1,092.2 | 3.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 4,000.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,768.5 | 561.3 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 1,899.9 | 3.16× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,754.2 | 870.8 | 3.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,218.4 | 700.8 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| logical and | 1,024 elements | 1,032.4 | 325.9 | 3.17× faster |
| matmul | 3 elements | 495.4 | 156.3 | 3.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,326.6 | 734.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,050.0 | 3.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 350.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,350.0 | 2,000.0 | 3.17× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 466.8 | 147.0 | 3.18× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,865.5 | 4,680.5 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,399.9 | 1,700.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 466.8 | 146.7 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,968.0 | 932.8 | 3.18× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,472.3 | 2,661.1 | 3.18× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 352,120.5 | 110,375.0 | 3.19× faster |
| 3D vector subtraction | pre-existing rows | 283.7 | 88.8 | 3.19× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 457.0 | 143.0 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,018.0 | 631.3 | 3.20× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,531.7 | 1,416.8 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.6 | 88.9 | 3.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 740.0 | 3.20× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 831.5 | 259.5 | 3.20× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 114,323.8 | 35,656.5 | 3.21× faster |
| 3D vector component-wise division | pre-existing rows | 279.3 | 87.0 | 3.21× faster |
| Output reuse: subtract | 8 × 3, float64 | 370.0 | 115.3 | 3.21× faster |
| floor divide | 1,024 elements | 7,529.3 | 2,344.7 | 3.21× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 636.5 | 198.0 | 3.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 3,950.0 | 3.22× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 342,679.5 | 106,581.7 | 3.22× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 102,380.0 | 31,840.0 | 3.22× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 102,440.0 | 31,840.0 | 3.22× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 237,380.0 | 73,745.8 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 4,999.9 | 3.22× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 294,348.5 | 91,375.5 | 3.22× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 594.1 | 184.3 | 3.22× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,464.6 | 453.8 | 3.23× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,267,440.0 | 1,011,020.0 | 3.23× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 110,914.5 | 34,293.2 | 3.23× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 111,915.3 | 34,601.0 | 3.23× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,239.7 | 60,047.8 | 3.23× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,074.5 | 34,329.0 | 3.24× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 594.0 | 183.4 | 3.24× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,091.3 | 34,278.8 | 3.24× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,180.0 | 2,215.0 | 3.24× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,727.2 | 532.7 | 3.24× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,458.3 | 6,303.5 | 3.25× faster |
| 2D vector component-wise multiplication | pre-existing rows | 282.3 | 86.9 | 3.25× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,884.5 | 31,974.5 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,312.0 | 1,019.0 | 3.25× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,318.2 | 1,020.7 | 3.25× faster |
| copy | 3 elements | 343.0 | 105.5 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,100.0 | 4,950.0 | 3.25× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 110,961.0 | 34,082.5 | 3.26× faster |
| 3D vector addition | pre-existing rows | 285.7 | 87.6 | 3.26× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,981.0 | 60,050.8 | 3.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 374.7 | 114.8 | 3.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.3 | 170.3 | 3.27× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,084.8 | 33,991.0 | 3.27× faster |
| 2D vector subtraction | pre-existing rows | 282.3 | 86.4 | 3.27× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,324.3 | 711.0 | 3.27× faster |
| 2D vector addition | existing row, tuple as right operand | 464.4 | 141.9 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,199.9 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,199.9 | 2,200.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,299.9 | 3.27× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,132.5 | 1,873.2 | 3.27× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 266,569.5 | 81,395.7 | 3.27× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 269,760.7 | 82,328.2 | 3.28× faster |
| Arguments: index tuple | 512 × 3, float64 | 985.0 | 300.0 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 4,900.0 | 3.29× faster |
| 2D vector addition | pre-existing rows | 284.5 | 86.6 | 3.29× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 35,360.0 | 10,760.0 | 3.29× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,470.0 | 1,360.0 | 3.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,280.5 | 693.7 | 3.29× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,591.8 | 1,396.0 | 3.29× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,074.3 | 1,541.8 | 3.29× faster |
| linalg.det | 32 × 32 | 6,459.4 | 1,962.4 | 3.29× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 35,420.0 | 10,760.0 | 3.29× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 345,960.0 | 105,058.0 | 3.29× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 257,476.5 | 78,184.2 | 3.29× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 743.7 | 225.8 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,200.0 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,149.9 | 4,900.0 | 3.30× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 346,637.0 | 105,130.5 | 3.30× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 110,955.0 | 33,621.7 | 3.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.2 | 169.1 | 3.30× faster |
| equal | 1,024 elements | 608.5 | 184.3 | 3.30× faster |
| 2D vector subtraction | existing row, tuple as right operand | 471.3 | 142.6 | 3.30× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 333,144.3 | 100,761.3 | 3.31× faster |
| Output reuse: copysign | 8 × 3, float64 | 372.2 | 112.5 | 3.31× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,478.7 | 2,561.6 | 3.31× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,329.8 | 703.5 | 3.31× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,478.0 | 59,929.2 | 3.31× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,963.7 | 59,749.0 | 3.31× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,026,480.0 | 611,340.0 | 3.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 730.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,133.0 | 944.2 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.1 | 2,200.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 4,700.0 | 3.32× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,012.0 | 606.0 | 3.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,950.0 | 3,900.0 | 3.32× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 225.8 | 3.32× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,333.3 | 701.8 | 3.33× faster |
| integer divide | 3 elements, int64 | 571.6 | 171.9 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 4,000.0 | 3.33× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 259,545.8 | 78,056.8 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 691.0 | 207.8 | 3.33× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,012.0 | 605.0 | 3.33× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 333,200.7 | 100,145.0 | 3.33× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 610.0 | 3.33× faster |
| not equal | 1,024 elements | 611.6 | 183.7 | 3.33× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,530.2 | 1,060.5 | 3.33× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,063,860.0 | 1,219,540.0 | 3.33× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,214.3 | 964.5 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,991.0 | 597.0 | 3.34× faster |
| operator.matmul | 1,024 elements | 964.8 | 289.2 | 3.34× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,998.0 | 599.0 | 3.34× faster |
| determinant | 32 × 32 | 6,441.3 | 1,931.1 | 3.34× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,996.0 | 598.0 | 3.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,002.7 | 600.0 | 3.34× faster |
| vstack | 1,024 elements | 1,917.0 | 574.3 | 3.34× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,725.0 | 516.7 | 3.34× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,994.0 | 597.0 | 3.34× faster |
| repeat | 1,024 elements | 1,747.7 | 523.3 | 3.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 4,700.0 | 3.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 4,700.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 136,500.0 | 40,833.3 | 3.34× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 970.0 | 290.0 | 3.34× faster |
| greater equal | 1,024 elements | 614.2 | 183.4 | 3.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,093.8 | 923.1 | 3.35× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,216.5 | 362.9 | 3.35× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,001,604.8 | 298,775.0 | 3.35× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 473.5 | 141.2 | 3.35× faster |
| 3D vector subtraction | existing row, tuple as right operand | 485.4 | 144.7 | 3.36× faster |
| greater | 1,024 elements | 615.6 | 183.4 | 3.36× faster |
| less equal | 1,024 elements | 615.9 | 183.5 | 3.36× faster |
| Arguments: index tuple | 8 × 3, float64 | 955.0 | 284.5 | 3.36× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,046.0 | 609.0 | 3.36× faster |
| operator.right shift | 3 elements | 283.1 | 84.3 | 3.36× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,864.0 | 1,150.0 | 3.36× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,037.0 | 606.0 | 3.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 4,700.0 | 3.36× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.1 | 3,300.0 | 3.36× faster |
| less | 1,024 elements | 615.6 | 182.8 | 3.37× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 24,375.0 | 7,237.5 | 3.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 949.9 | 3.37× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,444.8 | 1,615.0 | 3.37× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,248.8 | 32,990.3 | 3.37× faster |
| logical or | 1,024 elements | 1,034.0 | 306.5 | 3.37× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,869.2 | 1,147.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,993.0 | 1,183.0 | 3.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.1 | 200.8 | 3.38× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,078.0 | 81,125.2 | 3.38× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,150.0 | 3,300.0 | 3.38× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 24,362.5 | 7,200.0 | 3.38× faster |
| count nonzero | 16,384 values, packed bool | 788.5 | 233.0 | 3.38× faster |
| operator.xor | 3 elements | 284.3 | 84.0 | 3.38× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,392,880.0 | 1,001,980.0 | 3.39× faster |
| integer true divide | 3 elements, int64 | 582.2 | 171.8 | 3.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,022.7 | 596.9 | 3.39× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,096.9 | 913.8 | 3.39× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 66,977.0 | 19,761.5 | 3.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,052.3 | 605.5 | 3.39× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,911.3 | 563.3 | 3.39× faster |
| Arguments: unique equal nan | 512 elements | 7,875.0 | 2,320.0 | 3.39× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 272,715.5 | 80,289.0 | 3.40× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,346.1 | 690.6 | 3.40× faster |
| 3D vector addition | existing row, tuple as right operand | 487.4 | 143.4 | 3.40× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,500.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,264.2 | 959.8 | 3.40× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,191.2 | 643.9 | 3.40× faster |
| diff | 1,024 elements | 1,593.3 | 468.0 | 3.40× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 24,012.5 | 7,050.0 | 3.41× faster |
| 2D vector addition | existing row, tuple as left operand | 472.2 | 138.6 | 3.41× faster |
| cumprod | 1,024 elements | 4,347.7 | 1,276.0 | 3.41× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 24,000.0 | 7,037.5 | 3.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 491.9 | 144.2 | 3.41× faster |
| integer operator.bitwise and | 3 elements, int64 | 283.7 | 83.2 | 3.41× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 685.2 | 200.8 | 3.41× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 343,929.8 | 100,714.5 | 3.41× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 342,376.0 | 100,246.2 | 3.42× faster |
| operator.left shift | 3 elements | 285.9 | 83.7 | 3.42× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 342,458.2 | 100,155.3 | 3.42× faster |
| random.rand | 3 elements | 456.5 | 133.5 | 3.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 793.0 | 231.8 | 3.42× faster |
| count nonzero | 1,024 elements | 595.5 | 174.0 | 3.42× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 4,991.7 | 1,458.3 | 3.42× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 474.2 | 138.5 | 3.42× faster |
| 2D vector subtraction | existing row, tuple as left operand | 475.9 | 138.8 | 3.43× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,640.0 | 1,645.0 | 3.43× faster |
| integer operator.add | 3 elements, int64 | 283.4 | 82.6 | 3.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,953.1 | 569.5 | 3.43× faster |
| diff | 3 elements | 1,345.0 | 391.7 | 3.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 456.3 | 132.9 | 3.43× faster |
| array equiv | 3 elements | 1,136.5 | 330.7 | 3.44× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,189.5 | 636.8 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| integer operator.bitwise or | 3 elements, int64 | 286.4 | 83.1 | 3.45× faster |
| Arguments: searchsorted right | 8 elements | 646.5 | 187.5 | 3.45× faster |
| isclose | 1,024 elements | 11,161.8 | 3,236.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,899.9 | 2,000.0 | 3.45× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 682.5 | 197.8 | 3.45× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,100.0 | 3.45× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,009.5 | 871.4 | 3.45× faster |
| inner | 1,024 elements | 975.8 | 282.5 | 3.45× faster |
| random.uniform | 1,024 elements | 4,792.0 | 1,387.3 | 3.45× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 467.4 | 135.3 | 3.46× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 278,537.5 | 80,589.8 | 3.46× faster |
| integer operator.less equal | 3 elements, int64 | 292.4 | 84.4 | 3.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,258.6 | 652.3 | 3.46× faster |
| integer operator.multiply | 3 elements, int64 | 289.7 | 83.5 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 34,688.5 | 9,994.5 | 3.47× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 550.0 | 3.47× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,066.7 | 19,600.0 | 3.47× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 185,560.0 | 53,400.0 | 3.47× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 14,665.0 | 4,220.0 | 3.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 282,456.2 | 81,207.7 | 3.48× faster |
| 3D vector addition | existing row, tuple as left operand | 486.5 | 139.8 | 3.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 651.6 | 187.1 | 3.48× faster |
| integer operator.equal | 3 elements, int64 | 294.4 | 84.5 | 3.48× faster |
| all | 1,024 elements | 1,596.8 | 458.3 | 3.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,954.8 | 1,134.0 | 3.49× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,008.2 | 1,148.5 | 3.49× faster |
| squared length | 16,384 values, packed bool | 788.8 | 226.0 | 3.49× faster |
| integer operator.subtract | 3 elements, int64 | 289.3 | 82.9 | 3.49× faster |
| integer operator.greater equal | 3 elements, int64 | 295.0 | 84.5 | 3.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 718.4 | 205.5 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 113,288.7 | 32,367.0 | 3.50× faster |
| dot | 1,024 elements | 841.5 | 240.4 | 3.50× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 23,826.7 | 6,802.9 | 3.50× faster |
| 3D vector subtraction | existing row, tuple as left operand | 492.8 | 140.6 | 3.50× faster |
| integer operator.less | 3 elements, int64 | 292.0 | 83.3 | 3.50× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 347,707.5 | 99,218.7 | 3.50× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,866.7 | 5,666.7 | 3.51× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,497.5 | 427.0 | 3.51× faster |
| array equal | 3 elements | 966.2 | 275.5 | 3.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 494.2 | 140.9 | 3.51× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,800.0 | 7,062.5 | 3.51× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 370.0 | 3.51× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,862.5 | 7,075.0 | 3.51× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 24,600.0 | 7,000.0 | 3.51× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,806.7 | 1,083.0 | 3.52× faster |
| integer operator.greater | 3 elements, int64 | 293.1 | 83.4 | 3.52× faster |
| integer operator.not equal | 3 elements, int64 | 293.7 | 83.5 | 3.52× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 68,766.7 | 19,533.4 | 3.52× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,174.3 | 333.3 | 3.52× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 24,625.0 | 6,987.5 | 3.52× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 461.8 | 130.7 | 3.53× faster |
| rollaxis | 1 × 3 | 537.0 | 152.0 | 3.53× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,051.2 | 580.5 | 3.53× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 654.3 | 185.2 | 3.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,899.9 | 1,950.0 | 3.54× faster |
| trace | 32 × 32 | 781.2 | 220.7 | 3.54× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 136,666.7 | 38,600.0 | 3.54× faster |
| Output reuse: mean | 512 × 3, float64 | 5,304.0 | 1,497.5 | 3.54× faster |
| coplanar: integer points | 10,000 elements | 66,234.0 | 18,699.3 | 3.54× faster |
| rollaxis | 16 × 64 | 538.5 | 152.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,208.2 | 905.5 | 3.54× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,018.5 | 569.5 | 3.54× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,915.0 | 540.0 | 3.55× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 665.6 | 187.5 | 3.55× faster |
| logical xor | 1,024 elements | 954.8 | 268.9 | 3.55× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,990.8 | 560.3 | 3.55× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 5,000.0 | 3.55× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 660.9 | 185.9 | 3.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 540.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,353.5 | 1,223.5 | 3.56× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,046.1 | 575.0 | 3.56× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 731.2 | 205.5 | 3.56× faster |
| Output reuse: positive | 512 × 3, float64 | 751.0 | 211.0 | 3.56× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 378,203.7 | 106,077.7 | 3.57× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,333.3 | 2,616.7 | 3.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.4 | 189.1 | 3.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,003.1 | 559.8 | 3.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,799.9 | 1,900.0 | 3.58× faster |
| positive | 1,024 elements | 665.6 | 185.9 | 3.58× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,723.3 | 1,038.5 | 3.59× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,538.2 | 6,842.7 | 3.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 190.6 | 53.1 | 3.59× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,214.4 | 338.1 | 3.59× faster |
| broadcast arrays | 3 elements | 863.3 | 240.2 | 3.59× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,914.0 | 810.5 | 3.60× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,430.5 | 1,232.0 | 3.60× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 190,840.0 | 53,060.0 | 3.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,057.4 | 571.9 | 3.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,048.4 | 2,514.1 | 3.60× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 639.1 | 177.3 | 3.60× faster |
| broadcast arrays | 1,024 elements | 866.3 | 240.3 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,771.9 | 768.8 | 3.61× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 185.9 | 51.6 | 3.61× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 185.9 | 51.6 | 3.61× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 487.3 | 135.1 | 3.61× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 3,799.0 | 1,053.0 | 3.61× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,933.2 | 535.8 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 654.7 | 181.3 | 3.61× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,940.4 | 814.0 | 3.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,183.6 | 603.9 | 3.62× faster |
| logical not | 1,024 elements | 694.4 | 191.8 | 3.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,126.6 | 2,519.5 | 3.62× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 3,801.0 | 1,048.0 | 3.63× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,633.3 | 10,100.0 | 3.63× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 193,180.0 | 53,240.0 | 3.63× faster |
| integer operator.matmul | 3 elements, int64 | 500.7 | 137.8 | 3.63× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 19,866.7 | 5,466.7 | 3.63× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,466.2 | 403.1 | 3.64× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 3,811.5 | 1,046.5 | 3.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,057.8 | 564.8 | 3.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,750.0 | 2,950.0 | 3.64× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 683.6 | 187.5 | 3.65× faster |
| vstack | 3 elements | 1,377.0 | 377.5 | 3.65× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 17,766.7 | 4,866.7 | 3.65× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,749,000.0 | 478,800.0 | 3.65× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 626.6 | 171.5 | 3.65× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,378.7 | 377.3 | 3.65× faster |
| ravel multi index | 3 elements | 677.0 | 185.3 | 3.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,439.1 | 667.2 | 3.66× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 640.2 | 175.0 | 3.66× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 3,833.0 | 1,047.5 | 3.66× faster |
| identity | 32 × 32 | 1,383.3 | 378.0 | 3.66× faster |
| Arguments: astype dtype | 512 × 3, float64 | 915.0 | 250.0 | 3.66× faster |
| Arguments: full array fill | 512 × 3, float64 | 1,940.0 | 530.0 | 3.66× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,288.5 | 3,355.3 | 3.66× faster |
| Output reuse: prod | 512 × 3, float64 | 3,824.0 | 1,043.5 | 3.66× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,287.5 | 3,351.7 | 3.67× faster |
| ix | 1,024 elements | 1,534.7 | 418.2 | 3.67× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,722.9 | 468.7 | 3.68× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 195.3 | 53.1 | 3.68× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 488.5 | 132.8 | 3.68× faster |
| Output reuse: minimum | 8 × 3, float64 | 382.3 | 103.7 | 3.68× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,004.2 | 1,358.0 | 3.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 558.6 | 151.6 | 3.69× faster |
| Output reuse: maximum | 8 × 3, float64 | 381.5 | 103.5 | 3.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,844.1 | 1,042.6 | 3.69× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,535.2 | 687.1 | 3.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,093.0 | 567.2 | 3.69× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 9,350.0 | 2,533.3 | 3.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,854.3 | 1,044.1 | 3.69× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 729,085.3 | 197,384.0 | 3.69× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,609.8 | 55,391.3 | 3.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,537.1 | 686.7 | 3.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,853.5 | 1,043.0 | 3.69× faster |
| Array protocol: iter | 3 int64 elements | 400.7 | 108.3 | 3.70× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.1 | 152.3 | 3.70× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,341.4 | 902.3 | 3.70× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 556.2 | 150.0 | 3.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 556.3 | 150.0 | 3.71× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 13,042.0 | 3,514.7 | 3.71× faster |
| cross | 1,024 × 3 | 16,831.0 | 4,535.4 | 3.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 650.0 | 175.0 | 3.71× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,808.8 | 2,640.3 | 3.72× faster |
| Output reuse: round | 512 × 3, float64 | 812.7 | 218.8 | 3.72× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 230,722.3 | 62,019.0 | 3.72× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,340,420.0 | 897,520.0 | 3.72× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 192.2 | 51.6 | 3.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,329.3 | 892.2 | 3.73× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 243,540.0 | 65,240.0 | 3.73× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,871.0 | 1,036.0 | 3.74× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 676.2 | 180.9 | 3.74× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,155.5 | 1,644.5 | 3.74× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 735.0 | 196.3 | 3.75× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,249,540.0 | 600,420.0 | 3.75× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,068.2 | 2,954.0 | 3.75× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,021.0 | 539.0 | 3.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,082.8 | 555.5 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 240.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,477,420.0 | 1,192,840.0 | 3.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.0 | 150.8 | 3.75× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 36,666.7 | 9,766.7 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.5 | 181.3 | 3.75× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,672.3 | 976.8 | 3.76× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,998.0 | 531.2 | 3.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 567.2 | 150.8 | 3.76× faster |
| Arguments: take clip | 8 × 3, float64 | 719.0 | 191.0 | 3.76× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 188.3 | 50.0 | 3.77× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,253.5 | 332.7 | 3.77× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,102.2 | 1,354.0 | 3.77× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,132.0 | 565.6 | 3.77× faster |
| trace | 1 × 3 | 774.8 | 205.5 | 3.77× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,947.3 | 54,793.7 | 3.78× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,470.0 | 918.5 | 3.78× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 242,120.0 | 64,060.0 | 3.78× faster |
| array equiv | 1,024 elements | 1,570.3 | 415.2 | 3.78× faster |
| ix | 3 elements | 1,535.2 | 405.8 | 3.78× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 243,280.0 | 64,240.0 | 3.79× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 234,236.3 | 61,798.2 | 3.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,387.9 | 893.8 | 3.79× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 4,991.7 | 1,316.7 | 3.79× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,899.9 | 3.79× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,630.1 | 693.0 | 3.80× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,174,780.0 | 836,220.0 | 3.80× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,201,420.0 | 842,740.0 | 3.80× faster |
| divmod | 3 elements | 624.4 | 164.3 | 3.80× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 202,961.3 | 53,411.5 | 3.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 380,278.0 | 100,070.5 | 3.80× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,951.5 | 513.5 | 3.80× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,576.3 | 54,869.2 | 3.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 380,369.5 | 100,029.0 | 3.80× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,219,960.0 | 846,240.0 | 3.81× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,709.0 | 974.8 | 3.81× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,125.8 | 558.6 | 3.81× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 243,500.0 | 63,940.0 | 3.81× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,084.0 | 1,071.3 | 3.81× faster |
| interp.unordered | 3 elements | 677.3 | 177.5 | 3.82× faster |
| squared length | 1,024 elements | 877.9 | 230.0 | 3.82× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 641.4 | 168.0 | 3.82× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 202,990.0 | 53,146.3 | 3.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,150.0 | 4,490.0 | 3.82× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,965.5 | 514.0 | 3.82× faster |
| distance | 1,024 elements | 1,861.7 | 486.8 | 3.82× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,094.8 | 7,868.3 | 3.82× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,849.1 | 1,266.7 | 3.83× faster |
| squared length | 128 values, stepped bool | 254.7 | 66.5 | 3.83× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,312.7 | 342.5 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,289.2 | 54,573.5 | 3.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,427.7 | 893.8 | 3.84× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,864.9 | 1,268.4 | 3.84× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 210,489.7 | 54,789.7 | 3.84× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,315.2 | 862.5 | 3.84× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 636.7 | 165.6 | 3.84× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,346.5 | 870.2 | 3.85× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 110,862.0 | 28,790.5 | 3.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,288.3 | 853.9 | 3.85× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,225.0 | 1,875.0 | 3.85× faster |
| Array protocol: iter | 1,024 int64 elements | 19,383.0 | 5,025.9 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 699.2 | 181.2 | 3.86× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 380,876.2 | 98,693.2 | 3.86× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,308.3 | 856.5 | 3.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,164.1 | 560.2 | 3.86× faster |
| Arguments: full dtype | 8 × 3, int64 | 670.5 | 173.5 | 3.86× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,986.0 | 771.9 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,524.2 | 2,461.3 | 3.87× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,994.7 | 773.7 | 3.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 799.9 | 3.88× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,679.8 | 948.0 | 3.88× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,889.5 | 1,002.0 | 3.88× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 406.5 | 3.89× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,406.5 | 876.0 | 3.89× faster |
| flatnonzero | 3 elements | 765.3 | 196.7 | 3.89× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,821.1 | 724.6 | 3.89× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 237,513.5 | 60,989.3 | 3.89× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,321.8 | 1,109.2 | 3.90× faster |
| stack | 1,024 elements | 1,872.0 | 480.1 | 3.90× faster |
| Output reuse: greater equal | 8 × 3, float64 | 380.5 | 97.5 | 3.90× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 75,615.0 | 19,370.0 | 3.90× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 7,225.0 | 1,850.0 | 3.91× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,719.0 | 440.0 | 3.91× faster |
| vecdot | 3 elements | 496.2 | 127.0 | 3.91× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,675.8 | 940.3 | 3.91× faster |
| Output reuse: equal | 8 × 3, float64 | 386.5 | 98.7 | 3.91× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,822.8 | 721.1 | 3.91× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,948.8 | 753.0 | 3.92× faster |
| array equal | 1,024 elements | 1,410.7 | 360.2 | 3.92× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,713.0 | 437.0 | 3.92× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,721.0 | 439.0 | 3.92× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,761.5 | 1,469.5 | 3.92× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,670.2 | 680.7 | 3.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 640.6 | 163.3 | 3.92× faster |
| Output reuse: not equal | 8 × 3, float64 | 384.5 | 98.0 | 3.92× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,868.3 | 985.0 | 3.93× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,148.8 | 292.5 | 3.93× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,338.0 | 5,938.0 | 3.93× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,357.7 | 854.0 | 3.93× faster |
| argmax | 1,024 elements | 1,219.2 | 310.0 | 3.93× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,700.0 | 1,700.0 | 3.94× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,984.0 | 5,069.6 | 3.94× faster |
| Output reuse: greater | 8 × 3, float64 | 381.5 | 96.8 | 3.94× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 644.5 | 163.3 | 3.95× faster |
| identity | 2 × 2 | 1,073.0 | 271.8 | 3.95× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 655.5 | 165.6 | 3.96× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,956.0 | 494.0 | 3.96× faster |
| Output reuse: less equal | 8 × 3, float64 | 384.2 | 97.0 | 3.96× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,892.5 | 981.7 | 3.96× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 760.2 | 191.5 | 3.97× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,875.8 | 975.5 | 3.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,783.5 | 952.2 | 3.97× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,728.0 | 434.0 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,766.4 | 694.5 | 3.98× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,968.0 | 494.0 | 3.98× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 885.0 | 222.0 | 3.99× faster |
| Output reuse: less | 8 × 3, float64 | 384.0 | 96.3 | 3.99× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 698.4 | 175.0 | 3.99× faster |
| integer operator.true divide | 3 elements, int64 | 587.5 | 147.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,742.6 | 2,437.1 | 4.00× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,971.0 | 493.0 | 4.00× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,932.0 | 983.2 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,599.9 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 200.0 | 4.00× faster |
| in-place add | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place subtract | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place multiply | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 399.9 | 4.00× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,921.7 | 980.2 | 4.00× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,366.2 | 839.7 | 4.01× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,231.3 | 3,047.7 | 4.01× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 572.5 | 142.2 | 4.02× faster |
| Arguments: take wrap | 8 × 3, float64 | 721.7 | 179.0 | 4.03× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 4,173.5 | 1,034.5 | 4.03× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,298.0 | 569.5 | 4.03× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,190.0 | 790.0 | 4.04× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,252,660.0 | 804,720.0 | 4.04× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,972.0 | 487.0 | 4.05× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 705.5 | 174.2 | 4.05× faster |
| Arguments: full like dtype | 8 × 3, int64 | 832.2 | 205.5 | 4.05× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 39,766.5 | 9,812.0 | 4.05× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,400.0 | 8,233.3 | 4.06× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,330.5 | 819.5 | 4.06× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,020.0 | 496.0 | 4.07× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,714.0 | 1,648.0 | 4.07× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,015.0 | 494.0 | 4.08× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,029.0 | 497.0 | 4.08× faster |
| interp | 3 elements | 679.8 | 166.5 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,205.3 | 784.3 | 4.09× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,595.0 | 390.0 | 4.09× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,968.7 | 970.3 | 4.09× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,509.7 | 368.5 | 4.10× faster |
| where | 3 elements | 525.7 | 128.2 | 4.10× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,099.9 | 1,000.0 | 4.10× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,050.0 | 500.0 | 4.10× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 781.2 | 190.5 | 4.10× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,031.0 | 495.0 | 4.10× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,807.2 | 8,960.0 | 4.11× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,846.0 | 692.5 | 4.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,295.7 | 558.6 | 4.11× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,450.0 | 5,937.5 | 4.12× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.6 | 4,166.7 | 4.12× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 33,400.0 | 8,100.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,225.3 | 297.0 | 4.13× faster |
| interp.unordered | 1,024 elements | 42,377.7 | 10,270.2 | 4.13× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,500.0 | 5,937.5 | 4.13× faster |
| Array protocol: repr | 1,024 int64 elements | 16,026.0 | 3,883.4 | 4.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,204.0 | 775.5 | 4.13× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,017.0 | 488.0 | 4.13× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 749.9 | 4.13× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,470.0 | 9,784.0 | 4.14× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,369.7 | 814.3 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,255.1 | 303.1 | 4.14× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 24,225.0 | 5,850.0 | 4.14× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 24,237.5 | 5,850.0 | 4.14× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,050.0 | 2,183.3 | 4.15× faster |
| Arguments: bincount minlength | 512 elements | 995.0 | 240.0 | 4.15× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,992.0 | 480.0 | 4.15× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,026.0 | 488.0 | 4.15× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,400.7 | 14,542.3 | 4.15× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,881.5 | 693.0 | 4.16× faster |
| around | 1,024 elements | 906.7 | 217.7 | 4.16× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,999.0 | 480.0 | 4.16× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| full like | 3 elements | 703.5 | 168.8 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,455.7 | 827.7 | 4.17× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,725.2 | 24,570.2 | 4.18× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 7,966.7 | 1,904.8 | 4.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,344.5 | 560.2 | 4.19× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,043.0 | 488.0 | 4.19× faster |
| searchsorted | 3 elements | 629.2 | 150.0 | 4.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,468.8 | 826.7 | 4.20× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,093.5 | 11,938.3 | 4.20× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,086.0 | 735.1 | 4.20× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,073.7 | 731.6 | 4.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,285.9 | 782.0 | 4.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,487.1 | 828.5 | 4.21× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,054.0 | 488.0 | 4.21× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,380.3 | 803.0 | 4.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,398.8 | 568.4 | 4.22× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,473.7 | 822.0 | 4.23× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 7,971.4 | 1,885.7 | 4.23× faster |
| full | 3 elements | 543.3 | 128.5 | 4.23× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,228.0 | 290.0 | 4.23× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 9,050.0 | 2,133.3 | 4.24× faster |
| rad2deg | 1,024 elements | 1,226.2 | 289.0 | 4.24× faster |
| cumsum | 1,024 elements | 4,311.7 | 1,016.3 | 4.24× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 600.0 | 4.25× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 17,166.7 | 4,033.4 | 4.26× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 519,980.0 | 122,160.0 | 4.26× faster |
| degrees | 1,024 elements | 1,231.3 | 289.2 | 4.26× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,696.5 | 633.3 | 4.26× faster |
| Arguments: full like shape | 8 × 3, float64 | 859.0 | 201.5 | 4.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 853.3 | 200.0 | 4.27× faster |
| Output reuse: argmax | 8 × 3, float64 | 606.2 | 142.0 | 4.27× faster |
| hypot | 1,024 elements | 3,053.8 | 715.1 | 4.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,290.2 | 770.3 | 4.27× faster |
| logical and: int64 / int scalar first | 576 elements | 1,233.7 | 288.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 349.9 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 349.9 | 4.29× faster |
| Output reuse: argmin | 8 × 3, float64 | 617.8 | 144.0 | 4.29× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,923.7 | 448.2 | 4.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,421.9 | 796.9 | 4.29× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,873.2 | 900.3 | 4.30× faster |
| meshgrid | two 32-element vectors | 7,108.0 | 1,649.3 | 4.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,421.9 | 793.7 | 4.31× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,207.7 | 742.7 | 4.32× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 211,680.8 | 49,013.5 | 4.32× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,023.8 | 700.0 | 4.32× faster |
| logical and: int64 / int scalar | 576 elements | 1,237.5 | 286.3 | 4.32× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 750.7 | 173.5 | 4.33× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,877.0 | 895.5 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 723.8 | 167.2 | 4.33× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,365.5 | 42,778.8 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 213,148.5 | 49,170.0 | 4.33× faster |
| repeat | 3 elements | 614.0 | 141.5 | 4.34× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,661.0 | 42,692.0 | 4.35× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,581.5 | 42,855.5 | 4.35× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 728.1 | 167.2 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| Arguments: ones like shape | 8 × 3, float64 | 876.0 | 200.5 | 4.37× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,924.0 | 440.2 | 4.37× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,080.0 | 4.37× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,739.6 | 397.9 | 4.37× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,127.3 | 1,172.7 | 4.37× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,619.2 | 827.8 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,994.5 | 42,719.7 | 4.38× faster |
| vecdot | 1,024 elements | 933.5 | 213.3 | 4.38× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,725.0 | 393.7 | 4.38× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,872.7 | 883.7 | 4.38× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 493.5 | 112.5 | 4.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,594.9 | 591.4 | 4.39× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,734.0 | 395.0 | 4.39× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,730.0 | 394.0 | 4.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,476.6 | 791.4 | 4.39× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 354,225.8 | 80,612.5 | 4.39× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 71,473.5 | 16,253.0 | 4.40× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,613.0 | 366.8 | 4.40× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,399.9 | 999.9 | 4.40× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 5,127.3 | 1,163.6 | 4.41× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,478.5 | 335.4 | 4.41× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,245.0 | 736.0 | 4.41× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 278,933.3 | 63,233.3 | 4.41× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,717.0 | 389.0 | 4.41× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,727.0 | 391.0 | 4.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,448.4 | 780.5 | 4.42× faster |
| integer divide | 1,024 elements, int64 | 1,736.8 | 392.3 | 4.43× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,511.7 | 567.2 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,347.8 | 23,089.0 | 4.43× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 241,900.0 | 54,566.7 | 4.43× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,951.3 | 890.5 | 4.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,622.3 | 590.6 | 4.44× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,645.0 | 370.0 | 4.45× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,892.2 | 875.0 | 4.45× faster |
| operator.matmul | 3 elements | 529.5 | 119.0 | 4.45× faster |
| integer true divide | 1,024 elements, int64 | 1,746.2 | 392.3 | 4.45× faster |
| Arguments: index range | 8 × 3, float64 | 1,279.2 | 287.0 | 4.46× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,294.5 | 738.5 | 4.46× faster |
| round | 1,024 elements | 830.3 | 185.9 | 4.47× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,349.2 | 974.0 | 4.47× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,779.5 | 398.5 | 4.47× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,369.5 | 978.0 | 4.47× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,839.0 | 22,976.0 | 4.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,608.5 | 1,029.5 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,652.0 | 592.2 | 4.48× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,762.5 | 616.7 | 4.48× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,231.8 | 22,819.7 | 4.48× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 390.0 | 4.49× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 77,575.0 | 17,266.5 | 4.49× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,754.2 | 612.5 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,906.2 | 868.4 | 4.50× faster |
| take | 3 elements | 626.5 | 139.2 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,772.8 | 393.5 | 4.51× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,421.9 | 537.5 | 4.51× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,668.5 | 22,750.5 | 4.51× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,624.5 | 22,736.0 | 4.51× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,364.7 | 46,287.3 | 4.52× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,038.1 | 671.4 | 4.52× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,827,580.0 | 845,860.0 | 4.53× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 474.3 | 104.7 | 4.53× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,790.2 | 395.2 | 4.53× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,523.0 | 9,595.0 | 4.54× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 37,458.5 | 8,258.0 | 4.54× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,787.7 | 394.0 | 4.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,540.6 | 779.7 | 4.54× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,261.8 | 718.2 | 4.54× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,685.0 | 1,028.7 | 4.55× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,420.0 | 1,190.0 | 4.55× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 268,948.3 | 59,020.5 | 4.56× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,787.5 | 22,544.5 | 4.56× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,324.5 | 728.5 | 4.56× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 475.7 | 104.3 | 4.56× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,542.6 | 557.0 | 4.56× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,342.5 | 294.0 | 4.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,591.0 | 567.2 | 4.57× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,002.0 | 438.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,199.9 | 700.0 | 4.57× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 300.0 | 65.6 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,366.3 | 955.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 349.9 | 4.57× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,806.5 | 2,800.5 | 4.57× faster |
| broadcast shapes | 1,024 elements | 864.5 | 189.0 | 4.57× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,314.5 | 724.2 | 4.58× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,858.8 | 9,788.7 | 4.58× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 18,285.0 | 3,988.5 | 4.58× faster |
| Arguments: ones dtype | 8 × 3, int64 | 671.8 | 146.5 | 4.59× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,932.0 | 857.5 | 4.59× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,391.8 | 303.1 | 4.59× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,364.0 | 732.5 | 4.59× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,223.0 | 8,758.0 | 4.59× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,566.0 | 558.6 | 4.59× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 19,537.5 | 4,250.0 | 4.60× faster |
| broadcast shapes | 3 elements | 872.5 | 189.7 | 4.60× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,378.7 | 952.0 | 4.60× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,006.0 | 436.0 | 4.60× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,065.3 | 45,000.5 | 4.60× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,672.0 | 797.7 | 4.60× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,743.0 | 378.5 | 4.61× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,744.7 | 45,055.3 | 4.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,686.3 | 799.0 | 4.61× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,932.0 | 851.8 | 4.62× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 212,122.2 | 45,949.5 | 4.62× faster |
| Output reuse: hypot | 8 × 3, float64 | 437.5 | 94.8 | 4.62× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,190.0 | 4.62× faster |
| Array method: mean | 1,024 elements | 1,654.3 | 357.7 | 4.62× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 270,100.0 | 58,366.6 | 4.63× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,712.2 | 801.7 | 4.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 19,712.5 | 4,250.0 | 4.64× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,276.0 | 706.0 | 4.64× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,211.3 | 260.8 | 4.64× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,704.2 | 794.2 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,215.6 | 473.4 | 4.68× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,149.1 | 1,100.0 | 4.68× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 829,640.0 | 177,060.0 | 4.69× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 443.0 | 94.5 | 4.69× faster |
| moveaxis | 1 × 3 | 1,701.5 | 362.2 | 4.70× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,213.4 | 257.7 | 4.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,540.8 | 327.0 | 4.71× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 298.4 | 63.3 | 4.72× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 737.9 | 156.3 | 4.72× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,180.7 | 1,096.5 | 4.72× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 723.3 | 153.0 | 4.73× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,971.2 | 839.5 | 4.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,421.1 | 718.8 | 4.76× faster |
| hstack | 1,024 elements | 1,526.2 | 320.4 | 4.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 446.2 | 93.5 | 4.77× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 270,200.0 | 56,600.0 | 4.77× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 103,083.5 | 21,578.0 | 4.78× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,892.5 | 605.0 | 4.78× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,870.0 | 5,820.0 | 4.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,660.2 | 555.5 | 4.79× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,743.5 | 364.0 | 4.79× faster |
| ptp | 1,024 elements | 1,742.5 | 363.8 | 4.79× faster |
| inner | 3 elements | 541.5 | 113.0 | 4.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,332.3 | 695.3 | 4.79× faster |
| moveaxis | 16 × 64 | 1,733.0 | 361.5 | 4.79× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 292.2 | 60.9 | 4.79× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,291,760.0 | 477,920.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,745.0 | 780.0 | 4.80× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,753.5 | 365.0 | 4.80× faster |
| Array protocol: contains | 1,024 int64 elements | 1,248.3 | 259.6 | 4.81× faster |
| ravel multi index | 1,024 elements | 3,721.3 | 773.5 | 4.81× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 10,230.5 | 2,126.5 | 4.81× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 214,666.7 | 44,566.7 | 4.82× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,467.7 | 304.6 | 4.82× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,767.1 | 366.7 | 4.82× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 386,766.3 | 80,226.5 | 4.82× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 466,620.0 | 96,760.0 | 4.82× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,962.5 | 4,962.5 | 4.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,357.3 | 695.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,325.8 | 688.0 | 4.83× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,950.0 | 4,950.0 | 4.84× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,663.5 | 343.8 | 4.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,890.0 | 390.0 | 4.85× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,190.0 | 6,430.0 | 4.85× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,205.0 | 660.5 | 4.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,699.9 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,527,520.0 | 725,960.0 | 4.86× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,320.0 | 683.0 | 4.86× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 23,712.5 | 4,875.0 | 4.86× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 446.7 | 91.7 | 4.87× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 23,737.5 | 4,875.0 | 4.87× faster |
| Array method: sum | 3 elements | 406.2 | 83.3 | 4.87× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,257.0 | 257.8 | 4.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 56,600.0 | 11,566.7 | 4.89× faster |
| 2D vector cross product | pre-existing rows | 345.8 | 70.6 | 4.90× faster |
| Output reuse: right shift | 8 × 3, int64 | 443.7 | 90.5 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,263.7 | 257.0 | 4.92× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 56,766.7 | 11,533.3 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,199.9 | 650.0 | 4.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,360.9 | 682.4 | 4.93× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,545,680.0 | 719,720.0 | 4.93× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,550.2 | 517.3 | 4.93× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 314,740.0 | 63,740.0 | 4.94× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,222.2 | 20,690.5 | 4.94× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,570.0 | 6,380.0 | 4.95× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 421,620.0 | 85,140.0 | 4.95× faster |
| Array method: any | 1,024 elements | 1,281.0 | 258.5 | 4.96× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 990,880.0 | 199,520.0 | 4.97× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,565.0 | 315.0 | 4.97× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 267,533.4 | 53,666.6 | 4.99× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,628.7 | 727.8 | 4.99× faster |
| stack | 3 elements | 1,391.8 | 279.1 | 4.99× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.2 | 90.3 | 4.99× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 292,966.7 | 58,700.0 | 4.99× faster |
| indices | 32 × 32 | 2,401.5 | 481.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 288,900.0 | 57,766.7 | 5.00× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 4,986.0 | 996.5 | 5.00× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,007.0 | 1,000.0 | 5.01× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,375.8 | 274.2 | 5.02× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 999.6 | 199.2 | 5.02× faster |
| Arguments: fromiter count | 512 Python integers | 7,280.0 | 1,450.0 | 5.02× faster |
| argsort | 3 elements, non-monotonic | 810.0 | 161.3 | 5.02× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 259,900.0 | 51,733.3 | 5.02× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,227.0 | 642.0 | 5.03× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,664.5 | 728.3 | 5.03× faster |
| around | 3 elements | 703.3 | 139.5 | 5.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,280.0 | 5,010.0 | 5.05× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 163,835.8 | 32,374.8 | 5.06× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,780.0 | 5,685.0 | 5.06× faster |
| broadcast to | 1,024 elements | 1,536.7 | 303.5 | 5.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,310.0 | 4,995.0 | 5.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 407.7 | 80.3 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,258.6 | 247.7 | 5.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,268.4 | 249.2 | 5.09× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,400.4 | 274.6 | 5.10× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 325,240.0 | 63,480.0 | 5.12× faster |
| argmin | 3 elements | 704.5 | 137.5 | 5.12× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,045.6 | 984.2 | 5.13× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 965,280.0 | 188,180.0 | 5.13× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 6,354.0 | 1,237.5 | 5.13× faster |
| take | 1,024 elements | 2,480.5 | 482.7 | 5.14× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 137,200.0 | 26,700.0 | 5.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,022.3 | 198.8 | 5.14× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,024.6 | 977.2 | 5.14× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,871.5 | 557.8 | 5.15× faster |
| broadcast to | 3 elements | 1,563.0 | 303.5 | 5.15× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 6,409.5 | 1,242.5 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,099.9 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 195,422.7 | 37,720.5 | 5.18× faster |
| argmax | 3 elements | 719.0 | 138.7 | 5.18× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 484,160.0 | 93,400.0 | 5.18× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 136,766.7 | 26,333.3 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,199.9 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 209,566.2 | 40,227.0 | 5.21× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,334.2 | 40,172.5 | 5.21× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,986.0 | 381.0 | 5.21× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,643.5 | 698.8 | 5.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,880.0 | 4,960.0 | 5.22× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,500.7 | 287.5 | 5.22× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 239,891.5 | 45,944.5 | 5.22× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,979,580.0 | 953,640.0 | 5.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,350.0 | 450.0 | 5.22× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,766.6 | 3,400.0 | 5.23× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 17,766.7 | 3,400.0 | 5.23× faster |
| sum | 1,024 elements | 1,114.1 | 213.1 | 5.23× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,866.7 | 3,800.0 | 5.23× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,035.0 | 580.0 | 5.23× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,910.0 | 4,950.0 | 5.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 400.0 | 5.25× faster |
| nonzero | 1,024 elements | 2,988.0 | 568.7 | 5.25× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 17,798.8 | 3,386.7 | 5.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,695.7 | 702.3 | 5.26× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,903.5 | 931.6 | 5.26× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,503.7 | 285.5 | 5.27× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,585.0 | 1,060.0 | 5.27× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,013.0 | 382.0 | 5.27× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,005.0 | 1,328.0 | 5.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 878.1 | 166.4 | 5.28× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 19,900.0 | 3,766.7 | 5.28× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 288,540.0 | 54,600.0 | 5.28× faster |
| amax | 1,024 elements | 998.5 | 188.9 | 5.29× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,351.2 | 1,012.5 | 5.29× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 242,025.5 | 45,792.3 | 5.29× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,908.8 | 928.1 | 5.29× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 214,134.3 | 40,481.0 | 5.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,713.3 | 2,592.2 | 5.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,730.9 | 2,592.2 | 5.30× faster |
| amin | 1,024 elements | 998.5 | 188.4 | 5.30× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,020.0 | 381.0 | 5.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,675.0 | 5,030.0 | 5.30× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,679.8 | 693.5 | 5.31× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,022.0 | 381.0 | 5.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,374.6 | 1,012.5 | 5.31× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 883.6 | 166.4 | 5.31× faster |
| fromiter | 1,024 elements | 14,008.5 | 2,637.8 | 5.31× faster |
| array | 1,024 elements | 21,013.5 | 3,947.4 | 5.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,348.0 | 253.0 | 5.33× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 4,871.9 | 914.0 | 5.33× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 243,512.3 | 45,677.0 | 5.33× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 6,611.5 | 1,240.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,599.9 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,599.9 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 150.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,333.3 | 1,750.0 | 5.33× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 849,060.0 | 159,120.0 | 5.34× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 214,599.2 | 40,210.0 | 5.34× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,666.7 | 6,866.7 | 5.34× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 203,451.5 | 38,084.0 | 5.34× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 9,350.0 | 1,750.0 | 5.34× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,066.7 | 12,733.3 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,839.1 | 2,588.3 | 5.35× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,849.6 | 2,589.8 | 5.35× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 244,304.0 | 45,670.7 | 5.35× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 68,066.7 | 12,700.0 | 5.36× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 36,633.3 | 6,833.3 | 5.36× faster |
| flatnonzero | 1,024 elements | 3,354.5 | 625.5 | 5.36× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 6,637.0 | 1,237.5 | 5.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,875.0 | 5,000.0 | 5.37× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,439.0 | 38,354.7 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,773.0 | 2,557.8 | 5.38× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,447,140.0 | 639,480.0 | 5.39× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,237.0 | 38,376.3 | 5.40× faster |
| zeros like | 1,024 elements | 915.7 | 169.5 | 5.40× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,521.3 | 38,572.8 | 5.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 908.2 | 168.0 | 5.41× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,300.0 | 38,426.0 | 5.42× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 287,100.0 | 52,960.0 | 5.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,028.9 | 557.8 | 5.43× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,867.0 | 343.7 | 5.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,060.0 | 4,980.0 | 5.43× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,023,140.0 | 188,280.0 | 5.43× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,612,600.0 | 480,320.0 | 5.44× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,404.5 | 36,284.8 | 5.44× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 4,866.7 | 893.0 | 5.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,639.5 | 666.4 | 5.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,012.5 | 2,563.3 | 5.47× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,240.0 | 4,980.0 | 5.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,324.0 | 38,262.0 | 5.47× faster |
| Output reuse: stack | 8 × 3, float64 | 1,576.7 | 288.0 | 5.47× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 472,070.5 | 86,090.3 | 5.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 211,867.7 | 38,628.3 | 5.48× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 200,069.3 | 36,448.3 | 5.49× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 211,431.7 | 38,516.5 | 5.49× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 5,024.6 | 914.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,199.9 | 400.0 | 5.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 920.7 | 167.2 | 5.51× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 10,195.0 | 1,850.0 | 5.51× faster |
| argwhere | 1,024 elements | 4,062.1 | 736.9 | 5.51× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,786,580.0 | 324,100.0 | 5.51× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,634.7 | 295.7 | 5.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,137.1 | 566.4 | 5.54× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,967.8 | 1,797.7 | 5.54× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 5,010.5 | 903.5 | 5.55× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,150.5 | 1,109.0 | 5.55× faster |
| interp | 1,024 elements | 4,826.8 | 868.7 | 5.56× faster |
| zeros like: dtype=int | 512 elements | 945.0 | 170.0 | 5.56× faster |
| zeros like: dtype=float | 512 elements | 945.0 | 170.0 | 5.56× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,317,100.0 | 954,400.0 | 5.57× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,028.0 | 364.0 | 5.57× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,700.0 | 305.0 | 5.57× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,893.2 | 519.0 | 5.57× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,021.0 | 362.5 | 5.58× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,353.5 | 1,139.0 | 5.58× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,072,820.0 | 192,240.0 | 5.58× faster |
| expand dims | 3 elements | 1,066.0 | 190.8 | 5.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,213.3 | 574.5 | 5.59× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,223.0 | 576.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,863.5 | 1,225.5 | 5.60× faster |
| Output reuse: var | 512 × 3, float64 | 13,355.3 | 2,379.0 | 5.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,189.1 | 568.0 | 5.61× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,199.5 | 569.7 | 5.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,365.2 | 2,556.2 | 5.62× faster |
| fabs | 1,024 elements | 1,564.2 | 278.3 | 5.62× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,995,300.0 | 532,760.0 | 5.62× faster |
| Output reuse: amax | 8 × 3, float64 | 1,253.2 | 222.7 | 5.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,350.8 | 2,550.0 | 5.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,330.9 | 2,543.4 | 5.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,338.7 | 2,543.8 | 5.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,208.2 | 567.5 | 5.65× faster |
| Arguments: split axis | 512 × 3, float64 | 3,880.0 | 685.0 | 5.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,414.5 | 602.8 | 5.66× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,227.0 | 2,507.4 | 5.67× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 225,396.2 | 39,713.0 | 5.68× faster |
| expand dims | 1,024 elements | 1,070.3 | 188.2 | 5.69× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 226,901.0 | 39,871.3 | 5.69× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 4,852.6 | 852.6 | 5.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 1,000.0 | 5.70× faster |
| Output reuse: std | 512 × 3, float64 | 13,900.7 | 2,435.7 | 5.71× faster |
| split | 1,024 elements | 4,372.0 | 765.8 | 5.71× faster |
| Arguments: split axis | 8 × 3, float64 | 3,843.0 | 672.0 | 5.72× faster |
| unique: return index | 512 elements | 13,310.0 | 2,325.0 | 5.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,350.0 | 585.2 | 5.72× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,890.0 | 330.0 | 5.73× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 4,863.2 | 849.1 | 5.73× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,520.0 | 440.0 | 5.73× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,487.3 | 783.3 | 5.73× faster |
| Output reuse: stack | 512 × 3, float64 | 4,439.5 | 774.3 | 5.73× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,156,000.0 | 201,440.0 | 5.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 894.1 | 155.5 | 5.75× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,937.7 | 1,205.0 | 5.76× faster |
| Output reuse: amin | 8 × 3, float64 | 1,260.5 | 218.8 | 5.76× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 494,810.0 | 85,734.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| array split | 1,024 elements | 3,988.0 | 690.0 | 5.78× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,089.5 | 33,566.0 | 5.78× faster |
| 3D vector dot product | pre-existing rows | 414.8 | 71.7 | 5.79× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,871.5 | 496.0 | 5.79× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 230,902.8 | 39,882.5 | 5.79× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,271.5 | 33,678.0 | 5.80× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 230,380.8 | 39,728.0 | 5.80× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,454.2 | 1,112.5 | 5.80× faster |
| meshgrid | two 3-element vectors | 6,521.0 | 1,123.2 | 5.81× faster |
| dot | 3 elements | 414.4 | 71.4 | 5.81× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 30,825.0 | 5,302.0 | 5.81× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 300.0 | 5.83× faster |
| round | 3 elements | 625.2 | 107.2 | 5.83× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,008.3 | 858.3 | 5.83× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,225.0 | 1,237.5 | 5.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,646.9 | 2,507.8 | 5.84× faster |
| array split | 3 elements | 3,365.3 | 575.5 | 5.85× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 7,237.5 | 1,237.5 | 5.85× faster |
| 2D vector dot product | pre-existing rows | 411.0 | 70.2 | 5.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 914.8 | 156.3 | 5.85× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 31,077.5 | 5,304.0 | 5.86× faster |
| Array method: mean | 3 elements | 1,419.0 | 241.5 | 5.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,947.7 | 1,010.9 | 5.88× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 5,008.3 | 850.0 | 5.89× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 451.6 | 76.6 | 5.90× faster |
| mean: empty rows | 576 elements | 4,090.0 | 693.3 | 5.90× faster |
| split | 3 elements | 3,836.8 | 650.3 | 5.90× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 312,166.7 | 52,866.7 | 5.90× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 453.1 | 76.6 | 5.92× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,555.0 | 600.0 | 5.93× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,753,940.0 | 463,880.0 | 5.94× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,501.8 | 1,094.0 | 5.94× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,037,060.0 | 510,640.0 | 5.95× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,335.5 | 2,746.0 | 5.95× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 455.5 | 76.6 | 5.95× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,303.0 | 2,739.0 | 5.95× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 257,766.7 | 43,233.4 | 5.96× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 10,180.0 | 1,700.0 | 5.99× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 99,834.0 | 16,655.5 | 5.99× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,478.2 | 413.3 | 6.00× faster |
| in-place bitwise or | 3 elements | 599.9 | 100.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,020.0 | 170.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| zeros like: dtype=int | 8 elements | 780.0 | 130.0 | 6.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| in-place subtract | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place floor divide | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,444.5 | 1,073.0 | 6.01× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,512.0 | 583.8 | 6.02× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 259,933.3 | 43,200.0 | 6.02× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,769.0 | 294.0 | 6.02× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 451.6 | 75.0 | 6.02× faster |
| Arguments: var correction | 512 × 3, float64 | 13,555.0 | 2,250.0 | 6.02× faster |
| nansum | 1,024 elements, finite/NaN | 4,545.5 | 754.5 | 6.02× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,099.5 | 182.5 | 6.02× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,680.0 | 2,270.0 | 6.03× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,148.2 | 3,010.0 | 6.03× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 453.1 | 75.0 | 6.04× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 453.1 | 75.0 | 6.04× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,928.5 | 2,466.7 | 6.05× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 180.0 | 6.06× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,960.7 | 1,644.3 | 6.06× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 3,070,440.0 | 506,800.0 | 6.06× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,042.6 | 171.9 | 6.07× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 130.0 | 6.08× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,761.8 | 289.3 | 6.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 300.0 | 6.10× faster |
| searchsorted | 1,024 elements | 9,712.8 | 1,588.5 | 6.11× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,605.0 | 2,225.0 | 6.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,413.7 | 558.0 | 6.12× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,170,480.0 | 191,200.0 | 6.12× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,377,840.0 | 225,060.0 | 6.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,085.0 | 2,300.0 | 6.12× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,250.0 | 2,320.0 | 6.14× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 140.0 | 6.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,255.5 | 203.9 | 6.16× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 300.0 | 6.17× faster |
| Arguments: std correction | 512 × 3, float64 | 14,190.0 | 2,300.0 | 6.17× faster |
| deg2rad | 1,024 elements | 1,219.0 | 196.9 | 6.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,375.2 | 7,145.2 | 6.21× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 3,125,060.0 | 502,220.0 | 6.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,190.6 | 512.5 | 6.23× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,370.0 | 380.0 | 6.24× faster |
| radians | 1,024 elements | 1,226.3 | 196.5 | 6.24× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 322,333.3 | 51,633.3 | 6.24× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,837.0 | 1,095.0 | 6.24× faster |
| argmin | 1,024 elements | 1,245.0 | 199.3 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 8,711.5 | 1,392.0 | 6.26× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,671.5 | 29,709.0 | 6.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,481.3 | 553.9 | 6.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,780.0 | 2,510.0 | 6.29× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,395.0 | 540.0 | 6.29× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,011.7 | 160.5 | 6.30× faster |
| random.randint | 1,024 elements | 8,108.3 | 1,283.0 | 6.32× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 464.8 | 73.5 | 6.32× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,297,560.0 | 363,220.0 | 6.33× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,341.3 | 212.0 | 6.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,215.0 | 350.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 846.0 | 133.5 | 6.34× faster |
| isneginf | 1,024 elements | 1,342.2 | 211.8 | 6.34× faster |
| cumsum | 3 elements | 906.8 | 143.0 | 6.34× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,700,380.0 | 425,740.0 | 6.34× faster |
| bincount | 1,024 elements | 1,573.3 | 247.5 | 6.36× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,690.0 | 580.0 | 6.36× faster |
| Arguments: interp period | 8 elements | 6,094.0 | 956.5 | 6.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 800.0 | 6.38× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 468.8 | 73.5 | 6.38× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,913.2 | 926.5 | 6.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,300.0 | 360.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,370.0 | 370.0 | 6.41× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,880.5 | 29,473.5 | 6.41× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,150,840.0 | 179,080.0 | 6.43× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 190,058.2 | 29,547.5 | 6.43× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,769.0 | 1,047.5 | 6.46× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,233.7 | 961.8 | 6.48× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,760.0 | 580.0 | 6.48× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 410.0 | 6.51× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 192,621.5 | 29,500.8 | 6.53× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 35,914.0 | 5,465.5 | 6.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 700.0 | 6.57× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,990.9 | 1,063.6 | 6.57× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,957.2 | 904.2 | 6.59× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,066.0 | 5,467.5 | 6.60× faster |
| ones like | 3 elements | 848.0 | 128.5 | 6.60× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,597.0 | 29,634.5 | 6.60× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,723.5 | 29,772.5 | 6.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,642.7 | 29,580.3 | 6.61× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,970.0 | 600.0 | 6.62× faster |
| linspace: dtype=bool | 512 samples | 3,905.0 | 590.0 | 6.62× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 197,671.5 | 29,758.0 | 6.64× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 18,844.0 | 2,835.5 | 6.65× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 18,870.0 | 2,836.5 | 6.65× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,808,440.0 | 722,660.0 | 6.65× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,129.8 | 169.5 | 6.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 375.0 | 56.3 | 6.67× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,895.0 | 29,532.7 | 6.67× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,549.7 | 382.0 | 6.67× faster |
| linspace: dtype=int64 | 512 samples | 4,240.0 | 635.0 | 6.68× faster |
| Output reuse: round | 8 × 3, float64 | 589.8 | 88.3 | 6.68× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,720.3 | 24,183.0 | 6.69× faster |
| diagflat | 32 elements | 2,777.7 | 415.2 | 6.69× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,710.0 | 29,391.2 | 6.69× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 376.6 | 56.3 | 6.69× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 283,900.0 | 42,400.0 | 6.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,699.9 | 700.0 | 6.71× faster |
| Arguments: take clip | 512 × 3, float64 | 3,760.0 | 560.0 | 6.71× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,420.3 | 29,400.8 | 6.71× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,230.0 | 1,220.0 | 6.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 199,193.2 | 29,513.7 | 6.75× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,430,600.0 | 359,420.0 | 6.76× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,999,200.0 | 443,200.0 | 6.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,212.1 | 473.4 | 6.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 330.0 | 6.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,582.8 | 527.0 | 6.80× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 382.8 | 56.3 | 6.81× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,592.0 | 1,991.5 | 6.83× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 929,660.0 | 136,160.0 | 6.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 600.0 | 6.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,340.0 | 1,220.0 | 6.84× faster |
| ones | 3 elements | 592.1 | 86.5 | 6.85× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 6,845.5 | 1,000.0 | 6.85× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,485.0 | 799.2 | 6.86× faster |
| outer | 3 elements | 1,234.3 | 178.7 | 6.90× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 272,933.3 | 39,500.0 | 6.91× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,512.8 | 797.7 | 6.91× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 442,166.5 | 63,966.7 | 6.91× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,031,080.0 | 724,040.0 | 6.95× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 444,910.0 | 64,009.7 | 6.95× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,047,600.0 | 1,011,900.0 | 6.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,300.0 | 330.0 | 6.97× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,547.0 | 221.5 | 6.98× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| isneginf | 3 elements | 935.8 | 133.5 | 7.01× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,190.0 | 740.0 | 7.01× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,701.0 | 1,095.5 | 7.03× faster |
| Output reuse: sum | 8 × 3, float64 | 1,182.7 | 168.3 | 7.03× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 6,573.0 | 933.5 | 7.04× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,510,860.0 | 1,066,380.0 | 7.04× faster |
| Output reuse: radians | 512 × 3, float64 | 1,629.5 | 231.2 | 7.05× faster |
| mean | 1,024 elements | 1,891.2 | 268.0 | 7.06× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 963,840.0 | 136,580.0 | 7.06× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,265.0 | 1,879.6 | 7.06× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 979,940.0 | 138,600.0 | 7.07× faster |
| random.uniform | 3 elements | 1,237.8 | 174.7 | 7.08× faster |
| any | 3 elements | 1,230.0 | 172.8 | 7.12× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 190,190.7 | 26,627.0 | 7.14× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 671,678.3 | 94,006.0 | 7.15× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,535.0 | 774.5 | 7.15× faster |
| unique: return index | 8 elements | 2,935.0 | 410.0 | 7.16× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 567.2 | 79.0 | 7.18× faster |
| hstack | 3 elements | 1,005.6 | 140.0 | 7.18× faster |
| Output reuse: prod | 8 × 3, float64 | 1,117.7 | 155.3 | 7.20× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 293,700.0 | 40,733.3 | 7.21× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 410,048.5 | 56,869.0 | 7.21× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 191,673.0 | 26,567.8 | 7.21× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,590.8 | 773.8 | 7.23× faster |
| squared length | 3 elements | 448.1 | 62.0 | 7.23× faster |
| 3D vector squared length | pre-existing rows | 448.6 | 61.9 | 7.24× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 412,730.7 | 56,954.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 312,200.0 | 43,033.3 | 7.25× faster |
| Arguments: index memoryview | 8 × 3, float64 | 932.2 | 128.5 | 7.25× faster |
| interp.periodic | 3 elements | 5,901.8 | 812.0 | 7.27× faster |
| Output reuse: logical and | 8 × 3, float64 | 910.7 | 125.2 | 7.27× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 390.0 | 7.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 700.0 | 7.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 699.9 | 7.29× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,257.3 | 172.5 | 7.29× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 6,816.0 | 935.0 | 7.29× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,015.3 | 28,669.2 | 7.29× faster |
| clip | 3 elements | 1,229.1 | 168.5 | 7.29× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,850.3 | 253.2 | 7.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,575.0 | 489.1 | 7.31× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,609.2 | 28,588.7 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| tile | 1,024 elements | 2,293.5 | 312.5 | 7.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,609.0 | 354.7 | 7.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,807.8 | 4,026.7 | 7.40× faster |
| prod | 3 elements | 934.7 | 126.3 | 7.40× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,162.5 | 1,237.5 | 7.40× faster |
| 2D vector squared length | pre-existing rows | 448.0 | 60.5 | 7.41× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 230,400.0 | 31,033.3 | 7.42× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 49,122.3 | 6,585.2 | 7.46× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 636,965.7 | 85,271.5 | 7.47× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 300,237.3 | 40,036.3 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,112.5 | 1,212.5 | 7.52× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,114.0 | 148.0 | 7.53× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 403,902.8 | 53,349.2 | 7.57× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 762,225.0 | 100,615.5 | 7.58× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,110.7 | 28,380.5 | 7.58× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 921.3 | 121.0 | 7.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 407,101.7 | 53,431.5 | 7.62× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,325.7 | 174.0 | 7.62× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,600.0 | 7.62× faster |
| cumprod | 3 elements | 854.6 | 111.2 | 7.69× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,080.5 | 140.5 | 7.69× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,308.5 | 169.8 | 7.71× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 693,932.5 | 89,746.5 | 7.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 467,500.0 | 60,260.0 | 7.76× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,231,080.0 | 158,540.0 | 7.77× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 6,590.5 | 848.5 | 7.77× faster |
| zeros like | 3 elements | 730.5 | 94.0 | 7.77× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,090.0 | 140.0 | 7.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,540.0 | 2,760.0 | 7.80× faster |
| ptp | 3 elements | 1,516.3 | 194.3 | 7.81× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,841.3 | 235.0 | 7.84× faster |
| diagflat | 3 elements | 2,481.2 | 315.8 | 7.86× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 256,660.0 | 32,620.0 | 7.87× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 280,070.3 | 35,590.7 | 7.87× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 6,797.0 | 863.5 | 7.87× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,097.7 | 139.2 | 7.88× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 256,340.0 | 32,480.0 | 7.89× faster |
| var | 1,024 elements | 5,836.0 | 738.3 | 7.91× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 257,740.0 | 32,600.0 | 7.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,650.0 | 1,600.0 | 7.91× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,700.0 | 340.0 | 7.94× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 257,240.0 | 32,280.0 | 7.97× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| linspace: dtype=int64 | 8 samples | 3,360.0 | 420.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,720.0 | 340.0 | 8.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,258.2 | 157.2 | 8.00× faster |
| isposinf | 1,024 elements | 1,707.3 | 212.7 | 8.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,050.0 | 380.0 | 8.03× faster |
| indices | 2 × 2 | 1,633.7 | 203.3 | 8.04× faster |
| Arguments: unique options | 512 elements | 21,005.0 | 2,600.0 | 8.08× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,970.0 | 490.0 | 8.10× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 946,500.0 | 116,560.0 | 8.12× faster |
| std | 1,024 elements | 6,239.5 | 767.0 | 8.13× faster |
| Output reuse: logical xor | 8 × 3, float64 | 905.3 | 110.8 | 8.17× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,369.5 | 289.2 | 8.19× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,395.0 | 170.0 | 8.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 449.9 | 8.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,044.8 | 22,711.0 | 8.28× faster |
| Output reuse: logical or | 8 × 3, float64 | 957.3 | 115.5 | 8.29× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,689.0 | 22,638.5 | 8.29× faster |
| Array method: all | 3 elements | 667.4 | 80.5 | 8.29× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 500,400.0 | 60,320.0 | 8.30× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,250.0 | 150.0 | 8.33× faster |
| Output reuse: any | 8 × 3, float64 | 1,178.5 | 141.0 | 8.36× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,294.5 | 272.5 | 8.42× faster |
| Output reuse: take | 8 × 3, float64 | 999.8 | 118.0 | 8.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.1 | 800.0 | 8.50× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 73,190.0 | 8,578.0 | 8.53× faster |
| Output reuse: all | 8 × 3, float64 | 1,189.8 | 139.2 | 8.54× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 275.0 | 8.55× faster |
| amin | 3 elements | 875.6 | 102.4 | 8.55× faster |
| amax | 3 elements | 874.3 | 102.0 | 8.58× faster |
| sum | 128 values, packed bool | 1,310.0 | 152.7 | 8.58× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 368,894.5 | 42,966.5 | 8.59× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 369,215.7 | 42,946.3 | 8.60× faster |
| linspace: endpoint=False | 512 samples | 3,010.0 | 350.0 | 8.60× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,182.5 | 4,430.5 | 8.62× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 78,231.0 | 9,073.0 | 8.62× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,755.0 | 550.0 | 8.65× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 40,503.5 | 4,662.0 | 8.69× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,898.0 | 332.7 | 8.71× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 38,133.4 | 4,366.7 | 8.73× faster |
| isposinf | 3 elements | 1,157.5 | 132.5 | 8.74× faster |
| linspace: retstep=True | 512 samples | 3,240.0 | 370.0 | 8.76× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,668.7 | 190.0 | 8.78× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 39,500.0 | 4,433.3 | 8.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.1 | 750.0 | 8.93× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 52,088.8 | 5,818.3 | 8.95× faster |
| linspace: dtype=bool | 8 samples | 3,135.0 | 350.0 | 8.96× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,450.0 | 1,500.0 | 8.97× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,605.5 | 179.0 | 8.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 29,950.0 | 3,321.0 | 9.02× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 750.0 | 9.07× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,076.3 | 118.5 | 9.08× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,169.0 | 20,379.8 | 9.09× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 680,685.7 | 74,774.5 | 9.10× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,672.3 | 1,171.2 | 9.11× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,952.0 | 213.5 | 9.14× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,020.3 | 20,521.0 | 9.16× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,909.3 | 20,687.5 | 9.18× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,257.3 | 20,368.2 | 9.19× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 187,392.2 | 20,347.7 | 9.21× faster |
| squared length | 16,384 values, stepped bool | 5,087.8 | 552.0 | 9.22× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,880.7 | 20,383.0 | 9.22× faster |
| sum | 3 elements | 898.8 | 97.0 | 9.27× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,943.0 | 209.5 | 9.27× faster |
| Output reuse: take | 512 × 3, float64 | 3,455.7 | 372.0 | 9.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,734.4 | 185.9 | 9.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,744.5 | 185.9 | 9.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 500.0 | 9.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 500.0 | 9.40× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,343.7 | 142.5 | 9.43× faster |
| linspace: endpoint=False | 8 samples | 2,560.0 | 270.0 | 9.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| roll | 1,024 elements | 4,016.5 | 421.0 | 9.54× faster |
| 3D vector squared distance | pre-existing rows | 718.8 | 75.2 | 9.56× faster |
| linspace: retstep=True | 8 samples | 2,775.0 | 290.0 | 9.57× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,142.2 | 119.3 | 9.58× faster |
| squared distance | 3 elements | 722.1 | 75.3 | 9.59× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 196,453.8 | 20,464.7 | 9.60× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,569,260.0 | 162,940.0 | 9.63× faster |
| linspace | 1,024 elements | 3,396.2 | 351.8 | 9.65× faster |
| any | 1,024 elements | 1,693.5 | 175.0 | 9.68× faster |
| linspace: dtype=float64 | 512 samples | 3,440.0 | 355.0 | 9.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.1 | 700.0 | 9.71× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 229,033.3 | 23,533.3 | 9.73× faster |
| distance | 3 elements | 1,129.3 | 116.0 | 9.73× faster |
| 2D vector squared distance | pre-existing rows | 707.6 | 72.3 | 9.79× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 240.0 | 9.79× faster |
| Output reuse: any | 512 × 3, float64 | 4,333.0 | 442.0 | 9.80× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 234,000.0 | 23,733.3 | 9.86× faster |
| Output reuse: clip | 8 × 3, float64 | 1,270.3 | 128.8 | 9.87× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 281,364.2 | 28,449.5 | 9.89× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,067.3 | 208.0 | 9.94× faster |
| 3D vector distance | pre-existing rows | 1,137.0 | 114.0 | 9.98× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,625,860.0 | 162,960.0 | 9.98× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,400.0 | 340.0 | 10.00× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,910.0 | 390.0 | 10.03× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,835.0 | 1,280.0 | 10.03× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,793.2 | 177.8 | 10.09× faster |
| 2D vector distance | pre-existing rows | 1,141.6 | 113.0 | 10.11× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 327,993.5 | 32,405.5 | 10.12× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 326,588.5 | 32,253.0 | 10.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.1 | 700.0 | 10.14× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,649,020.0 | 259,040.0 | 10.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,545.0 | 1,220.0 | 10.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,199.9 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,199.9 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.1 | 700.0 | 10.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,575.0 | 1,220.0 | 10.31× faster |
| all | 3 elements | 1,089.9 | 105.6 | 10.32× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,408.2 | 32,681.3 | 10.32× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,951,720.0 | 285,380.0 | 10.34× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 339,120.0 | 32,785.0 | 10.34× faster |
| 3D vector length (norm) | pre-existing rows | 813.5 | 77.9 | 10.44× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 8,923.7 | 853.8 | 10.45× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,717.2 | 164.1 | 10.47× faster |
| linalg.norm | 3 elements | 813.4 | 77.6 | 10.48× faster |
| Output reuse: all | 512 × 3, float64 | 4,646.2 | 439.7 | 10.57× faster |
| random.randint | 3 elements | 2,473.8 | 233.5 | 10.59× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,784.7 | 167.5 | 10.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| Output reuse: isneginf | 8 × 3, float64 | 868.5 | 81.3 | 10.69× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 240,566.7 | 22,466.7 | 10.71× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,776.3 | 165.8 | 10.72× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,775.8 | 165.3 | 10.75× faster |
| 2D vector length (norm) | pre-existing rows | 818.2 | 76.1 | 10.75× faster |
| determinant | 3 × 3 | 1,467.5 | 136.0 | 10.79× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 250.0 | 10.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,100.0 | 750.0 | 10.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,499.9 | 600.0 | 10.83× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,735.5 | 159.0 | 10.92× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,109.5 | 193.0 | 10.93× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 272,233.3 | 24,800.0 | 10.98× faster |
| linalg.det | 3 × 3 | 1,491.8 | 135.9 | 10.98× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 426,859.3 | 38,704.0 | 11.03× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 265,633.3 | 24,066.7 | 11.04× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,546,620.0 | 321,320.0 | 11.04× faster |
| mean | 3 elements | 1,667.8 | 150.7 | 11.06× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 243,200.0 | 21,833.3 | 11.14× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,392.3 | 123.8 | 11.25× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,592.3 | 141.0 | 11.29× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,478.0 | 1,104.5 | 11.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| linspace: dtype=float64 | 8 samples | 2,965.0 | 260.0 | 11.40× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,192.5 | 191.0 | 11.48× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 13,385.0 | 1,160.0 | 11.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,062.2 | 432.8 | 11.70× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,950.0 | 420.5 | 11.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 500.0 | 11.80× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,238.2 | 945.0 | 11.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,381.6 | 199.2 | 11.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,943.4 | 162.1 | 11.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,599.9 | 300.0 | 12.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,680.0 | 140.0 | 12.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,396.5 | 198.8 | 12.05× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,410.0 | 1,110.0 | 12.08× faster |
| Arguments: size axis | 512 × 3, float64 | 1,450.0 | 120.0 | 12.08× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,390.0 | 280.0 | 12.11× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 15,742.0 | 1,293.3 | 12.17× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,880,180.0 | 235,120.0 | 12.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 300.0 | 12.33× faster |
| tile | 3 elements | 1,748.0 | 141.5 | 12.35× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 6,432,680.0 | 520,560.0 | 12.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,018.0 | 163.3 | 12.36× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,908.5 | 231.5 | 12.56× faster |
| argwhere | 3 elements | 1,408.6 | 112.1 | 12.57× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,665.0 | 2,120.0 | 12.58× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,269.9 | 179.3 | 12.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,799.9 | 300.0 | 12.67× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,350.0 | 500.0 | 12.70× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,720.0 | 2,100.0 | 12.72× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,124.0 | 166.2 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,399.9 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,213.7 | 171.9 | 12.88× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 8,781.5 | 681.2 | 12.89× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 8,831.5 | 684.8 | 12.90× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,274,180.0 | 330,000.0 | 12.95× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,256,880.0 | 328,380.0 | 12.96× faster |
| Arguments: size axis | 8 × 3, float64 | 1,425.8 | 109.0 | 13.08× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,165,180.0 | 318,180.0 | 13.09× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,960.0 | 910.0 | 13.14× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,110.0 | 2,060.0 | 13.16× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,093.8 | 83.0 | 13.18× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,891.2 | 143.3 | 13.20× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 207,270.0 | 15,673.7 | 13.22× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,165.0 | 2,050.0 | 13.25× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,113,500.0 | 159,000.0 | 13.29× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,020.0 | 150.0 | 13.47× faster |
| Output reuse: mean | 8 × 3, float64 | 2,267.0 | 168.2 | 13.47× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,879.8 | 213.5 | 13.49× faster |
| unique: return counts | 8 elements | 5,025.0 | 370.0 | 13.58× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 107,837.7 | 7,930.3 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,799.9 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,899.9 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,899.9 | 500.0 | 13.80× faster |
| normalize | 3 elements | 1,283.7 | 92.5 | 13.88× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 761,260.0 | 54,640.0 | 13.93× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 22,224.8 | 1,584.0 | 14.03× faster |
| nanmax | 3 elements, finite/NaN | 1,758.3 | 124.5 | 14.12× faster |
| nanmin | 3 elements, finite/NaN | 1,756.7 | 123.5 | 14.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,447.7 | 171.9 | 14.24× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,850.0 | 620.0 | 14.27× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 294,077.0 | 20,522.0 | 14.33× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,800.0 | 400.0 | 14.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,800.0 | 400.0 | 14.50× faster |
| Output reuse: var | 8 × 3, float64 | 5,405.5 | 372.3 | 14.52× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 7,980,720.0 | 549,340.0 | 14.53× faster |
| 3D vector normalization | pre-existing rows | 1,344.9 | 92.5 | 14.54× faster |
| roll | 3 elements | 3,715.5 | 255.3 | 14.56× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,637,740.0 | 317,820.0 | 14.59× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 54,966.0 | 3,721.8 | 14.77× faster |
| 2D vector normalization | pre-existing rows | 1,339.7 | 90.4 | 14.82× faster |
| linspace | 3 elements | 2,626.3 | 174.6 | 15.04× faster |
| random.seed | seed value | 1,445.5 | 96.0 | 15.06× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,630.0 | 1,960.0 | 15.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 30,526.7 | 1,988.7 | 15.35× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,350.3 | 476.3 | 15.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,895.0 | 1,600.0 | 15.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| Output reuse: std | 8 × 3, float64 | 5,811.0 | 368.5 | 15.77× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,080.0 | 1,590.0 | 15.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,578.9 | 162.5 | 15.87× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,350.0 | 400.0 | 15.88× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,330.0 | 1,910.0 | 15.88× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 27,307.7 | 1,702.0 | 16.04× faster |
| Array protocol: contains | 3 int64 elements | 968.7 | 59.6 | 16.25× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 26,474.5 | 1,622.8 | 16.31× faster |
| coplanar: integer points | 576 elements | 18,713.0 | 1,146.0 | 16.33× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,733.5 | 167.3 | 16.34× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,600.0 | 400.0 | 16.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,570.0 | 1,545.0 | 16.55× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,460.0 | 450.0 | 16.58× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 27,255.5 | 1,642.5 | 16.59× faster |
| Arguments: unique equal nan | 8 elements | 4,771.0 | 287.0 | 16.62× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,800.0 | 1,550.0 | 16.65× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,285.0 | 1,960.0 | 16.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,680.0 | 1,920.0 | 17.54× faster |
| linspace: subnormal scalar endpoints | 8 samples | 3,285.0 | 180.0 | 18.25× faster |
| nansum | 3 elements, finite/NaN | 2,379.5 | 128.8 | 18.48× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,570.5 | 299.0 | 18.63× faster |
| Arguments: unique options | 8 elements | 8,472.2 | 449.5 | 18.85× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,066.5 | 209.2 | 19.43× faster |
| Arguments: var correction | 8 × 3, float64 | 5,520.3 | 282.5 | 19.54× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 39,835.0 | 1,953.3 | 20.39× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,052.5 | 196.3 | 20.65× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,737.5 | 1,940.7 | 20.99× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,683.8 | 1,906.0 | 21.35× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 18,420.0 | 860.0 | 21.42× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,519.5 | 117.5 | 21.44× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,046.3 | 1,903.2 | 21.57× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 36,389.2 | 1,679.3 | 21.67× faster |
| sum | 16,384 values, packed bool | 5,997.0 | 275.5 | 21.77× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,469.3 | 247.0 | 22.14× faster |
| unique: return counts | 512 elements | 7,430.0 | 335.0 | 22.18× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,904.0 | 265.5 | 22.24× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,817.5 | 258.5 | 22.50× faster |
| Arguments: isclose atol | 8 × 3, float64 | 8,327.5 | 368.7 | 22.58× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,135.0 | 799.7 | 22.68× faster |
| Arguments: std correction | 8 × 3, float64 | 5,884.2 | 258.8 | 22.74× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 8,358.0 | 361.0 | 23.15× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,279.3 | 442.5 | 25.49× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,368.7 | 916.0 | 26.60× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 1,066,740.0 | 36,580.0 | 29.16× faster |
| unique | 3 elements | 4,999.9 | 166.3 | 30.07× faster |
| unique | 1,024 elements | 12,526.5 | 415.1 | 30.17× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 366,680.0 | 12,120.0 | 30.25× faster |
| Arguments: allclose atol | 8 × 3, float64 | 9,566.3 | 307.0 | 31.16× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 9,521.5 | 299.5 | 31.79× faster |
| isclose | 3 elements | 8,327.5 | 250.5 | 33.24× faster |
| std | 3 elements | 5,334.5 | 160.0 | 33.34× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,704.0 | 528.0 | 33.53× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,275.0 | 5,370.0 | 34.87× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 9,353.5 | 263.5 | 35.50× faster |
| unique: axis=0, return counts | 512 × 2 | 137,100.0 | 3,680.0 | 37.26× faster |
| unique: axis=0, return index | 8 × 2 | 14,595.0 | 390.0 | 37.42× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,360.0 | 540.0 | 37.70× faster |
| unique: axis=0, return counts | 8 × 2 | 16,615.0 | 440.0 | 37.76× faster |
| var | 3 elements | 4,986.7 | 130.0 | 38.36× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,075.0 | 3,955.0 | 38.96× faster |
| unique: axis=0, return index | 512 × 2 | 146,025.0 | 3,630.0 | 40.23× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 67,470.8 | 1,495.0 | 45.13× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 10,554.5 | 218.5 | 48.30× faster |
| allclose | 3 elements | 9,455.0 | 180.0 | 52.53× faster |
| 3D vector cross product | pre-existing rows | 10,021.0 | 96.8 | 103.56× faster |
| cross | 3 elements | 10,149.0 | 97.2 | 104.44× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,196.2 | 194.5 | 114.12× faster |
| Array protocol: repr | 3 int64 elements | 11,390.0 | 86.5 | 131.72× faster |
| coplanar | 4 points | 12,703.5 | 66.5 | 191.03× faster |
| coplanar | 1,024 points | 801,651.0 | 991.5 | 808.52× faster |
| get vector math | Python setting | — | 54.7 | — |
| set vector math | Python setting | — | 52.8 | — |
| vector math | Python setting | — | 832.2 | — |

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

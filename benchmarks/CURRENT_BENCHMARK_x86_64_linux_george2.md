# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-22 15:35 MST on **george2**

Transcendental math: **scalar default**

**9005 benchmark measurements** · **4501 NumPy comparisons**

nvarray faster than NumPy: **4253/4501**
Output reuse at or above 2.0× NumPy: **835/1118**
Median nvarray vs NumPy: **2.74× faster** · Average nvarray vs NumPy: **4.26× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 88,841.6 | 266,248.4 | 3.00× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,465.6 | 10,288.0 | 2.97× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 2,984.1 | 8,756.1 | 2.93× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 98,727.2 | 266,919.4 | 2.70× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 41,759.8 | 101,304.8 | 2.43× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 45,728.6 | 101,339.8 | 2.22× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 6,408.3 | 13,533.0 | 2.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 24,231.7 | 48,035.0 | 1.98× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 32,989.0 | 64,279.7 | 1.95× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 33,429.0 | 64,589.7 | 1.93× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,254.3 | 48,569.6 | 1.92× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,707.3 | 48,048.0 | 1.87× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 26,018.0 | 48,448.0 | 1.86× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 25,559.0 | 46,101.0 | 1.80× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,151.6 | 19,753.8 | 1.77× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 26,120.0 | 46,264.7 | 1.77× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 26,056.7 | 45,778.3 | 1.76× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 26,215.6 | 45,933.6 | 1.75× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,590.5 | 20,304.2 | 1.75× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 604,022.2 | 1,039,243.4 | 1.72× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 399.3 | 658.0 | 1.65× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 407.9 | 671.8 | 1.65× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,110.3 | 61,947.0 | 1.63× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 53.9 | 87.5 | 1.62× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 38,582.4 | 62,123.3 | 1.61× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 27,189.1 | 43,582.3 | 1.60× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 55.4 | 87.1 | 1.57× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 1,297,185.0 | 1,988,359.3 | 1.53× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 604,646.2 | 920,680.6 | 1.52× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 4,097 × 128 | 1,871,410.3 | 2,832,597.3 | 1.51× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 29,109.8 | 43,765.3 | 1.50× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 10,853.3 | 16,231.1 | 1.50× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 1,620,496.0 | 2,422,067.7 | 1.49× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 11,655.4 | 17,208.3 | 1.48× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 41,363.3 | 60,967.7 | 1.47× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 41,533.7 | 60,115.3 | 1.45× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 839,087.3 | 1,192,740.0 | 1.42× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 9,427.5 | 13,289.2 | 1.41× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,421.1 | 13,191.4 | 1.40× slower |
| stack: rank 2, int64, column, axis=0 **NumPy wins** | 4,097 × 3 | 8,275.4 | 11,550.1 | 1.40× slower |
| stack: rank 2, float64, column, axis=0 **NumPy wins** | 4,097 × 3 | 8,374.4 | 11,570.9 | 1.38× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 9,845.9 | 13,424.1 | 1.36× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 9,856.5 | 13,417.8 | 1.36× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 6,538.7 | 8,880.2 | 1.36× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 6,521.9 | 8,845.9 | 1.36× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,837.3 | 52,262.0 | 1.35× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 9,868.1 | 13,272.6 | 1.34× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 9,798.2 | 13,037.1 | 1.33× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,563.0 | 18,024.2 | 1.33× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 39,198.3 | 52,024.6 | 1.33× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 1,384,297.0 | 1,817,092.0 | 1.31× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,333.5 | 9,617.2 | 1.31× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,145.2 | 10,650.6 | 1.31× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 6,507.8 | 8,508.8 | 1.31× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 6,540.8 | 8,541.0 | 1.31× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 6,851.3 | 8,935.7 | 1.30× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 6,826.8 | 8,881.0 | 1.30× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 314,125.6 | 408,304.6 | 1.30× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 9,874.0 | 12,820.0 | 1.30× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 3,540,553.3 | 4,586,100.7 | 1.30× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 9,844.0 | 12,737.6 | 1.29× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,433.5 | 9,610.9 | 1.29× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,934.0 | 17,847.8 | 1.28× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,253.1 | 13,127.9 | 1.28× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 19,744.3 | 25,279.7 | 1.28× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,607.8 | 17,404.7 | 1.28× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,949.2 | 17,677.3 | 1.27× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,869.5 | 17,563.5 | 1.27× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 216,198.3 | 273,107.3 | 1.26× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 14,005.3 | 17,617.0 | 1.26× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,886.8 | 17,443.2 | 1.26× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 6,777.6 | 8,506.7 | 1.26× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,240.9 | 12,829.9 | 1.25× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,343.1 | 7,925.0 | 1.25× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 19,882.0 | 24,821.6 | 1.25× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 343,986.0 | 429,377.6 | 1.25× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 6,812.9 | 8,501.9 | 1.25× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 216,918.7 | 270,594.6 | 1.25× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 36,829.3 | 45,920.0 | 1.25× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,301.3 | 1,621.8 | 1.25× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 4,097 × 64 | 626,527.4 | 776,622.3 | 1.24× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,952.5 | 17,205.0 | 1.23× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,439.7 | 7,930.1 | 1.23× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 37,122.0 | 45,636.7 | 1.23× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 7,439.9 | 9,140.0 | 1.23× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 76,456.7 | 92,945.3 | 1.22× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 133,043.3 | 160,873.0 | 1.21× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 63,771.3 | 76,963.0 | 1.21× slower |
| argmax: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 4,097 × 32 | 293,737.3 | 354,407.3 | 1.21× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 111,133.0 | 133,492.7 | 1.20× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 127,998.0 | 153,507.3 | 1.20× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 79,763.0 | 95,559.4 | 1.20× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,184.0 | 9,772.3 | 1.19× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 4,097 × 32 | 296,513.7 | 353,519.3 | 1.19× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 20,371.0 | 24,166.0 | 1.19× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 65,542.6 | 77,750.7 | 1.19× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 136,475.7 | 161,568.3 | 1.18× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,213.8 | 9,679.1 | 1.18× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 62,559.3 | 73,522.6 | 1.18× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 7,382.6 | 8,673.5 | 1.17× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 4,097 × 64 | 615,538.3 | 720,007.0 | 1.17× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 62,997.0 | 73,597.0 | 1.17× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 113,662.7 | 132,752.0 | 1.17× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,294.8 | 1,511.9 | 1.17× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 20,266.7 | 23,663.0 | 1.17× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 114,628.3 | 133,125.3 | 1.16× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 3,714,569.0 | 4,313,459.0 | 1.16× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 125,992.3 | 146,250.7 | 1.16× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 37,701.0 | 43,735.3 | 1.16× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 15,453.6 | 17,886.2 | 1.16× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 124,522.7 | 143,998.7 | 1.16× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,338.0 | 9,615.4 | 1.15× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,327.9 | 9,597.5 | 1.15× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 125,954.3 | 145,020.0 | 1.15× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 4,097 × 32 | 274,863.6 | 316,383.0 | 1.15× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 114,424.7 | 131,370.0 | 1.15× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,895.8 | 9,034.6 | 1.14× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 134,183.6 | 153,460.0 | 1.14× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,421.7 | 13,026.3 | 1.14× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,429.3 | 9,583.4 | 1.14× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 133,383.3 | 151,484.0 | 1.14× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,039.8 | 5,717.7 | 1.13× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,421.7 | 6,147.7 | 1.13× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,271.6 | 9,362.1 | 1.13× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,011.5 | 5,653.8 | 1.13× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,908.2 | 8,863.8 | 1.12× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 37,396.0 | 41,900.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 148,226.7 | 165,437.7 | 1.12× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,598.0 | 9,590.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 148,490.0 | 165,584.3 | 1.12× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,367.0 | 9,327.5 | 1.11× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 4,097 × 64 | 620,771.3 | 691,789.4 | 1.11× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,365.0 | 9,309.5 | 1.11× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,487.3 | 12,772.4 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 148,180.0 | 164,646.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 149,003.3 | 165,333.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 158,694.7 | 175,624.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 157,298.0 | 173,919.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 50,703.0 | 56,051.0 | 1.11× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,415.5 | 9,296.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 50,740.3 | 56,010.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 50,751.3 | 55,997.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 50,832.7 | 56,010.3 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 159,434.3 | 175,672.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 51,070.4 | 56,128.6 | 1.10× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,585.3 | 8,335.2 | 1.10× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 158,830.0 | 174,281.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 51,129.0 | 56,014.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 51,069.7 | 55,948.3 | 1.10× slower |
| Temporary arrays: multiply **NumPy wins** | 9,801 elements, float64, vector/vector | 5,198.5 | 5,692.9 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 51,205.7 | 56,018.4 | 1.09× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 4,097 × 32 | 276,797.6 | 302,487.6 | 1.09× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,647.5 | 9,447.7 | 1.09× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 4,097 × 32 | 274,309.0 | 299,636.0 | 1.09× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,305.7 | 11,238.7 | 1.09× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 6,269.0 | 6,826.8 | 1.09× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 6,327.0 | 6,885.9 | 1.09× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 10,220.0 | 11,110.6 | 1.09× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,498.8 | 5,976.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 156,478.6 | 169,896.0 | 1.09× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 4,097 × 64 | 628,177.7 | 681,747.7 | 1.09× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,347.2 | 28,526.9 | 1.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 157,062.0 | 169,954.0 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 20,209.6 | 21,866.2 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 20,172.1 | 21,764.4 | 1.08× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 53,196.0 | 57,341.3 | 1.08× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,793.3 | 42,884.7 | 1.08× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,711.7 | 8,309.3 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 20,241.4 | 21,801.1 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 20,134.7 | 21,685.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 53,302.7 | 57,385.3 | 1.08× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,807.3 | 42,850.3 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 25,980.1 | 27,953.6 | 1.08× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 39,990.4 | 42,943.3 | 1.07× slower |
| 2D reflected subtraction **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,252.1 | 3,490.0 | 1.07× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,942.0 | 42,841.7 | 1.07× slower |
| argmin: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 41,239.0 | 44,172.0 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 82.4 | 88.1 | 1.07× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 20,752.0 | 22,139.2 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.3 | 87.8 | 1.07× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 815,935.0 | 869,628.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 20,762.9 | 22,103.3 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 20,547.3 | 21,872.7 | 1.06× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,136.3 | 3,327.6 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 20,430.1 | 21,676.0 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 20,483.1 | 21,705.9 | 1.06× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,049.6 | 13,780.9 | 1.06× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,778.7 | 43,054.0 | 1.06× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 15,613.1 | 16,476.9 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 20,611.3 | 21,742.4 | 1.05× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 11,600.7 | 12,234.3 | 1.05× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 45,785.0 | 48,233.0 | 1.05× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 40,844.4 | 43,009.3 | 1.05× slower |
| Temporary arrays: add **NumPy wins** | 9,801 × 3, float64, matrix/matrix | 21,491.3 | 22,557.7 | 1.05× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 21,220.3 | 22,261.7 | 1.05× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 156,637.4 | 164,123.3 | 1.05× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 62,660.7 | 65,652.3 | 1.05× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 62,885.0 | 65,791.3 | 1.05× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 156,863.0 | 164,108.4 | 1.05× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 53,083.0 | 55,344.7 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 53,125.7 | 55,365.3 | 1.04× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 11,570.0 | 12,054.7 | 1.04× slower |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,478.7 | 4,662.4 | 1.04× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 3,965.5 | 4,127.5 | 1.04× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 731.1 | 760.6 | 1.04× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 58,687.3 | 61,020.7 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.4 | 86.7 | 1.04× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 41,631.7 | 43,152.0 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 7,572.7 | 7,844.1 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 7,558.7 | 7,825.7 | 1.04× slower |
| argmax: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,018.6 | 4,152.6 | 1.03× slower |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 17,160.3 | 17,713.3 | 1.03× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 17,098.7 | 17,637.3 | 1.03× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 20,772.4 | 21,418.3 | 1.03× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 20,758.9 | 21,385.4 | 1.03× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 59,245.7 | 61,018.7 | 1.03× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 114,595.0 | 118,007.0 | 1.03× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 17,154.6 | 17,656.1 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.9 | 85.2 | 1.03× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 13,853.6 | 14,247.4 | 1.03× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 9 | 7,439.0 | 7,630.4 | 1.03× slower |
| 2D reflected multiplication **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,298.5 | 3,378.5 | 1.02× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 758.3 | 774.9 | 1.02× slower |
| stack: rank 1, bool, reversed, axis=0 **NumPy wins** | 4,097 elements | 4,533.8 | 4,630.7 | 1.02× slower |
| 2D reflected addition **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,292.5 | 3,362.0 | 1.02× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,552.7 | 4,646.3 | 1.02× slower |
| divmod **NumPy wins** | 1,024 elements | 10,219.1 | 10,426.2 | 1.02× slower |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,527.1 | 4,611.9 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 7,497.2 | 7,636.6 | 1.02× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 18,366.3 | 18,695.6 | 1.02× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 4,097 × 32 | 276,873.0 | 281,735.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 9 | 7,564.2 | 7,675.8 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 7,560.3 | 7,671.6 | 1.01× slower |
| stack: rank 1, bool, inner step, axis=0 **NumPy wins** | 4,097 elements | 4,608.0 | 4,675.4 | 1.01× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 48,298.7 | 48,973.3 | 1.01× slower |
| argmin: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 3,056.8 | 3,099.5 | 1.01× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 1,310,855.3 | 1,327,169.3 | 1.01× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,162.0 | 3,185.8 | 1.01× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 512 × 128 | 18,355.3 | 18,465.0 | 1.01× slower |
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 951.0 | 956.5 | 1.01× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 76,058.3 | 76,437.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.0 | 47.2 | 1.00× slower |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,624.7 | 4,637.1 | 1.00× slower |
| 2D reflected power **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 8,366.9 | 8,382.0 | 1.00× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 111,274.0 | 111,412.6 | 1.00× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 46,030.7 | 46,086.0 | 1.00× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 213,463.3 | 213,594.0 | 1.00× slower |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,622.7 | 4,625.2 | 1.00× slower |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,578.0 | 1,577.0 | 1.00× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,459.3 | 26,397.2 | 1.00× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 216,312.3 | 215,804.4 | 1.00× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 867.1 | 865.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 47.1 | 47.0 | 1.00× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,642.8 | 4,628.1 | 1.00× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 20,986.4 | 20,887.9 | 1.00× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,766.5 | 8,720.2 | 1.01× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,634.0 | 7,591.4 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,817.0 | 40,537.0 | 1.01× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 113,696.3 | 112,901.0 | 1.01× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,659.5 | 7,601.0 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,847.1 | 8,765.3 | 1.01× faster |
| arcsinh | 1,024 elements | 17,042.4 | 16,868.8 | 1.01× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,300.5 | 5,245.6 | 1.01× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,307.7 | 10,191.1 | 1.01× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,324.9 | 5,264.4 | 1.01× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 17,952.3 | 17,724.6 | 1.01× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 89,473.9 | 88,229.1 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,191.5 | 16,934.0 | 1.02× faster |
| pow | 1,024 elements | 16,684.9 | 16,432.6 | 1.02× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,094.8 | 18,802.5 | 1.02× faster |
| sinh | 1,024 elements | 13,926.8 | 13,709.4 | 1.02× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 114,464.0 | 112,512.7 | 1.02× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,729.4 | 7,596.1 | 1.02× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,707.3 | 36,057.7 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,742.9 | 7,604.9 | 1.02× faster |
| power | 1,024 elements | 16,715.1 | 16,416.5 | 1.02× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,832.0 | 19,470.3 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,267.0 | 40,496.5 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,764.8 | 7,615.9 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,508.5 | 11,286.4 | 1.02× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,830.2 | 18,452.7 | 1.02× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 76,626.0 | 75,072.7 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,118.0 | 49,095.5 | 1.02× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,342.0 | 5,227.1 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,796.9 | 12,509.8 | 1.02× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,400,066.7 | 1,368,048.0 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 24,986.7 | 24,414.1 | 1.02× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,791.7 | 35,931.0 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 7,852.6 | 7,663.9 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,437.5 | 49,190.0 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 7,846.8 | 7,652.3 | 1.03× faster |
| expm1 | 1,024 elements | 7,476.8 | 7,281.7 | 1.03× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,847.0 | 1,795.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,507.6 | 9,228.8 | 1.03× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 13,011.8 | 12,625.8 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,442.0 | 20,789.5 | 1.03× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,568.6 | 4,415.6 | 1.03× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 25,613.5 | 24,755.0 | 1.03× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 909.0 | 878.5 | 1.03× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,569.4 | 4,412.9 | 1.04× faster |
| log | 1,024 elements | 6,114.1 | 5,890.8 | 1.04× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 20,032.7 | 19,299.3 | 1.04× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,103.0 | 1,062.5 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,010.4 | 24,093.0 | 1.04× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,952.0 | 24,027.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,611.5 | 18,876.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,896.0 | 17,224.0 | 1.04× faster |
| log1p | 1,024 elements | 8,390.1 | 8,072.1 | 1.04× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 148,463.7 | 142,831.3 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,669.0 | 20,835.5 | 1.04× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,837,054.0 | 1,764,551.3 | 1.04× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,580.9 | 4,399.8 | 1.04× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,805.2 | 4,610.7 | 1.04× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,413.7 | 5,190.9 | 1.04× faster |
| arctan2 | 1,024 elements | 16,675.6 | 15,982.3 | 1.04× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 37,427.0 | 35,800.4 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,328.0 | 24,225.0 | 1.05× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,227.0 | 1,172.5 | 1.05× faster |
| arctan | 1,024 elements | 6,226.3 | 5,949.5 | 1.05× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,321.6 | 5,078.1 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,992.0 | 20,983.0 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,559.1 | 21,499.5 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,023.5 | 17,176.4 | 1.05× faster |
| minimum | 35,937 × 1, float64 | 14,723.3 | 14,026.9 | 1.05× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 37,799.4 | 35,944.7 | 1.05× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,628.6 | 4,398.7 | 1.05× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,195.5 | 10,634.3 | 1.05× faster |
| tan | 1,024 elements | 8,106.9 | 7,700.4 | 1.05× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 158,387.0 | 150,423.7 | 1.05× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 48,697.7 | 46,183.7 | 1.05× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 39,337.4 | 37,301.3 | 1.05× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,385.8 | 5,106.6 | 1.05× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 913.6 | 866.1 | 1.05× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 70,415.4 | 66,736.8 | 1.06× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,515.1 | 5,224.0 | 1.06× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 724.0 | 685.8 | 1.06× faster |
| sin | 1,024 elements | 6,805.8 | 6,444.8 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,041.5 | 18,028.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,540.5 | 17,552.1 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,753.1 | 10,175.8 | 1.06× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 84,899.3 | 80,320.0 | 1.06× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 39,403.0 | 37,276.7 | 1.06× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,072.7 | 2,903.9 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,849.5 | 20,638.0 | 1.06× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,387.1 | 5,084.0 | 1.06× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,568,774.3 | 1,479,214.0 | 1.06× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 50,609.0 | 47,696.0 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,725.5 | 17,646.5 | 1.06× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,957.0 | 1,843.0 | 1.06× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,005.5 | 946.5 | 1.06× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,175.3 | 2,046.1 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,184.0 | 19,919.0 | 1.06× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,566.8 | 5,226.7 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,783.5 | 26,048.5 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,936.9 | 18,682.0 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,566.8 | 12,711.2 | 1.07× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,306.8 | 5,905.9 | 1.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 50,581.3 | 47,332.3 | 1.07× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 85,122.0 | 79,614.7 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,980.5 | 17,742.5 | 1.07× faster |
| arccos | 1,024 elements | 6,353.4 | 5,938.6 | 1.07× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 17,999.5 | 16,803.6 | 1.07× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,763.0 | 18,449.5 | 1.07× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,210.7 | 4,864.3 | 1.07× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,858.5 | 4,534.7 | 1.07× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 157,746.0 | 147,064.6 | 1.07× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 880.5 | 820.0 | 1.07× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,953.2 | 9,263.9 | 1.07× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,504.9 | 5,115.9 | 1.08× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,872.0 | 47,250.3 | 1.08× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,159.4 | 8,505.2 | 1.08× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,155.5 | 17,770.7 | 1.08× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,928.2 | 9,201.9 | 1.08× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 33,175.3 | 30,743.7 | 1.08× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 386,923.1 | 358,349.9 | 1.08× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,323.0 | 5,853.7 | 1.08× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,830.3 | 9,099.4 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,021.6 | 64,805.9 | 1.08× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 33,254.7 | 30,732.0 | 1.08× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,653.6 | 30,168.6 | 1.08× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,833.6 | 9,083.1 | 1.08× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,867.0 | 17,415.3 | 1.08× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,214.6 | 4,808.7 | 1.08× faster |
| log2 | 1,024 elements | 7,478.7 | 6,896.4 | 1.08× faster |
| sin out **Below 2.0×** | 512 elements | 3,994.3 | 3,679.0 | 1.09× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,636.4 | 10,716.5 | 1.09× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 32,499.7 | 29,928.3 | 1.09× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,189,568.0 | 1,095,346.8 | 1.09× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,553.1 | 5,112.4 | 1.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 29,508.8 | 27,149.2 | 1.09× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 50,938.0 | 46,861.0 | 1.09× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 25,786.5 | 23,717.4 | 1.09× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,630.6 | 5,178.4 | 1.09× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 646.5 | 594.4 | 1.09× faster |
| log10 | 1,024 elements | 9,441.2 | 8,677.8 | 1.09× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,818.0 | 58,604.2 | 1.09× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 4,787.0 | 4,394.7 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,581.2 | 36,307.6 | 1.09× faster |
| arcsin | 1,024 elements | 6,264.9 | 5,745.2 | 1.09× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,846.8 | 19,114.5 | 1.09× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,190,707.4 | 1,091,355.4 | 1.09× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,054.3 | 9,215.3 | 1.09× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,137.6 | 1,958.9 | 1.09× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,012.5 | 4,587.5 | 1.09× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,211.7 | 10,258.6 | 1.09× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 756,276.0 | 691,948.6 | 1.09× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 270.2 | 247.2 | 1.09× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 10,099.0 | 9,233.9 | 1.09× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,902.6 | 12,709.1 | 1.09× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 83,549.6 | 76,291.3 | 1.10× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,574.1 | 2,350.1 | 1.10× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 9,365.7 | 8,542.4 | 1.10× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 20,176.4 | 18,396.4 | 1.10× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,185,822.8 | 1,080,845.0 | 1.10× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 762,170.2 | 694,459.4 | 1.10× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 17,167.2 | 15,634.7 | 1.10× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 58,772.7 | 53,524.7 | 1.10× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,158.6 | 1,965.6 | 1.10× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 82,642.3 | 75,219.3 | 1.10× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,550.8 | 17,781.0 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,080.5 | 19,139.0 | 1.10× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,062.3 | 9,134.5 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 220.0 | 199.7 | 1.10× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,547.9 | 2,311.8 | 1.10× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,998.2 | 4,533.5 | 1.10× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 148,043.7 | 134,257.0 | 1.10× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,593.1 | 2,348.6 | 1.10× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 59,251.3 | 53,651.0 | 1.10× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 148,939.0 | 134,834.7 | 1.10× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,035.1 | 5,462.6 | 1.10× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,641.7 | 9,623.9 | 1.11× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 6,472.0 | 5,848.3 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 50,620.0 | 45,740.3 | 1.11× faster |
| cos | 1,024 elements | 7,558.3 | 6,823.6 | 1.11× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,597.8 | 2,345.0 | 1.11× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,103.0 | 9,119.3 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 20,047.4 | 18,095.3 | 1.11× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,177,814.8 | 1,062,695.4 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 148,573.3 | 134,045.3 | 1.11× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 21,178.0 | 19,101.2 | 1.11× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,260.0 | 10,152.0 | 1.11× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 508.4 | 458.2 | 1.11× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 45,756.7 | 41,228.7 | 1.11× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,100.8 | 4,586.9 | 1.11× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,341.2 | 3,001.7 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 50,839.3 | 45,668.7 | 1.11× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 238,717.2 | 214,418.8 | 1.11× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 491.0 | 440.7 | 1.11× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,596.5 | 2,330.6 | 1.11× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 386,339.3 | 346,631.0 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,352.7 | 4,799.8 | 1.12× faster |
| Array method: tolist | 3 elements | 124.6 | 111.7 | 1.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 11,957.6 | 10,708.7 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,298.8 | 12,802.6 | 1.12× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,124.8 | 18,017.1 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 124.0 | 110.8 | 1.12× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 20,072.6 | 17,935.3 | 1.12× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,598.6 | 1,426.6 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.1 | 121.2 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,384.5 | 4,793.4 | 1.12× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 20,215.0 | 17,986.3 | 1.12× faster |
| Array method: transpose | 3 elements | 240.7 | 214.1 | 1.12× faster |
| Arguments: identity dtype | 512 × 512, int64 | 42,532.9 | 37,833.4 | 1.12× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,328.1 | 12,744.7 | 1.12× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,458.0 | 4,853.0 | 1.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,571.9 | 19,180.0 | 1.12× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 157,386.0 | 139,752.7 | 1.13× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 17,166.4 | 15,231.5 | 1.13× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,211.7 | 4,620.0 | 1.13× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,109.6 | 4,529.5 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 156,296.7 | 138,382.3 | 1.13× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,428.8 | 6,575.6 | 1.13× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 50,600.3 | 44,742.0 | 1.13× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 50,656.3 | 44,787.7 | 1.13× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 445.8 | 393.2 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 138.0 | 121.7 | 1.13× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,754.6 | 44,753.7 | 1.13× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,133.3 | 1,880.5 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 20,045.4 | 17,665.3 | 1.13× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 50,760.0 | 44,730.6 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 149,003.0 | 131,262.7 | 1.14× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 30,776.3 | 27,110.9 | 1.14× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,178.1 | 4,560.2 | 1.14× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,372.7 | 6,490.6 | 1.14× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,354.6 | 17,915.6 | 1.14× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 20,199.0 | 17,771.0 | 1.14× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 83,113.7 | 73,090.0 | 1.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,907.5 | 14,856.0 | 1.14× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 82,976.3 | 72,898.3 | 1.14× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,534.7 | 6,608.7 | 1.14× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,218.4 | 1,944.9 | 1.14× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,412,522.7 | 2,991,542.0 | 1.14× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 536.7 | 470.4 | 1.14× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,185.1 | 1,915.0 | 1.14× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,514.5 | 6,578.7 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 127.7 | 111.7 | 1.14× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 464.2 | 406.0 | 1.14× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 20,408.9 | 17,847.4 | 1.14× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,505.7 | 6,562.9 | 1.14× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 134,011.0 | 117,127.4 | 1.14× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,196.7 | 4,539.8 | 1.14× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,649.8 | 2,314.5 | 1.14× faster |
| Array method: transpose | 1,024 elements | 235.9 | 206.0 | 1.15× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,606.8 | 7,500.1 | 1.15× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,259.2 | 4,581.0 | 1.15× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 453.1 | 394.6 | 1.15× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 150,883.0 | 131,329.0 | 1.15× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,505.6 | 4,791.6 | 1.15× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,305.0 | 17,658.6 | 1.15× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,664.2 | 2,315.0 | 1.15× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,204.7 | 1,913.9 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 287.1 | 249.1 | 1.15× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,713.3 | 2,353.6 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,466.9 | 6,472.7 | 1.15× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 84,890.0 | 73,567.7 | 1.15× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 276,463.3 | 239,430.7 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,559.0 | 4,810.5 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,468.6 | 6,461.0 | 1.16× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,291.4 | 2,846.2 | 1.16× faster |
| Array method: reshape | 1,024 elements | 207.8 | 179.7 | 1.16× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 9,620.9 | 8,316.7 | 1.16× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 292,634.3 | 252,705.3 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,746.4 | 2,370.9 | 1.16× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 481.7 | 415.7 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,393.7 | 6,371.6 | 1.16× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 20,308.6 | 17,492.6 | 1.16× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 293,007.4 | 252,286.3 | 1.16× faster |
| Array method: tolist | 1,024 elements | 13,853.5 | 11,925.4 | 1.16× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,605.3 | 3,961.9 | 1.16× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 755,534.3 | 648,879.3 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,518.1 | 6,451.9 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,454.5 | 6,387.2 | 1.17× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 21,131.2 | 18,083.3 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 5,547.0 | 4,746.0 | 1.17× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 11,483.1 | 9,821.7 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,554.5 | 6,453.6 | 1.17× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,714.6 | 4,027.2 | 1.17× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 275,145.3 | 234,799.7 | 1.17× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 126,046.7 | 107,527.0 | 1.17× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,806.4 | 7,510.0 | 1.17× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 48,273.0 | 41,160.7 | 1.17× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 274,048.0 | 233,575.3 | 1.17× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,463.0 | 14,871.4 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.4 | 117.9 | 1.17× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 29,484.1 | 25,098.5 | 1.17× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 86,347.7 | 73,498.0 | 1.17× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,876.1 | 7,550.8 | 1.18× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 126,320.3 | 107,459.7 | 1.18× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 39,437.7 | 33,514.3 | 1.18× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 39,386.4 | 33,455.3 | 1.18× faster |
| exp | 1,024 elements | 6,056.4 | 5,136.1 | 1.18× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,997.7 | 1,691.9 | 1.18× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 133,788.6 | 113,217.3 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,540.8 | 6,372.6 | 1.18× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,135.3 | 9,409.3 | 1.18× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 443.1 | 374.4 | 1.18× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,287.5 | 7,838.1 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.0 | 147.3 | 1.19× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,607.1 | 6,388.2 | 1.19× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 4,813.0 | 4,040.0 | 1.19× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,789.0 | 4,019.7 | 1.19× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,554.5 | 8,017.2 | 1.19× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,115.8 | 2,612.0 | 1.19× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 241,142.0 | 201,972.2 | 1.19× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,372.0 | 4,493.5 | 1.20× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,128.0 | 9,307.0 | 1.20× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 108,703.7 | 90,833.7 | 1.20× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,270.8 | 4,403.7 | 1.20× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,839.5 | 6,549.6 | 1.20× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,733.1 | 4,782.2 | 1.20× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,920.9 | 6,601.9 | 1.20× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 46,011.0 | 38,342.3 | 1.20× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 611,416.3 | 509,295.7 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,207.0 | 1,833.9 | 1.20× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 109,121.7 | 90,666.3 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.5 | 89.3 | 1.20× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,771.2 | 4,776.3 | 1.21× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,440,289.0 | 2,845,947.0 | 1.21× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 83,664.3 | 69,107.7 | 1.21× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 83,416.7 | 68,823.3 | 1.21× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,251.0 | 4,321.7 | 1.22× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,678.1 | 6,317.0 | 1.22× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 14,067.1 | 11,570.4 | 1.22× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 30,569.6 | 25,128.1 | 1.22× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,134.7 | 9,972.4 | 1.22× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,423.3 | 2,808.5 | 1.22× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,352.8 | 4,391.3 | 1.22× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,115.0 | 9,938.7 | 1.22× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 276,755.3 | 226,838.7 | 1.22× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 83,741.7 | 68,626.7 | 1.22× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 19,061.0 | 15,618.7 | 1.22× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 437.4 | 358.2 | 1.22× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,437.3 | 5,270.0 | 1.22× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,890.5 | 17,094.2 | 1.22× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 14,129.9 | 11,561.4 | 1.22× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,794.1 | 10,441.9 | 1.23× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 124,581.0 | 101,628.3 | 1.23× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,231.3 | 2,634.1 | 1.23× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 47,737.0 | 38,906.0 | 1.23× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,195.2 | 11,566.5 | 1.23× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,227.6 | 1,813.4 | 1.23× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 611,485.7 | 497,462.3 | 1.23× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,299.8 | 5,122.1 | 1.23× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,639.6 | 3,769.0 | 1.23× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 526.5 | 427.7 | 1.23× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 18,716.3 | 15,198.8 | 1.23× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,181.6 | 11,516.1 | 1.23× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,256.6 | 1,829.5 | 1.23× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 84,767.0 | 68,617.3 | 1.24× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 21,089.8 | 17,052.5 | 1.24× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,977.5 | 1,598.0 | 1.24× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 112,019.0 | 90,457.0 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,069.2 | 52,537.6 | 1.24× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 814,579.0 | 657,377.3 | 1.24× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,236.4 | 1,804.0 | 1.24× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,142.5 | 1,728.1 | 1.24× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 112,824.3 | 90,981.6 | 1.24× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,242.0 | 1,806.6 | 1.24× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 50,523.0 | 40,672.0 | 1.24× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 148,540.6 | 119,386.0 | 1.24× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,968.5 | 1,578.8 | 1.25× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 148,568.0 | 119,077.3 | 1.25× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,271.6 | 1,820.2 | 1.25× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 20,054.0 | 16,044.6 | 1.25× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 50,797.7 | 40,637.0 | 1.25× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,199.6 | 12,145.0 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 941.0 | 751.5 | 1.25× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 47,268.1 | 37,726.4 | 1.25× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,280.4 | 1,819.9 | 1.25× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,280.6 | 1,820.0 | 1.25× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 557,843.4 | 443,914.0 | 1.26× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 65,384.7 | 52,018.0 | 1.26× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 985.5 | 783.0 | 1.26× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,545.6 | 1,227.5 | 1.26× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,183.6 | 4,116.0 | 1.26× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,294.3 | 1,820.6 | 1.26× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,390.9 | 12,203.2 | 1.26× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,057.6 | 3,217.1 | 1.26× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,372,479.2 | 1,086,371.4 | 1.26× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,783.1 | 3,783.8 | 1.26× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,896.7 | 10,193.6 | 1.27× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 49,107.3 | 38,804.3 | 1.27× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,912.9 | 7,829.3 | 1.27× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 25,445.7 | 20,082.5 | 1.27× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,125.2 | 3,255.1 | 1.27× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 25,420.8 | 20,056.7 | 1.27× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,408.6 | 13,728.9 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 20,268.7 | 15,975.7 | 1.27× faster |
| Column-major output: add | 16 × 8, float64, transposed | 508.0 | 400.2 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 919.0 | 721.9 | 1.27× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,455.6 | 13,705.9 | 1.27× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 63,608.6 | 49,887.0 | 1.28× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,366,435.4 | 1,069,667.6 | 1.28× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,343.3 | 1,833.3 | 1.28× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 48,740.3 | 38,111.7 | 1.28× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,675.4 | 10,688.8 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,434.5 | 5,805.7 | 1.28× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,367.3 | 1,846.9 | 1.28× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 127,909.4 | 99,746.4 | 1.28× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,343.7 | 1,826.1 | 1.28× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 572,138.0 | 445,560.2 | 1.28× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,969.3 | 7,762.2 | 1.28× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 25,340.3 | 19,626.0 | 1.29× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,829.2 | 11,478.6 | 1.29× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 25,497.7 | 19,732.0 | 1.29× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 66,482.0 | 51,383.7 | 1.29× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,373.8 | 1,833.8 | 1.29× faster |
| subtract | 1,024 elements | 625.2 | 482.9 | 1.29× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 66,458.7 | 51,282.7 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,186.4 | 2,458.7 | 1.30× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,909.5 | 9,958.7 | 1.30× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 23,515.4 | 18,137.6 | 1.30× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,181.4 | 2,453.2 | 1.30× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,038.5 | 800.5 | 1.30× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 569,997.2 | 439,060.4 | 1.30× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 592.7 | 456.4 | 1.30× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 13,997.2 | 10,774.7 | 1.30× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 66,761.0 | 51,347.3 | 1.30× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 66,644.7 | 51,210.7 | 1.30× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,059.0 | 10,795.9 | 1.30× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 709.1 | 543.3 | 1.31× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 67,062.7 | 51,367.0 | 1.31× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,395.7 | 1,833.7 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,504.3 | 9,571.2 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,532.6 | 9,592.2 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,539.8 | 5,770.0 | 1.31× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 637,400.7 | 487,562.7 | 1.31× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,067.6 | 10,757.1 | 1.31× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 10,729.5 | 8,197.6 | 1.31× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 91,007.6 | 69,488.3 | 1.31× faster |
| Array method: reshape | 3 elements | 207.5 | 158.4 | 1.31× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,895.7 | 11,364.9 | 1.31× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 47,731.0 | 36,410.7 | 1.31× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,160.6 | 2,410.7 | 1.31× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 96,358.4 | 73,374.7 | 1.31× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 537,017.5 | 408,916.9 | 1.31× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 711.1 | 541.5 | 1.31× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 91,120.0 | 69,298.7 | 1.31× faster |
| square | 3 elements | 380.3 | 289.1 | 1.32× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 25,456.0 | 19,352.3 | 1.32× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 11,915.0 | 9,053.7 | 1.32× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 581,819.2 | 442,094.6 | 1.32× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 91,453.4 | 69,488.7 | 1.32× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 10,675.5 | 8,110.3 | 1.32× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,370.2 | 4,836.7 | 1.32× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,777.3 | 52,951.7 | 1.32× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 91,285.0 | 69,254.7 | 1.32× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 611.5 | 463.9 | 1.32× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 68,158.3 | 51,701.0 | 1.32× faster |
| Column-major output: add | 15 × 9, float64, transposed | 659.1 | 499.5 | 1.32× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 5,964.2 | 4,519.1 | 1.32× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,150.4 | 10,713.0 | 1.32× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,215.9 | 2,430.5 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,372.9 | 44,114.4 | 1.32× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 544,258.0 | 410,642.7 | 1.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 9,208.9 | 6,944.0 | 1.33× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 97,543.3 | 73,544.0 | 1.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 31,755.0 | 23,925.6 | 1.33× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 573.6 | 431.8 | 1.33× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,121.2 | 9,105.8 | 1.33× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,252.9 | 1,691.7 | 1.33× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 25,817.7 | 19,385.6 | 1.33× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,106.6 | 5,328.8 | 1.33× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,217.5 | 2,411.5 | 1.33× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 69,712.3 | 52,225.0 | 1.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 31,532.5 | 23,614.6 | 1.34× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,626.3 | 52,128.3 | 1.34× faster |
| floor | 1,024 elements | 604.8 | 452.3 | 1.34× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 70,060.0 | 52,393.0 | 1.34× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 32,045.0 | 23,950.0 | 1.34× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,625.5 | 1,213.5 | 1.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 9,359.2 | 6,984.9 | 1.34× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 50,900.3 | 37,970.7 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 538,233.8 | 401,288.8 | 1.34× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,812.6 | 2,096.1 | 1.34× faster |
| Arguments: empty dtype | 8 × 3, int64 | 265.9 | 198.0 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.7 | 117.4 | 1.34× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,647.0 | 7,913.9 | 1.35× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 629,447.7 | 467,818.7 | 1.35× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 31,907.9 | 23,691.9 | 1.35× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 50,123.7 | 37,191.0 | 1.35× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 49,163.0 | 36,458.3 | 1.35× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,495.5 | 1,108.0 | 1.35× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,748.7 | 7,957.1 | 1.35× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 96,312.3 | 71,291.0 | 1.35× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 653,207.1 | 483,183.7 | 1.35× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 49,750.3 | 36,798.7 | 1.35× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 49,883.7 | 36,891.4 | 1.35× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,276.9 | 2,423.0 | 1.35× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,276.2 | 2,418.8 | 1.35× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 573.4 | 422.2 | 1.36× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 605.5 | 445.5 | 1.36× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,184.0 | 1,606.4 | 1.36× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 8,967.6 | 6,561.0 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 69,807.0 | 51,035.4 | 1.37× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 97,625.7 | 71,371.4 | 1.37× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,462.7 | 3,262.1 | 1.37× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 9,115.9 | 6,662.1 | 1.37× faster |
| sqrt | 1,024 elements | 1,177.4 | 859.9 | 1.37× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,871.3 | 1,366.5 | 1.37× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,109.0 | 11,030.9 | 1.37× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,732.0 | 9,283.7 | 1.37× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 327.6 | 238.8 | 1.37× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 272.4 | 198.6 | 1.37× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,692.3 | 9,248.8 | 1.37× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,347.0 | 979.5 | 1.38× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 330.6 | 240.3 | 1.38× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,086.6 | 10,960.1 | 1.38× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 91,009.3 | 66,070.0 | 1.38× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 9,376.5 | 6,806.5 | 1.38× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 580,023.2 | 420,682.4 | 1.38× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 830,309.6 | 602,021.1 | 1.38× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 25,442.2 | 18,442.5 | 1.38× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 91,025.0 | 65,932.0 | 1.38× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 8,932.9 | 6,462.2 | 1.38× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 9,618.0 | 6,948.9 | 1.38× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 662,258.6 | 478,116.6 | 1.39× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,732.1 | 1,972.4 | 1.39× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 91,621.0 | 66,129.7 | 1.39× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 91,361.3 | 65,902.7 | 1.39× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 611,906.4 | 441,330.8 | 1.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 31,765.4 | 22,900.5 | 1.39× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,374.5 | 990.3 | 1.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 31,526.0 | 22,695.9 | 1.39× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,167.4 | 10,919.1 | 1.39× faster |
| Arguments: astype copy | 8 × 3, float64 | 146.3 | 105.2 | 1.39× faster |
| ceil | 1,024 elements | 608.0 | 437.1 | 1.39× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,595.2 | 1,146.2 | 1.39× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,879.7 | 9,250.4 | 1.39× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 132,824.0 | 95,339.3 | 1.39× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,379,286.6 | 988,806.0 | 1.39× faster |
| Array method: ravel | 3 elements | 139.4 | 99.9 | 1.40× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 24,462.7 | 17,514.0 | 1.40× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 12,963.7 | 9,271.7 | 1.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 31,792.1 | 22,706.3 | 1.40× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,505.8 | 4,642.3 | 1.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 9,696.7 | 6,913.6 | 1.40× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 32,059.7 | 22,853.0 | 1.40× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 572,725.6 | 407,537.4 | 1.41× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,481.4 | 3,898.2 | 1.41× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 610.3 | 433.7 | 1.41× faster |
| Array method: ravel | 1,024 elements | 139.3 | 98.9 | 1.41× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,041.5 | 3,576.6 | 1.41× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 4,990.5 | 3,537.5 | 1.41× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,282.5 | 908.0 | 1.41× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 25,305.7 | 17,909.8 | 1.41× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,662.2 | 8,950.4 | 1.41× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,628.0 | 47,048.0 | 1.42× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 332.8 | 234.8 | 1.42× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 583,706.8 | 411,708.8 | 1.42× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,365,911.0 | 962,375.2 | 1.42× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,754.6 | 8,971.3 | 1.42× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,389,811.6 | 976,766.0 | 1.42× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 834,044.7 | 585,588.9 | 1.42× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 74,486.0 | 52,296.0 | 1.42× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 14,941.6 | 10,488.2 | 1.42× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 12,010.8 | 8,430.7 | 1.42× faster |
| Column-major output: square | 15 × 9, float64, transposed | 611.0 | 428.9 | 1.42× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 583.2 | 409.0 | 1.43× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 840,456.3 | 589,408.2 | 1.43× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 74,689.4 | 52,373.7 | 1.43× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 67,872.3 | 47,566.6 | 1.43× faster |
| arange: float stop | 10,000 elements | 5,560.4 | 3,894.4 | 1.43× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,582.0 | 10,906.0 | 1.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 8,493.4 | 5,942.9 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,407.5 | 984.5 | 1.43× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,210.8 | 2,243.2 | 1.43× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 9,257.0 | 6,465.1 | 1.43× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 8,255.9 | 5,765.3 | 1.43× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 74,954.4 | 52,337.3 | 1.43× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,323.3 | 4,414.2 | 1.43× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,027.6 | 3,508.9 | 1.43× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 436.4 | 304.4 | 1.43× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 11,942.6 | 8,322.2 | 1.44× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,085,588.4 | 756,383.2 | 1.44× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,835.1 | 1,972.6 | 1.44× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 648.3 | 451.0 | 1.44× faster |
| arange: integer step float dtype | 10,000 elements | 5,563.9 | 3,869.6 | 1.44× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 25,120.0 | 17,467.0 | 1.44× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 67,673.4 | 46,979.3 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 75,242.0 | 52,207.3 | 1.44× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,195.9 | 2,213.9 | 1.44× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 11,987.9 | 8,299.0 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 73,687.7 | 51,008.7 | 1.44× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 65,649.3 | 45,386.0 | 1.45× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,372.0 | 17,533.0 | 1.45× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,270.0 | 17,454.7 | 1.45× faster |
| isfinite | 1,024 elements | 613.0 | 423.3 | 1.45× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,380,724.0 | 953,277.6 | 1.45× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 852,985.4 | 588,744.3 | 1.45× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 73,878.3 | 50,967.0 | 1.45× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 65,951.3 | 45,494.0 | 1.45× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 68,020.0 | 46,907.7 | 1.45× faster |
| Arguments: ravel multi index modes | 8 elements | 1,090.8 | 751.7 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 50,718.0 | 34,931.7 | 1.45× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 12,132.1 | 8,347.5 | 1.45× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 320.3 | 220.3 | 1.45× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 13,002.5 | 8,938.0 | 1.45× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,172.9 | 5,616.7 | 1.46× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,945.4 | 8,891.5 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 74,194.0 | 50,952.0 | 1.46× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 136,520.7 | 93,708.3 | 1.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 5,006.4 | 3,436.0 | 1.46× faster |
| arange: fractional step | 10,000 elements | 5,581.1 | 3,829.4 | 1.46× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 10,365.3 | 7,110.5 | 1.46× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,092,370.2 | 748,522.2 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 148,115.7 | 101,461.7 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 20,193.7 | 13,818.9 | 1.46× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 615.0 | 420.7 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 148,794.0 | 101,785.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 51,086.3 | 34,945.7 | 1.46× faster |
| arange: descending float | 10,000 elements | 5,587.8 | 3,822.0 | 1.46× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 65,782.3 | 44,974.0 | 1.46× faster |
| arange: float dtype | 10,000 elements | 5,513.1 | 3,768.8 | 1.46× faster |
| Array method: all | 1,024 elements | 1,214.2 | 829.0 | 1.46× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,166.5 | 5,562.5 | 1.47× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,286.1 | 5,643.2 | 1.47× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 651,454.9 | 443,579.3 | 1.47× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 10,456.1 | 7,113.3 | 1.47× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,693.3 | 45,364.3 | 1.47× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,312.7 | 5,652.9 | 1.47× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 16,928.4 | 11,508.6 | 1.47× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 10,492.3 | 7,122.4 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,244.8 | 3,557.9 | 1.47× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 10,503.2 | 7,124.6 | 1.47× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,488.0 | 1,009.0 | 1.47× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,371.5 | 9,742.2 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,418.3 | 13,837.6 | 1.48× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 25,572.3 | 17,329.0 | 1.48× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,201.4 | 3,523.2 | 1.48× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,254.9 | 9,647.3 | 1.48× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 17,028.8 | 11,516.4 | 1.48× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 10,456.6 | 7,068.5 | 1.48× faster |
| float64 | scalar 1,024 | 134.0 | 90.5 | 1.48× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,321.5 | 891.5 | 1.48× faster |
| float64 | scalar 3 | 134.2 | 90.6 | 1.48× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,335.9 | 5,615.4 | 1.48× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 14,660.4 | 9,872.0 | 1.49× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 14,682.1 | 9,885.7 | 1.49× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,246.4 | 839.0 | 1.49× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 14,670.6 | 9,873.4 | 1.49× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 304,081.0 | 204,625.2 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 148,727.7 | 99,958.0 | 1.49× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,737.2 | 9,892.2 | 1.49× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 50,783.3 | 34,066.3 | 1.49× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,744.0 | 9,889.9 | 1.49× faster |
| Arguments: ravel multi index modes | 512 elements | 3,706.4 | 2,484.8 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,149.7 | 1,440.3 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 20,174.7 | 13,509.4 | 1.49× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,956.6 | 60,891.3 | 1.49× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 964.3 | 645.5 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 148,945.0 | 99,595.4 | 1.50× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 96,218.6 | 64,308.3 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 31,368.1 | 20,958.7 | 1.50× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 764.9 | 510.9 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,199.1 | 3,471.8 | 1.50× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 306,328.8 | 204,270.8 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 31,539.5 | 21,026.9 | 1.50× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 462,318.1 | 308,123.2 | 1.50× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 535.2 | 356.6 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,863.8 | 3,239.6 | 1.50× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 14,757.9 | 9,829.0 | 1.50× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 661,768.1 | 440,670.7 | 1.50× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 14,725.1 | 9,804.9 | 1.50× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 51,224.6 | 34,083.7 | 1.50× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 14,795.5 | 9,840.6 | 1.50× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,482.9 | 4,973.1 | 1.50× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,614.8 | 8,377.0 | 1.51× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,346.1 | 2,882.0 | 1.51× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,659.0 | 8,393.0 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 31,565.8 | 20,928.3 | 1.51× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,363.0 | 903.5 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 31,779.1 | 21,050.4 | 1.51× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,115,894.0 | 738,149.2 | 1.51× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 25,584.3 | 16,882.0 | 1.52× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 873,957.6 | 576,470.8 | 1.52× faster |
| add | 3 elements | 369.2 | 243.4 | 1.52× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 11,945.1 | 7,870.5 | 1.52× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,816.3 | 9,759.8 | 1.52× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 856,385.8 | 563,874.4 | 1.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 91,249.4 | 60,070.0 | 1.52× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,117,416.6 | 735,591.2 | 1.52× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,961.7 | 3,265.9 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,407.0 | 1,582.3 | 1.52× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 91,216.3 | 59,959.7 | 1.52× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 10,729.7 | 7,046.4 | 1.52× faster |
| integer divide | 1,024 elements, int64 | 2,408.3 | 1,580.8 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,476.7 | 13,432.0 | 1.52× faster |
| true divide | 1,024 elements | 946.3 | 620.1 | 1.53× faster |
| in-place floor divide | 1,024 elements | 2,023.5 | 1,324.5 | 1.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,734.6 | 8,314.7 | 1.53× faster |
| divide | 1,024 elements | 954.0 | 622.6 | 1.53× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 13,733.9 | 8,962.5 | 1.53× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 13,733.9 | 8,961.2 | 1.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,799.0 | 8,349.9 | 1.53× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 91,622.0 | 59,764.3 | 1.53× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,934.4 | 1,260.8 | 1.53× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,280.5 | 834.0 | 1.54× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,323.0 | 2,814.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,231.2 | 3,394.7 | 1.54× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,931.3 | 1,252.3 | 1.54× faster |
| Arguments: empty dtype | 512 × 3, int64 | 322.2 | 208.7 | 1.54× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 493,756.4 | 319,738.5 | 1.54× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,947.2 | 1,260.6 | 1.54× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,947.5 | 1,260.4 | 1.55× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,064.1 | 5,860.9 | 1.55× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 446.0 | 288.3 | 1.55× faster |
| sqrt out **Below 2.0×** | 512 elements | 808.1 | 522.1 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,712.1 | 4,981.4 | 1.55× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,002.4 | 9,036.5 | 1.55× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,623.4 | 2,337.1 | 1.55× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,939.5 | 1,250.3 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,519.3 | 4,845.7 | 1.55× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,127.1 | 1,366.6 | 1.56× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,951.9 | 1,253.9 | 1.56× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 535.3 | 343.8 | 1.56× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 156,492.3 | 100,463.7 | 1.56× faster |
| normalize | 1,024 elements | 2,728.4 | 1,748.6 | 1.56× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 554.6 | 355.3 | 1.56× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,975.0 | 1,265.4 | 1.56× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,914.6 | 8,909.9 | 1.56× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,428.7 | 1,555.1 | 1.56× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 10,252.5 | 6,558.8 | 1.56× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 271,729.8 | 173,760.7 | 1.56× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,926.9 | 9,542.8 | 1.56× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 584.8 | 373.8 | 1.56× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,975.6 | 1,262.6 | 1.56× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 587.6 | 375.3 | 1.57× faster |
| logical and: int64 / float scalar | 10,000 elements | 13,970.0 | 8,922.5 | 1.57× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 450.4 | 287.7 | 1.57× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 270,138.2 | 172,396.8 | 1.57× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 571,759.0 | 364,344.8 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,069.2 | 3,229.2 | 1.57× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 10,319.5 | 6,565.9 | 1.57× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 10,582.7 | 6,733.3 | 1.57× faster |
| absolute | 1,024 elements | 603.9 | 383.3 | 1.58× faster |
| iterable | 1,024 elements | 130.1 | 82.5 | 1.58× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,387.1 | 6,585.0 | 1.58× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 610.0 | 386.6 | 1.58× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,986.5 | 1,258.6 | 1.58× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,788.6 | 18,228.7 | 1.58× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 9,009.6 | 5,703.6 | 1.58× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 540,087.2 | 341,882.8 | 1.58× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 14,839.3 | 9,392.4 | 1.58× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 12,335.5 | 7,794.5 | 1.58× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,999.1 | 1,262.2 | 1.58× faster |
| iterable | 3 elements | 131.1 | 82.8 | 1.58× faster |
| abs | 1,024 elements | 607.3 | 383.1 | 1.59× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 537,157.4 | 338,023.0 | 1.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,053.0 | 3,176.2 | 1.59× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 7,212.4 | 4,528.3 | 1.59× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 9,048.5 | 5,674.3 | 1.59× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,408.4 | 6,526.2 | 1.59× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,996.2 | 1,251.4 | 1.60× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 12,113.4 | 7,590.6 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,834.7 | 3,027.1 | 1.60× faster |
| integer negative | 1,024 elements, int64 | 538.6 | 337.1 | 1.60× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 14,030.6 | 8,760.4 | 1.60× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,745.6 | 4,833.1 | 1.60× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,058.5 | 5,646.6 | 1.60× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 74,999.6 | 46,741.0 | 1.60× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 11,014.5 | 6,861.8 | 1.61× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 74,603.7 | 46,436.7 | 1.61× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 160,251.3 | 99,715.0 | 1.61× faster |
| Arguments: full array fill | 8 × 3, float64 | 705.3 | 438.7 | 1.61× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 542,712.4 | 337,195.8 | 1.61× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,134.6 | 3,811.4 | 1.61× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,285.9 | 7,631.0 | 1.61× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 158,226.7 | 98,237.7 | 1.61× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,219.0 | 3,239.9 | 1.61× faster |
| minimum | 512 × 1, float64 | 605.8 | 376.0 | 1.61× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,051.3 | 652.2 | 1.61× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 98,072.5 | 60,818.4 | 1.61× faster |
| arange: bool | 1 elements | 274.5 | 170.2 | 1.61× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,209.6 | 5,696.2 | 1.62× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,035.1 | 1,257.8 | 1.62× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,303.9 | 7,602.0 | 1.62× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 628.8 | 388.5 | 1.62× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 460,954.6 | 284,689.0 | 1.62× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 554.3 | 342.3 | 1.62× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,318.5 | 3,902.2 | 1.62× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 75,298.6 | 46,482.3 | 1.62× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 10,696.7 | 6,597.2 | 1.62× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 74,813.3 | 46,105.7 | 1.62× faster |
| subtract | 3 elements | 368.3 | 226.9 | 1.62× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 166,186.3 | 102,361.0 | 1.62× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,710.3 | 10,907.9 | 1.62× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 553,391.2 | 340,833.4 | 1.62× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 12,300.3 | 7,570.3 | 1.62× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 551,778.4 | 339,489.8 | 1.63× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,563.5 | 6,496.5 | 1.63× faster |
| Column-major output: less | 128 × 256, float64, transposed | 9,312.1 | 5,724.9 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,902.1 | 3,011.7 | 1.63× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,667.6 | 10,852.1 | 1.63× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 540,146.2 | 331,768.4 | 1.63× faster |
| random.rand | 1,024 elements | 6,218.4 | 3,819.3 | 1.63× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,637.0 | 1,005.4 | 1.63× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,393.7 | 855.6 | 1.63× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,039.9 | 1,252.0 | 1.63× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,119.1 | 7,431.1 | 1.63× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 543,821.0 | 332,093.6 | 1.64× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 356,621.3 | 217,635.3 | 1.64× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 489.2 | 298.6 | 1.64× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 358,569.7 | 218,719.0 | 1.64× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,121.0 | 22,638.9 | 1.64× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,396.6 | 851.7 | 1.64× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,726.5 | 6,532.4 | 1.64× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 355,119.0 | 216,109.1 | 1.64× faster |
| multiply | 3 elements | 368.5 | 224.2 | 1.64× faster |
| Array method: astype | 1,024 elements | 770.1 | 468.2 | 1.65× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 3,001.7 | 1,823.7 | 1.65× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 37,201.4 | 22,591.7 | 1.65× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,201,103.6 | 1,942,244.8 | 1.65× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 133,049.0 | 80,712.3 | 1.65× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 132,933.3 | 80,569.3 | 1.65× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 9,252.1 | 5,604.9 | 1.65× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,127.0 | 7,952.0 | 1.65× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 9,263.8 | 5,607.3 | 1.65× faster |
| arange: bool | 2 elements | 283.0 | 171.2 | 1.65× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,996.0 | 7,855.7 | 1.65× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,560.9 | 4,569.4 | 1.65× faster |
| arange: integer step | 10,000 elements | 3,442.2 | 2,078.8 | 1.66× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,131.0 | 3,695.9 | 1.66× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 133,952.0 | 80,676.7 | 1.66× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,843.2 | 1,712.2 | 1.66× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,316.1 | 7,413.7 | 1.66× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,048.6 | 1,233.0 | 1.66× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,263.5 | 5,571.9 | 1.66× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,378.6 | 3,835.2 | 1.66× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 356,979.0 | 214,579.4 | 1.66× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 367,769.2 | 220,862.7 | 1.67× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,628.1 | 4,574.5 | 1.67× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,292.2 | 1,374.4 | 1.67× faster |
| arange: integer step float dtype | 576 elements | 778.7 | 465.6 | 1.67× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 9,671.7 | 5,783.0 | 1.67× faster |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,193.7 | 5,488.5 | 1.68× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,213.9 | 723.5 | 1.68× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,745.0 | 12,358.0 | 1.68× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,667.7 | 6,354.0 | 1.68× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,194.9 | 5,472.8 | 1.68× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,330.0 | 791.0 | 1.68× faster |
| Column-major output: less | 99 × 331, float64, transposed | 9,455.2 | 5,622.5 | 1.68× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,703.0 | 12,310.3 | 1.68× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 484.5 | 287.9 | 1.68× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,719.4 | 6,358.5 | 1.69× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 136,133.7 | 80,740.0 | 1.69× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,847.8 | 2,873.2 | 1.69× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,239.3 | 5,473.6 | 1.69× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,143.5 | 5,416.1 | 1.69× faster |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,286.8 | 5,497.0 | 1.69× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,917.1 | 2,910.3 | 1.69× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 548.4 | 324.4 | 1.69× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 572.6 | 338.5 | 1.69× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,253.8 | 5,469.4 | 1.69× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 9,512.1 | 5,619.9 | 1.69× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 107,779.3 | 63,663.7 | 1.69× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 708.9 | 418.7 | 1.69× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,458.8 | 861.5 | 1.69× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,107.4 | 1,242.7 | 1.70× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,925.0 | 2,901.2 | 1.70× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,448.1 | 12,626.7 | 1.70× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 739.8 | 435.5 | 1.70× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 270,075.3 | 158,910.3 | 1.70× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 271,960.7 | 159,957.3 | 1.70× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 9,568.2 | 5,627.3 | 1.70× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 36,262.4 | 21,314.8 | 1.70× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,430.0 | 840.5 | 1.70× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 62,114.2 | 36,500.0 | 1.70× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,305.2 | 1,354.1 | 1.70× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 53,101.0 | 31,185.0 | 1.70× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 53,126.0 | 31,199.0 | 1.70× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 107,642.0 | 63,214.0 | 1.70× faster |
| integer operator.negative | 1,024 elements, int64 | 555.6 | 326.2 | 1.70× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 466.3 | 273.7 | 1.70× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,255.9 | 3,081.9 | 1.71× faster |
| equal | 1,024 elements | 534.9 | 313.5 | 1.71× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,076.2 | 4,146.4 | 1.71× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,135.0 | 1,250.7 | 1.71× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 156,668.0 | 91,721.0 | 1.71× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 580,272.0 | 339,528.6 | 1.71× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 355,691.7 | 207,835.3 | 1.71× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 156,931.3 | 91,663.3 | 1.71× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,731.3 | 3,346.1 | 1.71× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,269.4 | 5,408.3 | 1.71× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 548.5 | 319.9 | 1.71× faster |
| less equal | 1,024 elements | 543.4 | 316.9 | 1.71× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,474.1 | 858.6 | 1.72× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,342.4 | 5,440.9 | 1.72× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 3,131.5 | 1,822.5 | 1.72× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,431.2 | 5,486.7 | 1.72× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 933.1 | 542.2 | 1.72× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,771.0 | 2,189.7 | 1.72× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 721.4 | 418.6 | 1.72× faster |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,455.3 | 5,484.4 | 1.72× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,678.9 | 12,569.0 | 1.72× faster |
| Column-major output: add | 16 × 8, int64, transposed | 585.8 | 339.6 | 1.73× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 467.4 | 270.7 | 1.73× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,898.8 | 2,258.1 | 1.73× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,304.8 | 3,645.2 | 1.73× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 937.4 | 541.9 | 1.73× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,564.3 | 12,454.1 | 1.73× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,724.2 | 1,573.2 | 1.73× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,637.4 | 6,714.5 | 1.73× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 894.4 | 515.3 | 1.74× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,588.0 | 12,437.2 | 1.74× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 12,646.9 | 7,280.0 | 1.74× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,700.2 | 5,583.0 | 1.74× faster |
| Array method: min | 1,024 elements | 685.7 | 394.5 | 1.74× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,199.9 | 12,769.2 | 1.74× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 429,799.8 | 247,191.6 | 1.74× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,095,825.8 | 1,203,995.0 | 1.74× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,835.0 | 3,351.6 | 1.74× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 429,929.9 | 246,796.1 | 1.74× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 375,905.5 | 215,732.0 | 1.74× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,734.5 | 994.0 | 1.74× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,350.5 | 773.5 | 1.75× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 446.2 | 255.4 | 1.75× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 431,099.9 | 246,592.4 | 1.75× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 355,865.7 | 203,387.2 | 1.75× faster |
| nvarray | 3 elements | 168.9 | 96.5 | 1.75× faster |
| sinh | 3 elements | 402.8 | 230.2 | 1.75× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,921.2 | 12,515.9 | 1.75× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 892.5 | 509.3 | 1.75× faster |
| empty | 3 elements | 167.0 | 95.3 | 1.75× faster |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,583.3 | 5,466.6 | 1.75× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 158,641.9 | 90,437.4 | 1.75× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,810.4 | 3,312.2 | 1.75× faster |
| Array method: max | 1,024 elements | 686.3 | 391.2 | 1.75× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,881.3 | 5,058.9 | 1.76× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,469.0 | 9,949.9 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,546.6 | 7,145.4 | 1.76× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,395.0 | 88,920.3 | 1.76× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,517.1 | 862.5 | 1.76× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 426,954.1 | 242,595.8 | 1.76× faster |
| 3D vector addition | pre-existing rows | 399.2 | 226.7 | 1.76× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,095.1 | 2,891.8 | 1.76× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 6,910.3 | 3,920.2 | 1.76× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 17,388.4 | 9,863.1 | 1.76× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 44,843.9 | 25,436.4 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 12,725.3 | 7,217.5 | 1.76× faster |
| arcsinh | 3 elements | 409.5 | 232.3 | 1.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,410.3 | 799.7 | 1.76× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,000.5 | 1,133.5 | 1.76× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 436,098.1 | 247,092.7 | 1.76× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 4,178.2 | 2,367.0 | 1.77× faster |
| nvarray | 1,024 elements | 291.9 | 165.4 | 1.77× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,080,093.8 | 1,177,761.0 | 1.77× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 4,190.1 | 2,372.4 | 1.77× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,309.9 | 3,570.3 | 1.77× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 387,995.0 | 219,534.1 | 1.77× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,082.1 | 2,873.6 | 1.77× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,760.5 | 3,257.0 | 1.77× faster |
| size | 1,024 elements | 216.0 | 122.1 | 1.77× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 33,557.3 | 18,964.4 | 1.77× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,370.6 | 11,507.2 | 1.77× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,737.9 | 3,241.0 | 1.77× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 390,159.9 | 220,310.5 | 1.77× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,244.0 | 2,959.0 | 1.77× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 904.9 | 510.1 | 1.77× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,516.8 | 12,692.5 | 1.77× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,359,823.2 | 765,272.2 | 1.78× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,936.3 | 1,651.1 | 1.78× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 566.0 | 318.2 | 1.78× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,778.0 | 3,248.2 | 1.78× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,469.9 | 1,388.3 | 1.78× faster |
| zeros | 1,024 elements | 323.3 | 181.7 | 1.78× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,390.0 | 781.0 | 1.78× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,546.0 | 4,238.7 | 1.78× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,551.5 | 1,433.2 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,145.3 | 643.1 | 1.78× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,406.2 | 12,579.4 | 1.78× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 38,030.0 | 21,349.2 | 1.78× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,310.6 | 4,104.0 | 1.78× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 111,836.6 | 62,759.1 | 1.78× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,489.0 | 6,444.5 | 1.78× faster |
| size | 3 elements | 219.0 | 122.8 | 1.78× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,947.7 | 1,652.7 | 1.78× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,477.2 | 6,432.1 | 1.78× faster |
| zeros | 3 elements | 169.0 | 94.7 | 1.79× faster |
| 2D vector addition | pre-existing rows | 398.7 | 223.2 | 1.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 31,452.1 | 17,573.1 | 1.79× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,088,798.4 | 1,166,443.2 | 1.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,472.6 | 1,380.4 | 1.79× faster |
| Arguments: tobytes order | 512 × 3, float64 | 949.7 | 530.1 | 1.79× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 632.1 | 352.6 | 1.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,800.3 | 7,138.3 | 1.79× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,507.6 | 4,186.3 | 1.79× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 396,074.1 | 220,835.6 | 1.79× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,914.5 | 4,411.9 | 1.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 31,647.6 | 17,640.4 | 1.79× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 396,303.5 | 220,501.8 | 1.80× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,873.3 | 3,823.9 | 1.80× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,384.1 | 4,107.0 | 1.80× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,623.6 | 12,571.3 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 31,797.5 | 17,664.0 | 1.80× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 24,520.6 | 13,621.3 | 1.80× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,274.9 | 50,139.7 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 31,633.0 | 17,554.1 | 1.80× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 99,370.2 | 55,141.9 | 1.80× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 964.5 | 534.9 | 1.80× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 386,435.9 | 214,282.6 | 1.80× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,537.4 | 11,363.8 | 1.81× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 385,941.3 | 213,482.0 | 1.81× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 90,948.7 | 50,302.0 | 1.81× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 24,603.3 | 13,592.7 | 1.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 91,057.3 | 50,297.0 | 1.81× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 13,534.5 | 7,471.6 | 1.81× faster |
| integer operator.add | 1,024 elements, int64 | 704.0 | 388.6 | 1.81× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 91,143.3 | 50,276.3 | 1.81× faster |
| 3D vector subtraction | pre-existing rows | 396.7 | 218.4 | 1.82× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 113,128.5 | 62,274.4 | 1.82× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,227.7 | 1,775.7 | 1.82× faster |
| integer operator.subtract | 1,024 elements, int64 | 698.8 | 384.1 | 1.82× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 91,262.7 | 50,146.3 | 1.82× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,217.3 | 6,160.5 | 1.82× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,338.2 | 7,325.1 | 1.82× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,017.7 | 3,851.2 | 1.82× faster |
| integer add | 1,024 elements, int64 | 681.8 | 374.1 | 1.82× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,590.8 | 7,451.9 | 1.82× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,415.3 | 7,355.4 | 1.82× faster |
| 2D vector subtraction | pre-existing rows | 395.9 | 216.5 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,219.8 | 666.5 | 1.83× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,528.7 | 6,839.5 | 1.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.5 | 217.9 | 1.83× faster |
| frombuffer.writable | 3 elements | 240.2 | 131.0 | 1.83× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,249.0 | 1,771.8 | 1.83× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 13,711.1 | 7,476.9 | 1.83× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 462,197.0 | 251,982.2 | 1.83× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,405.0 | 7,306.7 | 1.83× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,398.0 | 7,295.7 | 1.84× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 5,778.6 | 3,146.5 | 1.84× faster |
| log1p | 3 elements | 391.4 | 213.1 | 1.84× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,796.8 | 3,699.0 | 1.84× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,406.3 | 7,296.0 | 1.84× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,158.4 | 629.9 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 871.2 | 473.7 | 1.84× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,464.4 | 6,775.5 | 1.84× faster |
| isinf | 1,024 elements | 603.5 | 327.6 | 1.84× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,029.7 | 20,083.8 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.7 | 216.2 | 1.84× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,267.0 | 1,770.8 | 1.84× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 36,951.2 | 20,013.7 | 1.85× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 36,993.7 | 20,015.2 | 1.85× faster |
| Arguments: repeat counts | 8 × 3, float64 | 914.0 | 494.1 | 1.85× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 5,797.5 | 3,131.6 | 1.85× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 722.5 | 390.2 | 1.85× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 37,141.3 | 20,049.3 | 1.85× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,338.1 | 721.9 | 1.85× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,615.8 | 7,345.6 | 1.85× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,871.0 | 2,627.5 | 1.85× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,638.4 | 7,355.8 | 1.85× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 492.8 | 265.8 | 1.85× faster |
| expm1 | 3 elements | 386.4 | 208.3 | 1.85× faster |
| not equal | 1,024 elements | 539.4 | 290.6 | 1.86× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 6,301.7 | 3,394.8 | 1.86× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,602.4 | 7,321.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,865.0 | 1,541.0 | 1.86× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 13,835.2 | 7,438.3 | 1.86× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,391.8 | 748.3 | 1.86× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 34,522.8 | 18,549.5 | 1.86× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 535.1 | 287.5 | 1.86× faster |
| arctan2 | 3 elements | 402.2 | 215.7 | 1.86× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,469.0 | 1,323.9 | 1.86× faster |
| log10 | 3 elements | 391.6 | 209.6 | 1.87× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 22,979.2 | 12,301.7 | 1.87× faster |
| greater | 1,024 elements | 546.3 | 292.3 | 1.87× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,572.1 | 7,260.8 | 1.87× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 751.8 | 402.1 | 1.87× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 5,805.0 | 3,102.2 | 1.87× faster |
| signbit | 1,024 elements | 548.7 | 293.1 | 1.87× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,576.8 | 6,711.4 | 1.87× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 5,785.1 | 3,086.7 | 1.87× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 35,835.4 | 19,109.2 | 1.88× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,546.4 | 6,689.6 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, int64, column-major input and output | 583.0 | 310.7 | 1.88× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,490.3 | 3,458.6 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 244.9 | 130.4 | 1.88× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,686.7 | 7,287.8 | 1.88× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 3,193.7 | 1,700.4 | 1.88× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 5,918.7 | 3,150.9 | 1.88× faster |
| sin out **Below 2.0×** | 8 elements | 427.9 | 227.7 | 1.88× faster |
| Column-major output: add | 99 × 331, int64, transposed | 13,964.5 | 7,426.7 | 1.88× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,165.5 | 619.8 | 1.88× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 544.9 | 289.7 | 1.88× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 7,538.1 | 4,005.1 | 1.88× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 5,852.2 | 3,108.2 | 1.88× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,583.0 | 840.0 | 1.88× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 3,203.8 | 1,699.6 | 1.89× faster |
| less | 1,024 elements | 541.3 | 286.9 | 1.89× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 704.4 | 373.3 | 1.89× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,963.6 | 2,097.9 | 1.89× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,366.1 | 17,126.9 | 1.89× faster |
| integer mod | 3 elements, int64 | 388.0 | 205.2 | 1.89× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,354.0 | 17,105.7 | 1.89× faster |
| integer remainder | 3 elements, int64 | 387.7 | 204.9 | 1.89× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,650.4 | 1,927.1 | 1.89× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 622,437.6 | 328,288.6 | 1.90× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 6,018.2 | 3,173.4 | 1.90× faster |
| log2 | 3 elements | 385.7 | 203.3 | 1.90× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,873.7 | 7,302.8 | 1.90× faster |
| arcsin | 3 elements | 381.2 | 200.5 | 1.90× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 509.2 | 267.7 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,186.1 | 623.4 | 1.90× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 6,924.9 | 3,637.9 | 1.90× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 24,413.8 | 12,824.6 | 1.90× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,558.1 | 1,343.1 | 1.90× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,167.9 | 612.9 | 1.91× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 744,752.6 | 390,763.6 | 1.91× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,625.0 | 4,000.2 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,814.6 | 1,476.3 | 1.91× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 966.4 | 506.6 | 1.91× faster |
| greater equal | 1,024 elements | 551.8 | 289.2 | 1.91× faster |
| log | 3 elements | 380.2 | 199.1 | 1.91× faster |
| empty | 1,024 elements | 220.6 | 115.5 | 1.91× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 4,830.0 | 2,527.6 | 1.91× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 25,043.7 | 13,101.6 | 1.91× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 748,417.2 | 391,403.6 | 1.91× faster |
| trunc | 1,024 elements | 687.9 | 359.7 | 1.91× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,321.5 | 3,305.0 | 1.91× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,616.3 | 1,890.5 | 1.91× faster |
| negative | 1,024 elements | 591.6 | 308.9 | 1.92× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 5,834.0 | 3,045.5 | 1.92× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 5,304.6 | 2,768.8 | 1.92× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,604.4 | 1,880.4 | 1.92× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 25,081.2 | 13,078.0 | 1.92× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,225.0 | 1,679.9 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,298.7 | 1,717.9 | 1.92× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 609.4 | 316.9 | 1.92× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 372,934.0 | 193,884.8 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,574.1 | 818.2 | 1.92× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,274.2 | 2,740.6 | 1.92× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 559.5 | 290.6 | 1.93× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 373,579.4 | 193,938.8 | 1.93× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,228.6 | 13,086.8 | 1.93× faster |
| arctan | 3 elements | 385.4 | 199.8 | 1.93× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 13,605.7 | 7,054.5 | 1.93× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,781.6 | 6,107.9 | 1.93× faster |
| exp | 3 elements | 382.4 | 198.2 | 1.93× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,253.2 | 1,166.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,023.0 | 1,562.2 | 1.94× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,165.6 | 12,995.8 | 1.94× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 917.5 | 473.7 | 1.94× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 7,031.6 | 3,628.2 | 1.94× faster |
| integer floor divide | 3 elements, int64 | 388.7 | 200.5 | 1.94× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,933.8 | 2,544.9 | 1.94× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 3,296.0 | 1,699.3 | 1.94× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 599.6 | 308.3 | 1.94× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,743.4 | 1,924.2 | 1.95× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,855.0 | 11,228.8 | 1.95× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 5,373.9 | 2,756.6 | 1.95× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 13,465.3 | 6,900.7 | 1.95× faster |
| Column-major output: add | 15 × 9, int64, transposed | 669.4 | 343.1 | 1.95× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 937.6 | 480.0 | 1.95× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,565.4 | 1,822.2 | 1.96× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 564.1 | 287.6 | 1.96× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,904.3 | 3,009.5 | 1.96× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 944.0 | 481.1 | 1.96× faster |
| integer subtract | 1,024 elements, int64 | 677.1 | 344.8 | 1.96× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,245.5 | 1,143.0 | 1.96× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 625.8 | 318.4 | 1.97× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,219.8 | 4,689.7 | 1.97× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 5,249.3 | 2,669.2 | 1.97× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,615.2 | 1,329.3 | 1.97× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 3,974.2 | 2,019.6 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 291.9 | 148.3 | 1.97× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,925.1 | 3,010.3 | 1.97× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 10,175.5 | 5,169.3 | 1.97× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,779.0 | 1,409.9 | 1.97× faster |
| empty like | 3 elements | 284.1 | 144.1 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,336.1 | 1,691.8 | 1.97× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,036.0 | 1,031.5 | 1.97× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,224.3 | 14,298.3 | 1.97× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 5,430.9 | 2,750.9 | 1.97× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 647.7 | 327.9 | 1.98× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 627.9 | 317.7 | 1.98× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 501.6 | 253.8 | 1.98× faster |
| Arguments: empty like shape | 8 × 3, float64 | 413.0 | 208.7 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,304.9 | 659.4 | 1.98× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,296.8 | 4,696.7 | 1.98× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,306.4 | 659.7 | 1.98× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 629.0 | 317.5 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.9 | 630.9 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,138.7 | 573.9 | 1.98× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 421.9 | 212.6 | 1.98× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,238.3 | 5,157.7 | 1.99× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 942.1 | 473.7 | 1.99× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 549.7 | 276.3 | 1.99× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,621.1 | 1,316.1 | 1.99× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,143.7 | 574.1 | 1.99× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 638.8 | 320.5 | 1.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,196.5 | 599.3 | 2.00× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 **Below 2.0×** | 4,097 elements | 3,801.2 | 1,904.1 | 2.00× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 446.6 | 223.5 | 2.00× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 616.7 | 308.6 | 2.00× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 749.0 | 374.7 | 2.00× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 5,025.9 | 2,513.6 | 2.00× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,252.4 | 5,124.2 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,285.8 | 642.3 | 2.00× faster |
| random.uniform | 1,024 elements | 7,872.0 | 3,931.9 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,387.4 | 693.0 | 2.00× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 560.3 | 279.8 | 2.00× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,892.3 | 103,264.5 | 2.00× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,896.7 | 103,266.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,009.3 | 1,501.6 | 2.00× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 579.7 | 289.0 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,266.8 | 631.3 | 2.01× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,621.5 | 808.0 | 2.01× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 539.8 | 268.9 | 2.01× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,516.0 | 755.3 | 2.01× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 14,163.1 | 7,055.4 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,138.4 | 566.8 | 2.01× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 340,125.2 | 169,338.8 | 2.01× faster |
| cumprod | 1,024 elements | 5,241.1 | 2,606.0 | 2.01× faster |
| Column-major output: less | 15 × 9, float64, transposed | 530.0 | 263.4 | 2.01× faster |
| isclose | 128 × 128, strided int64, broadcast column | 74,696.2 | 37,058.6 | 2.02× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 5,347.7 | 2,652.9 | 2.02× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,298.5 | 644.0 | 2.02× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 559.5 | 277.5 | 2.02× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 652.0 | 323.3 | 2.02× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 12,886.9 | 6,389.7 | 2.02× faster |
| Output reuse: absolute | 15 × 9, float64, column-major input and output | 447.8 | 221.9 | 2.02× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,144.9 | 567.1 | 2.02× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 583.0 | 288.8 | 2.02× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 657.6 | 325.5 | 2.02× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 941.8 | 466.1 | 2.02× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,235.1 | 1,106.0 | 2.02× faster |
| Column-major output: less | 16 × 8, float64, transposed | 600.5 | 297.1 | 2.02× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,369.6 | 5,128.1 | 2.02× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 12,589.3 | 6,223.3 | 2.02× faster |
| integer operator.power | 3 elements, int64 | 390.2 | 192.8 | 2.02× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,240.3 | 612.3 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,030.7 | 1,495.8 | 2.03× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.2 | 644.9 | 2.03× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 602.7 | 297.2 | 2.03× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,246.8 | 2,586.1 | 2.03× faster |
| integer multiply | 1,024 elements, int64 | 757.4 | 373.3 | 2.03× faster |
| concatenate | 1,024 elements | 1,091.0 | 537.7 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,040.0 | 1,498.2 | 2.03× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,053.2 | 2,488.9 | 2.03× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,292.0 | 635.5 | 2.03× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,368.7 | 1,655.4 | 2.03× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,823.6 | 1,878.6 | 2.04× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 480.8 | 236.1 | 2.04× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,311.4 | 643.5 | 2.04× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,272.9 | 624.5 | 2.04× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 16,764.1 | 8,220.1 | 2.04× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,333.1 | 653.6 | 2.04× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 5,601.9 | 2,743.0 | 2.04× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,636.0 | 1,780.2 | 2.04× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,230.8 | 8,431.7 | 2.04× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,255.3 | 613.7 | 2.05× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,644.2 | 2,269.4 | 2.05× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 31,535.6 | 15,408.9 | 2.05× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 578.9 | 282.7 | 2.05× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,903,783.6 | 929,412.6 | 2.05× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 369.2 | 180.2 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,022.0 | 1,474.6 | 2.05× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 3,199.8 | 1,561.3 | 2.05× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,892.1 | 1,899.0 | 2.05× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,632.8 | 6,160.0 | 2.05× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 31,406.5 | 15,307.4 | 2.05× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 614.7 | 299.6 | 2.05× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 10,776.2 | 5,249.2 | 2.05× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,085.4 | 9,781.8 | 2.05× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 31,893.5 | 15,522.4 | 2.05× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,277.6 | 8,406.8 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,627.6 | 791.4 | 2.06× faster |
| frombuffer | 3 elements | 256.3 | 124.6 | 2.06× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 452.7 | 220.0 | 2.06× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 10,695.6 | 5,196.1 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 450.9 | 219.0 | 2.06× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 638.2 | 309.6 | 2.06× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 5,405.9 | 2,622.1 | 2.06× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,953.3 | 1,917.5 | 2.06× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,916,291.8 | 2,384,180.0 | 2.06× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,316.5 | 638.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,104.8 | 1,504.4 | 2.06× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,330.5 | 644.7 | 2.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,260.7 | 610.8 | 2.06× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,957.2 | 1,916.4 | 2.06× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 616.5 | 298.6 | 2.06× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,192.7 | 2,514.3 | 2.07× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,529.6 | 5,096.7 | 2.07× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 14,012.8 | 6,779.1 | 2.07× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,758.4 | 6,167.9 | 2.07× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 91,379.4 | 44,118.3 | 2.07× faster |
| Arguments: interp boundaries | 512 elements | 3,136.7 | 1,513.7 | 2.07× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 10,234.4 | 4,937.8 | 2.07× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 728,893.4 | 351,642.6 | 2.07× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 31,591.5 | 15,222.6 | 2.08× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 73,279.3 | 35,303.7 | 2.08× faster |
| tan | 3 elements | 341.1 | 164.3 | 2.08× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,335.0 | 643.0 | 2.08× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,678.4 | 1,290.0 | 2.08× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 563.4 | 271.2 | 2.08× faster |
| ndim | 3 elements | 179.8 | 86.5 | 2.08× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 10,305.8 | 4,957.3 | 2.08× faster |
| arange: descending float | 576 elements | 809.6 | 389.3 | 2.08× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 91,038.7 | 43,765.7 | 2.08× faster |
| arange: fractional step | 576 elements | 810.6 | 389.6 | 2.08× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 13,934.0 | 6,697.0 | 2.08× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 73,245.0 | 35,184.7 | 2.08× faster |
| frombuffer | 1,024 elements | 256.0 | 123.0 | 2.08× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 91,079.0 | 43,733.3 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,070.0 | 1,473.6 | 2.08× faster |
| interp.periodic | 1,024 elements | 38,517.7 | 18,465.9 | 2.09× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,128.8 | 4,374.5 | 2.09× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,655.8 | 5,103.7 | 2.09× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,941.2 | 1,887.0 | 2.09× faster |
| ndim | 1,024 elements | 180.0 | 86.2 | 2.09× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,084,124.6 | 2,432,036.6 | 2.09× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 424,765.6 | 203,141.0 | 2.09× faster |
| arange: integer step | 576 elements | 686.0 | 328.0 | 2.09× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,342.1 | 641.7 | 2.09× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,265.1 | 604.3 | 2.09× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 91,043.0 | 43,479.0 | 2.09× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,766.5 | 1,321.1 | 2.09× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 937.9 | 447.9 | 2.09× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,664.0 | 2,227.0 | 2.09× faster |
| Column-major output: square | 99 × 331, float64, transposed | 11,028.2 | 5,264.3 | 2.09× faster |
| Output reuse: greater equal | 512 × 3, float64 | 736.2 | 351.1 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,101.4 | 525.2 | 2.10× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,388.3 | 4,951.0 | 2.10× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 14,007.3 | 6,674.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,277.6 | 2,038.0 | 2.10× faster |
| Arguments: interp period | 512 elements | 16,820.2 | 8,012.7 | 2.10× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 666.4 | 317.4 | 2.10× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 628.6 | 299.0 | 2.10× faster |
| cos | 3 elements | 341.8 | 162.5 | 2.10× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,840.9 | 6,100.3 | 2.10× faster |
| Arguments: full like array fill | 8 × 3, float64 | 872.2 | 414.4 | 2.11× faster |
| sin | 3 elements | 341.3 | 161.9 | 2.11× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 14,127.1 | 6,702.3 | 2.11× faster |
| Output reuse: add | 1,024 elements, packed float64 | 699.0 | 331.6 | 2.11× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 10,297.9 | 4,883.8 | 2.11× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,183.6 | 4,349.6 | 2.11× faster |
| Output reuse: greater | 512 × 3, float64 | 745.3 | 352.3 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,035.4 | 489.5 | 2.12× faster |
| Array method: flatten | 3 elements | 248.7 | 117.5 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,207.9 | 570.4 | 2.12× faster |
| integer maximum | 1,024 elements, int64 | 763.2 | 360.2 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,036.9 | 489.3 | 2.12× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 14,076.6 | 6,642.1 | 2.12× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 10,449.7 | 4,929.3 | 2.12× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 13,968.3 | 6,586.7 | 2.12× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,563.1 | 2,619.9 | 2.12× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,006.1 | 10,363.4 | 2.12× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,083.5 | 4,277.2 | 2.12× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 10,681.4 | 5,029.6 | 2.12× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 539.4 | 253.9 | 2.12× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 3,238.5 | 1,524.3 | 2.12× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 10,698.3 | 5,034.1 | 2.13× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 569.0 | 267.6 | 2.13× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 649.9 | 305.6 | 2.13× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 559.3 | 262.8 | 2.13× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,480.2 | 695.3 | 2.13× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 471.8 | 221.6 | 2.13× faster |
| pow | 3 elements | 409.5 | 192.3 | 2.13× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 507.2 | 238.0 | 2.13× faster |
| power | 3 elements | 409.8 | 192.3 | 2.13× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,293.7 | 1,544.7 | 2.13× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,209.6 | 567.0 | 2.13× faster |
| Output reuse: add | 99 × 331, float64, column-major input and output | 16,891.5 | 7,915.1 | 2.13× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 14,314.1 | 6,704.6 | 2.13× faster |
| column stack | 1,024 elements | 2,857.2 | 1,338.2 | 2.14× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 14,016.3 | 6,563.1 | 2.14× faster |
| Column-major output: square | 16 × 8, float64, transposed | 574.3 | 268.7 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,019.5 | 1,410.8 | 2.14× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,475.8 | 688.4 | 2.14× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,497.7 | 63,663.0 | 2.14× faster |
| floor divide | 1,024 elements | 8,988.4 | 4,190.5 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 790.6 | 368.5 | 2.15× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,604.0 | 63,659.7 | 2.15× faster |
| arccos | 3 elements | 337.5 | 157.2 | 2.15× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 811.1 | 377.0 | 2.15× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 538.7 | 250.4 | 2.15× faster |
| integer greater | 1,024 elements, int64 | 659.5 | 306.4 | 2.15× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,292.3 | 63,241.3 | 2.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,112.0 | 515.8 | 2.16× faster |
| integer less | 1,024 elements, int64 | 658.0 | 305.1 | 2.16× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,046,664.4 | 1,873,708.6 | 2.16× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 560.7 | 259.6 | 2.16× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,092.5 | 9,764.9 | 2.16× faster |
| operator.divmod | 3 elements | 953.5 | 441.4 | 2.16× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,934.9 | 1,820.4 | 2.16× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,669.3 | 63,207.0 | 2.16× faster |
| Array method: copy | 3 elements | 242.7 | 112.1 | 2.16× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 664.0 | 306.4 | 2.17× faster |
| unravel index | 3 elements | 796.6 | 367.4 | 2.17× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,827.7 | 2,223.9 | 2.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,291.0 | 6,582.6 | 2.17× faster |
| Arguments: empty like shape | 512 × 3, float64 | 478.9 | 220.5 | 2.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,108.4 | 510.3 | 2.17× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,617.0 | 9,950.5 | 2.17× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 307,460.2 | 141,522.6 | 2.17× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 12,392.5 | 5,702.1 | 2.17× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,481.5 | 9,883.2 | 2.17× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 307,451.0 | 141,437.0 | 2.17× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,441.1 | 1,582.4 | 2.17× faster |
| rint | 1,024 elements | 675.7 | 310.7 | 2.17× faster |
| integer less equal | 1,024 elements, int64 | 660.5 | 303.7 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 377.1 | 173.3 | 2.18× faster |
| integer greater equal | 1,024 elements, int64 | 664.6 | 305.3 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 945.0 | 433.9 | 2.18× faster |
| Array method: flatten | 1,024 elements | 414.1 | 190.1 | 2.18× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,623.9 | 4,876.5 | 2.18× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,794.4 | 8,622.3 | 2.18× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 24,254.6 | 11,127.2 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,391.8 | 638.3 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,155.1 | 529.5 | 2.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,112.5 | 509.9 | 2.18× faster |
| Output reuse: divide | 8 × 3, float64 | 538.9 | 246.9 | 2.18× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,826.9 | 837.0 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,043.3 | 477.9 | 2.18× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,371.2 | 1,086.0 | 2.18× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 316,371.4 | 144,878.4 | 2.18× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,802.8 | 9,978.4 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,274.3 | 1,955.2 | 2.19× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 17,106.7 | 7,822.7 | 2.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,547.8 | 9,851.2 | 2.19× faster |
| Array method: astype | 3 elements | 312.5 | 142.6 | 2.19× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 11,932.8 | 5,445.8 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,044.2 | 476.4 | 2.19× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,112,181.4 | 507,411.0 | 2.19× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 543.0 | 247.7 | 2.19× faster |
| integer operator.remainder | 3 elements, int64 | 410.4 | 187.2 | 2.19× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,013.2 | 7,756.7 | 2.19× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 560.9 | 255.7 | 2.19× faster |
| squared distance | 1,024 elements | 1,612.0 | 734.7 | 2.19× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,737.9 | 1,702.9 | 2.19× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 549.2 | 250.2 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,122.4 | 511.3 | 2.20× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,611.7 | 5,288.6 | 2.20× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 5,022.1 | 2,285.5 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,292.4 | 1,953.4 | 2.20× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 621.1 | 282.6 | 2.20× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 596.7 | 271.4 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,078.2 | 1,399.3 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,126.8 | 512.0 | 2.20× faster |
| integer divmod | 3 elements, int64 | 924.4 | 420.1 | 2.20× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 633.7 | 287.6 | 2.20× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 493.2 | 223.7 | 2.20× faster |
| Output reuse: degrees | 8 × 3, float64 | 343.0 | 155.4 | 2.21× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 63,185.9 | 28,624.0 | 2.21× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,763.2 | 1,701.7 | 2.21× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 127,168.3 | 57,499.0 | 2.21× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 16,843.5 | 7,614.2 | 2.21× faster |
| Arguments: bincount minlength | 8 elements | 471.2 | 213.0 | 2.21× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,934.5 | 1,776.5 | 2.21× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 764.6 | 345.0 | 2.22× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,408.5 | 1,085.7 | 2.22× faster |
| Arguments: transpose axes | 512 × 3, float64 | 488.0 | 219.9 | 2.22× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,989.0 | 1,797.4 | 2.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,236.9 | 4,155.0 | 2.22× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 17,181.9 | 7,726.8 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 944.6 | 424.7 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,120.6 | 503.3 | 2.23× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,359.3 | 1,059.8 | 2.23× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,619.7 | 2,074.9 | 2.23× faster |
| Arguments: astype dtype | 8 × 3, float64 | 340.2 | 152.7 | 2.23× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 10,811.0 | 4,851.9 | 2.23× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,341.2 | 1,050.5 | 2.23× faster |
| Array method: copy | 1,024 elements | 409.5 | 183.7 | 2.23× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 636.7 | 285.6 | 2.23× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,991.9 | 1,788.6 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,048.6 | 469.8 | 2.23× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 127,212.0 | 56,978.3 | 2.23× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,799.4 | 7,076.2 | 2.23× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 525.8 | 235.4 | 2.23× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,485.4 | 10,065.7 | 2.23× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 127,360.3 | 56,978.0 | 2.24× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,651.8 | 3,422.8 | 2.24× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 22,420.0 | 10,024.9 | 2.24× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 527.6 | 235.9 | 2.24× faster |
| Arguments: transpose axes | 8 × 3, float64 | 471.3 | 210.7 | 2.24× faster |
| searchsorted | 1,024 elements | 13,727.0 | 6,131.1 | 2.24× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 585.6 | 261.4 | 2.24× faster |
| fmax | 1,024 elements | 807.1 | 360.2 | 2.24× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,668.0 | 3,419.4 | 2.24× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 536.4 | 239.2 | 2.24× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 468.8 | 208.9 | 2.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,096.6 | 488.7 | 2.24× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,096.5 | 488.4 | 2.24× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 429.1 | 191.0 | 2.25× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 84,405.7 | 37,556.0 | 2.25× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 22,670.8 | 10,082.6 | 2.25× faster |
| concatenate | 3 elements | 584.3 | 259.8 | 2.25× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 127,782.3 | 56,805.4 | 2.25× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 881,363.4 | 391,734.0 | 2.25× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 557.9 | 247.8 | 2.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 948.7 | 421.2 | 2.25× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 584.2 | 259.3 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 488.1 | 2.25× faster |
| integer minimum | 1,024 elements, int64 | 758.4 | 336.5 | 2.25× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 29,495.4 | 13,082.8 | 2.25× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 32,769.7 | 14,524.8 | 2.26× faster |
| floor | 3 elements | 338.5 | 149.8 | 2.26× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,358.3 | 1,042.8 | 2.26× faster |
| fmin | 1,024 elements | 801.3 | 354.2 | 2.26× faster |
| 3D vector component-wise division | pre-existing rows | 386.0 | 170.5 | 2.26× faster |
| fromiter | 3 elements | 550.4 | 243.2 | 2.26× faster |
| degrees | 3 elements | 326.9 | 144.4 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,642.0 | 2,050.0 | 2.26× faster |
| Arguments: fromiter count | 8 Python integers | 675.5 | 298.2 | 2.27× faster |
| rad2deg | 3 elements | 327.1 | 144.4 | 2.27× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,806.3 | 10,048.1 | 2.27× faster |
| nanmax | 1,024 elements, finite/NaN | 2,777.0 | 1,223.2 | 2.27× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,113.9 | 4,010.7 | 2.27× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 72,732.4 | 31,981.0 | 2.27× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 618.6 | 271.9 | 2.28× faster |
| add | 1,024 elements | 722.1 | 316.7 | 2.28× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,209.7 | 4,037.6 | 2.28× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,709.6 | 1,625.9 | 2.28× faster |
| radians | 3 elements | 327.0 | 143.2 | 2.28× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 657.2 | 287.7 | 2.28× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 3,875.9 | 1,695.3 | 2.29× faster |
| argmax | 1,024 elements | 1,153.0 | 504.3 | 2.29× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,931.2 | 1,719.0 | 2.29× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 584.8 | 255.7 | 2.29× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 638.0 | 278.9 | 2.29× faster |
| integer operator.greater | 1,024 elements, int64 | 688.3 | 300.5 | 2.29× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,281.5 | 1,432.8 | 2.29× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,692.2 | 1,610.7 | 2.29× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,360.8 | 4,518.6 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,611.3 | 1,574.9 | 2.29× faster |
| reshape | 1,024 elements | 644.8 | 281.1 | 2.29× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 19,957.0 | 8,697.9 | 2.29× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,274.8 | 555.6 | 2.29× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 72,623.4 | 31,647.2 | 2.29× faster |
| deg2rad | 3 elements | 328.0 | 142.8 | 2.30× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 12,710.8 | 5,532.5 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 601.8 | 261.6 | 2.30× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 16,942.8 | 7,362.7 | 2.30× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,900.9 | 1,694.9 | 2.30× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 512.2 | 222.5 | 2.30× faster |
| integer operator.less | 1,024 elements, int64 | 684.4 | 297.3 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 602.3 | 261.6 | 2.30× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 595.6 | 258.7 | 2.30× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,336.1 | 580.1 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,121.2 | 486.8 | 2.30× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,751.7 | 1,628.2 | 2.30× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 11,020.3 | 4,781.0 | 2.31× faster |
| signbit | 3 elements | 373.2 | 161.9 | 2.31× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 175,411.1 | 76,080.7 | 2.31× faster |
| ceil | 3 elements | 338.2 | 146.7 | 2.31× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 19,951.6 | 8,647.8 | 2.31× faster |
| where(condition): 1d | 8 elements | 393.4 | 170.5 | 2.31× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 37,425.1 | 16,207.9 | 2.31× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,735.8 | 1,617.6 | 2.31× faster |
| Arguments: interp boundaries | 8 elements | 1,416.2 | 612.9 | 2.31× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,293,010.0 | 991,872.0 | 2.31× faster |
| hypot | 3 elements | 375.5 | 162.4 | 2.31× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,624.2 | 1,134.7 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,210.4 | 523.3 | 2.31× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,732.7 | 1,612.8 | 2.31× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,220.0 | 2,253.8 | 2.32× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,409.4 | 1,040.1 | 2.32× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 562.0 | 242.6 | 2.32× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 640.2 | 276.3 | 2.32× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 642.7 | 277.3 | 2.32× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 175,500.0 | 75,630.2 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,607.4 | 1,985.5 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,656.8 | 2,006.3 | 2.32× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 39,998.3 | 17,231.5 | 2.32× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,476.0 | 635.5 | 2.32× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 505.2 | 217.4 | 2.32× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 148,666.4 | 63,942.7 | 2.32× faster |
| 2D vector component-wise division | pre-existing rows | 385.5 | 165.7 | 2.33× faster |
| integer operator.less equal | 1,024 elements, int64 | 691.7 | 297.2 | 2.33× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,041.1 | 17,194.7 | 2.33× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,423.0 | 1,039.7 | 2.33× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,351.5 | 1,437.9 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,157.8 | 496.7 | 2.33× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,427.3 | 1,041.0 | 2.33× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,331.7 | 571.1 | 2.33× faster |
| sqrt out | 8 elements | 369.5 | 158.5 | 2.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 31,547.8 | 13,518.5 | 2.33× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 593.2 | 254.1 | 2.33× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 19,994.5 | 8,556.4 | 2.34× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,319,532.8 | 991,826.0 | 2.34× faster |
| integer operator.greater equal | 1,024 elements, int64 | 689.7 | 294.8 | 2.34× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,433.5 | 1,039.8 | 2.34× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 31,787.9 | 13,581.4 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,993.3 | 1,278.6 | 2.34× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,313.9 | 988.3 | 2.34× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 35,353.4 | 15,097.2 | 2.34× faster |
| isnan | 3 elements | 385.1 | 164.4 | 2.34× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 497.6 | 212.3 | 2.34× faster |
| rint | 3 elements | 373.5 | 159.3 | 2.34× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 19,984.7 | 8,524.3 | 2.34× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 652.6 | 278.3 | 2.34× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,616.3 | 9,637.6 | 2.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,371.6 | 4,419.2 | 2.35× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 150,595.3 | 64,138.3 | 2.35× faster |
| isnan | 1,024 elements | 578.3 | 246.0 | 2.35× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 91,076.3 | 38,713.0 | 2.35× faster |
| empty like | 1,024 elements | 344.7 | 146.4 | 2.35× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,005.9 | 16,975.7 | 2.36× faster |
| array | 3 elements | 318.9 | 135.3 | 2.36× faster |
| Output reuse: less | 512 × 3, float64 | 722.0 | 306.0 | 2.36× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 32,938.5 | 13,961.2 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,036.2 | 439.0 | 2.36× faster |
| fmin.different | 1,024 elements | 754.3 | 319.6 | 2.36× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 17,213.0 | 7,291.6 | 2.36× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,800.4 | 1,609.9 | 2.36× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,284.7 | 544.2 | 2.36× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,020.9 | 16,952.0 | 2.36× faster |
| isfinite | 3 elements | 385.4 | 163.2 | 2.36× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 37,064.3 | 15,689.8 | 2.36× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,222.7 | 517.5 | 2.36× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 91,423.6 | 38,693.7 | 2.36× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,469.5 | 16,267.4 | 2.36× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,061.5 | 15,670.4 | 2.37× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,716.7 | 1,570.9 | 2.37× faster |
| Output reuse: add | 8 × 3, float64 | 573.8 | 242.4 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 626.5 | 264.3 | 2.37× faster |
| Output reuse: less equal | 512 × 3, float64 | 721.6 | 304.4 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,777.6 | 2,015.4 | 2.37× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,972.7 | 5,471.3 | 2.37× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 33,004.5 | 13,919.0 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,127.5 | 475.5 | 2.37× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 745.5 | 314.0 | 2.37× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,043.5 | 439.5 | 2.37× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,737.0 | 1,573.5 | 2.37× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 617.1 | 259.8 | 2.38× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,762.4 | 1,583.2 | 2.38× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 86,169.7 | 36,256.7 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,716.9 | 1,983.6 | 2.38× faster |
| Array protocol: unpickle | 3 int64 elements | 2,775.7 | 1,166.9 | 2.38× faster |
| integer equal | 1,024 elements, int64 | 584.6 | 245.6 | 2.38× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,340.4 | 981.6 | 2.38× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,048.6 | 1,696.9 | 2.39× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 374,389.6 | 156,734.4 | 2.39× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,140.4 | 477.3 | 2.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 520.7 | 217.9 | 2.39× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,430.9 | 1,433.9 | 2.39× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 19,125.3 | 7,988.9 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 981.4 | 409.9 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,109.7 | 463.2 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,732.7 | 1,975.4 | 2.40× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,518.0 | 1,467.7 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,632.1 | 1,097.9 | 2.40× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,314.7 | 965.2 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,163.0 | 3,820.1 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,115.1 | 464.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,057.5 | 1,688.4 | 2.40× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 3,844.6 | 1,599.6 | 2.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,387.0 | 4,320.2 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,149.3 | 477.8 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,073.0 | 7,927.0 | 2.41× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 977.6 | 406.2 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 853.2 | 354.4 | 2.41× faster |
| atleast 1d | 3 elements | 245.9 | 102.1 | 2.41× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,837.1 | 762.7 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 854.2 | 354.6 | 2.41× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,899.4 | 3,694.0 | 2.41× faster |
| transpose | 1 × 3 | 370.9 | 153.8 | 2.41× faster |
| transpose | 16 × 64 | 371.4 | 154.0 | 2.41× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 30,504.7 | 12,638.0 | 2.41× faster |
| isinf | 3 elements | 385.2 | 159.6 | 2.41× faster |
| Output reuse: subtract | 8 × 3, float64 | 568.5 | 235.4 | 2.41× faster |
| logical and | 3 elements | 373.3 | 154.5 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,847.7 | 2,005.9 | 2.42× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 639.7 | 264.3 | 2.42× faster |
| isscalar | 3 elements | 680.5 | 281.1 | 2.42× faster |
| isscalar | 1,024 elements | 680.2 | 280.9 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,233.0 | 7,938.0 | 2.42× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 13,610.6 | 5,617.2 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,110.9 | 458.3 | 2.42× faster |
| right shift | 1,024 elements | 741.6 | 305.9 | 2.42× faster |
| shape | 1,024 elements | 202.9 | 83.7 | 2.42× faster |
| Output reuse: multiply | 8 × 3, float64 | 571.9 | 235.9 | 2.42× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,049.6 | 1,670.1 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,870.3 | 1,593.4 | 2.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,158.0 | 1,711.5 | 2.43× faster |
| atleast 1d | 1,024 elements | 246.0 | 101.2 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,179.5 | 3,771.4 | 2.43× faster |
| trunc | 3 elements | 380.3 | 156.3 | 2.43× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 631.5 | 259.4 | 2.43× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 401.4 | 164.9 | 2.43× faster |
| atleast 2d | 1,024 elements | 463.2 | 190.2 | 2.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,144.6 | 1,702.0 | 2.44× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,057.3 | 434.1 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,833.6 | 1,573.6 | 2.44× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 826.9 | 339.4 | 2.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,129.8 | 463.6 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,130.1 | 463.7 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,456.5 | 7,569.0 | 2.44× faster |
| shape | 3 elements | 203.1 | 83.2 | 2.44× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,995.0 | 1,636.5 | 2.44× faster |
| Output reuse: equal | 512 × 3, float64 | 744.9 | 305.1 | 2.44× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,716.4 | 3,979.3 | 2.44× faster |
| atleast 2d | 3 elements | 464.9 | 190.4 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.8 | 461.3 | 2.44× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,164.1 | 1,703.2 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,375.5 | 7,515.5 | 2.45× faster |
| bitwise not | 3 elements | 333.4 | 136.2 | 2.45× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,574.0 | 643.0 | 2.45× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,205.4 | 227,570.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,705.7 | 1,512.9 | 2.45× faster |
| Column-major output: add | 128 × 256, float64, transposed | 18,504.6 | 7,552.0 | 2.45× faster |
| Arguments: tile reps | 512 × 3, float64 | 11,738.8 | 4,786.4 | 2.45× faster |
| Output reuse: not equal | 512 × 3, float64 | 749.3 | 305.5 | 2.45× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 927.7 | 378.1 | 2.45× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,104.1 | 3,300.7 | 2.46× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 579.1 | 235.8 | 2.46× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,978.3 | 805.0 | 2.46× faster |
| integer negative | 3 elements, int64 | 333.6 | 135.7 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.6 | 462.6 | 2.46× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,053.1 | 3,274.2 | 2.46× faster |
| integer not equal | 1,024 elements, int64 | 604.6 | 245.8 | 2.46× faster |
| interp.unordered | 3 elements | 803.6 | 326.6 | 2.46× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,020.2 | 1,633.8 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,286.0 | 7,429.5 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 358.2 | 145.5 | 2.46× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,304,454.6 | 935,939.6 | 2.46× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,039.3 | 225,738.8 | 2.46× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 182,767.7 | 74,133.5 | 2.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,859.0 | 1,970.5 | 2.47× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,088.2 | 3,279.4 | 2.47× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 382,333.2 | 154,874.3 | 2.47× faster |
| Column-major output: add | 99 × 331, float64, transposed | 18,687.3 | 7,565.7 | 2.47× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,782.5 | 3,957.5 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,044.5 | 2,040.0 | 2.47× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,307.5 | 2,145.6 | 2.47× faster |
| Output reuse: square | 99 × 331, float64, column-major input and output | 10,803.5 | 4,366.8 | 2.47× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,049.7 | 424.2 | 2.47× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,070.5 | 17,397.0 | 2.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,453.9 | 587.2 | 2.48× faster |
| outer | 1,024 elements | 11,555.7 | 4,667.0 | 2.48× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,159.8 | 3,294.4 | 2.48× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,177.3 | 475.3 | 2.48× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 743.0 | 299.9 | 2.48× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,015.1 | 17,341.4 | 2.48× faster |
| invert | 3 elements | 333.2 | 134.3 | 2.48× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,128.4 | 17,381.9 | 2.48× faster |
| where(condition): 2d | 512 × 2 | 5,526.1 | 2,226.7 | 2.48× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,913.4 | 3,187.9 | 2.48× faster |
| bitwise and | 1,024 elements | 626.4 | 252.3 | 2.48× faster |
| bitwise invert | 3 elements | 333.6 | 134.3 | 2.48× faster |
| bitwise xor | 1,024 elements | 630.1 | 253.4 | 2.49× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 706,502.4 | 284,120.6 | 2.49× faster |
| Arguments: bincount weights | 8 elements | 526.7 | 211.5 | 2.49× faster |
| copysign | 3 elements | 406.0 | 163.0 | 2.49× faster |
| logical and | 1,024 elements | 1,597.0 | 640.7 | 2.49× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 941.5 | 377.7 | 2.49× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,216.5 | 17,334.5 | 2.49× faster |
| arange: float stop | 576 elements | 755.5 | 303.0 | 2.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,321.5 | 1,733.1 | 2.49× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,115,178.4 | 848,148.6 | 2.49× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 880.2 | 352.9 | 2.49× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,479.9 | 2,196.1 | 2.50× faster |
| Output reuse: radians | 8 × 3, float64 | 341.6 | 136.9 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,994.5 | 1,597.4 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 930.4 | 371.9 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 926.9 | 369.8 | 2.51× faster |
| diagonal | 32 × 32 | 599.0 | 238.7 | 2.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,754.5 | 6,674.2 | 2.51× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,841.9 | 6,703.0 | 2.51× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 185,314.3 | 73,649.2 | 2.52× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,571.6 | 3,008.1 | 2.52× faster |
| diagonal | 1 × 3 | 601.2 | 238.8 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,537.5 | 7,757.0 | 2.52× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 61,168.4 | 24,285.0 | 2.52× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 18,777.3 | 7,449.3 | 2.52× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,014.6 | 15,872.9 | 2.52× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,030.4 | 805.4 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,207.4 | 478.8 | 2.52× faster |
| operator.floordiv | 3 elements | 418.2 | 165.7 | 2.52× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,025.2 | 14,667.4 | 2.52× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,023.3 | 15,854.1 | 2.52× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 37,025.6 | 14,660.5 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,227.1 | 485.8 | 2.53× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 381,375.6 | 150,960.2 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,044.2 | 413.3 | 2.53× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 425,562.0 | 168,399.4 | 2.53× faster |
| frombuffer.offset | 3 elements | 480.8 | 190.2 | 2.53× faster |
| maximum | 1,024 elements | 657.8 | 260.2 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.1 | 415.0 | 2.53× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 383,630.0 | 151,595.1 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,148.2 | 453.4 | 2.53× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 40,020.8 | 15,795.1 | 2.53× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 37,188.5 | 14,672.0 | 2.53× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 560,107.8 | 220,829.2 | 2.54× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,284.0 | 506.2 | 2.54× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 557,792.8 | 219,759.4 | 2.54× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,264.9 | 498.0 | 2.54× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,043,965.4 | 410,835.2 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,179.9 | 2,038.4 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,370.5 | 7,619.5 | 2.54× faster |
| minimum | 1,024 elements | 655.6 | 257.6 | 2.54× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 746.0 | 293.0 | 2.55× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,143.9 | 14,584.5 | 2.55× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 175,409.9 | 68,853.5 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,176.0 | 461.5 | 2.55× faster |
| Output reuse: square | 512 × 3, float64 | 699.9 | 274.5 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,122.0 | 1,224.3 | 2.55× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 605,877.0 | 237,477.6 | 2.55× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,750.7 | 1,469.8 | 2.55× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,685.4 | 2,619.5 | 2.55× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,536.2 | 1,384.5 | 2.55× faster |
| Output reuse: isnan | 512 × 3, float64 | 578.3 | 226.4 | 2.55× faster |
| interp | 3 elements | 821.1 | 321.1 | 2.56× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 8,324.0 | 3,254.7 | 2.56× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 19,342.9 | 7,562.9 | 2.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,168.3 | 456.8 | 2.56× faster |
| integer operator.absolute | 1,024 elements, int64 | 644.9 | 252.0 | 2.56× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,720.2 | 2,625.9 | 2.56× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,485.0 | 3,315.2 | 2.56× faster |
| Output reuse: invert | 512 × 3, int64 | 662.0 | 258.6 | 2.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,169.8 | 456.9 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,171.0 | 457.0 | 2.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,209.9 | 2,032.2 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 790.2 | 308.2 | 2.56× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 40,165.0 | 15,662.0 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,213.9 | 2,033.0 | 2.56× faster |
| reshape | 3 elements | 664.0 | 258.9 | 2.56× faster |
| where | 1,024 elements | 1,745.3 | 680.5 | 2.56× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 175,517.0 | 68,406.9 | 2.57× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,436.5 | 2,118.5 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 928.6 | 361.4 | 2.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,316.0 | 2,068.5 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,186.9 | 461.8 | 2.57× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,424.6 | 3,277.3 | 2.57× faster |
| count nonzero | 16,384 values, packed bool | 1,019.6 | 396.6 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,162.0 | 2,005.2 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,602.7 | 1,399.3 | 2.57× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,967.5 | 3,482.0 | 2.58× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,643.2 | 1,414.2 | 2.58× faster |
| bincount | 3 elements | 380.3 | 147.6 | 2.58× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 382,820.9 | 148,458.3 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,878.0 | 7,306.5 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 766.9 | 296.8 | 2.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,559.3 | 6,406.3 | 2.58× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 784.5 | 303.5 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 791.3 | 306.1 | 2.59× faster |
| squared length | 16,384 values, packed bool | 1,020.1 | 394.5 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,931.1 | 7,320.5 | 2.59× faster |
| all | 1,024 elements | 2,187.8 | 845.8 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,187.6 | 459.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,794.0 | 6,871.5 | 2.59× faster |
| frombuffer.offset | 1,024 elements | 492.5 | 190.1 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,675.5 | 6,823.0 | 2.59× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,902.6 | 734.4 | 2.59× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 715.8 | 276.2 | 2.59× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,728.4 | 4,139.6 | 2.59× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,052.1 | 17,356.6 | 2.60× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,192.7 | 458.9 | 2.60× faster |
| integer operator.equal | 1,024 elements, int64 | 618.2 | 237.6 | 2.60× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,149.2 | 17,350.5 | 2.60× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,048.6 | 3,473.9 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 798.1 | 306.3 | 2.61× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,350.9 | 518.0 | 2.61× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 381,747.4 | 146,381.1 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 854.7 | 327.7 | 2.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,867.0 | 6,463.5 | 2.61× faster |
| fabs | 3 elements | 377.2 | 144.5 | 2.61× faster |
| integer divide | 3 elements, int64 | 821.6 | 314.7 | 2.61× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,620.9 | 4,450.9 | 2.61× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,489.8 | 1,336.5 | 2.61× faster |
| integer true divide | 3 elements, int64 | 822.1 | 314.7 | 2.61× faster |
| sign | 3 elements | 341.2 | 130.5 | 2.61× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,827.0 | 2,229.2 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,172.9 | 448.6 | 2.61× faster |
| in-place true divide | 1,024 elements | 1,691.0 | 646.0 | 2.62× faster |
| nanmin | 1,024 elements, finite/NaN | 2,793.5 | 1,067.1 | 2.62× faster |
| integer absolute | 3 elements, int64 | 330.0 | 126.0 | 2.62× faster |
| integer abs | 3 elements, int64 | 330.1 | 126.0 | 2.62× faster |
| squeeze | 1 × 3 | 285.7 | 109.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,232.0 | 7,336.6 | 2.62× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 56,098.1 | 21,390.1 | 2.62× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 28,800.2 | 10,980.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,263.9 | 2,006.6 | 2.62× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 579,407.8 | 220,741.6 | 2.62× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,104.8 | 2,705.2 | 2.63× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 643,244.0 | 244,890.2 | 2.63× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 936.8 | 356.2 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,807.9 | 1,066.6 | 2.63× faster |
| result type | 3 elements | 192.7 | 73.2 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 954.0 | 362.0 | 2.64× faster |
| result type | 1,024 elements | 192.8 | 73.1 | 2.64× faster |
| in-place right shift | 1,024 elements | 1,309.0 | 496.5 | 2.64× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,981.4 | 1,509.4 | 2.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 936.5 | 354.9 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,478.0 | 7,003.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,341.9 | 1,643.1 | 2.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,471.3 | 1,692.0 | 2.64× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 20,196.6 | 7,640.4 | 2.64× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 760.2 | 287.6 | 2.64× faster |
| where(condition): 2d | 8 × 2 | 693.1 | 262.1 | 2.64× faster |
| where(condition): 1d | 512 elements | 1,506.6 | 569.6 | 2.64× faster |
| copysign | 1,024 elements | 1,324.6 | 500.4 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 848.5 | 320.5 | 2.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,132.7 | 427.4 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,581.5 | 7,010.5 | 2.65× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.4 | 433.8 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 854.1 | 322.0 | 2.65× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 848.7 | 320.0 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,244.9 | 469.2 | 2.65× faster |
| in-place floor divide | 3 elements | 968.5 | 365.0 | 2.65× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,809,016.6 | 681,596.0 | 2.65× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 56,938.1 | 21,451.1 | 2.65× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 381,244.2 | 143,457.4 | 2.66× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,312.8 | 1,246.5 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 954.9 | 359.2 | 2.66× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 624.8 | 235.0 | 2.66× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 709.4 | 266.8 | 2.66× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,068.0 | 3,410.2 | 2.66× faster |
| Output reuse: concatenate | 8 × 3, float64 | 701.7 | 263.8 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,373.0 | 9,533.0 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 871.9 | 327.4 | 2.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,920.8 | 1,471.4 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,164.0 | 436.8 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,350.0 | 1,256.5 | 2.67× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,415.1 | 2,405.6 | 2.67× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,319.4 | 869.1 | 2.67× faster |
| bitwise or | 1,024 elements | 627.9 | 235.2 | 2.67× faster |
| integer positive | 3 elements, int64 | 327.8 | 122.7 | 2.67× faster |
| square | 1,024 elements | 685.2 | 256.5 | 2.67× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,824,371.2 | 682,815.2 | 2.67× faster |
| Arguments: diag offset | 512 × 3, float64 | 922.3 | 345.2 | 2.67× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,542.8 | 951.1 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,098.0 | 1,532.5 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,547.0 | 2,074.0 | 2.67× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,289.9 | 1,977.4 | 2.68× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,151.3 | 430.3 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,255.5 | 1,589.5 | 2.68× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 945.5 | 353.1 | 2.68× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,412.3 | 527.1 | 2.68× faster |
| flip | 3 elements | 409.1 | 152.7 | 2.68× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,152.1 | 2,669.0 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,551.5 | 2,069.5 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,226.4 | 457.2 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,544.0 | 9,149.0 | 2.68× faster |
| matmul | 1,024 elements | 873.7 | 325.6 | 2.68× faster |
| flip | 1,024 elements | 408.9 | 152.3 | 2.68× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,736.0 | 646.5 | 2.69× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 13,835.5 | 5,146.6 | 2.69× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,011.7 | 376.3 | 2.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,152.3 | 428.5 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 629.8 | 234.1 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 630.0 | 234.2 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,638.0 | 9,154.0 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,621.1 | 1,716.8 | 2.69× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 648.9 | 240.8 | 2.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,152.7 | 427.7 | 2.70× faster |
| nonzero | 3 elements | 523.2 | 194.0 | 2.70× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,960.3 | 2,951.1 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 409.8 | 151.9 | 2.70× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,068.7 | 395.8 | 2.70× faster |
| around.decimals | 3 elements | 2,238.4 | 828.9 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,731.2 | 1,381.4 | 2.70× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 381,427.5 | 141,119.5 | 2.70× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,332.2 | 1,602.7 | 2.70× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,720.2 | 12,474.2 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,349.5 | 1,239.0 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,221.4 | 451.7 | 2.70× faster |
| multiply | 1,024 elements | 803.1 | 296.8 | 2.71× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,609.2 | 2,811.5 | 2.71× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,249.5 | 461.5 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,632.5 | 2,078.0 | 2.71× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 13,947.0 | 5,142.8 | 2.71× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,074.7 | 396.3 | 2.71× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,943.8 | 1,453.0 | 2.71× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,247.1 | 459.5 | 2.71× faster |
| isclose | 128 × 128, strided float64, broadcast column | 72,228.7 | 26,602.5 | 2.72× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,837.3 | 1,044.9 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,505.9 | 1,658.7 | 2.72× faster |
| positive | 3 elements | 334.5 | 123.1 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,602.0 | 8,663.5 | 2.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,751.9 | 1,009.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,682.5 | 2,083.0 | 2.73× faster |
| logical and: int64 / int scalar first | 10,000 elements | 13,935.8 | 5,107.9 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,282.5 | 1,203.0 | 2.73× faster |
| Arguments: diag offset | 8 × 3, float64 | 906.1 | 332.0 | 2.73× faster |
| maximum | 3 elements | 380.5 | 139.4 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,160.8 | 425.3 | 2.73× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,130.3 | 2,978.6 | 2.73× faster |
| sqrt | 3 elements | 327.1 | 119.8 | 2.73× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,673.0 | 612.5 | 2.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,217.3 | 1,543.8 | 2.73× faster |
| Output reuse: vecdot | 8 × 3, float64 | 786.6 | 287.7 | 2.73× faster |
| fmax | 3 elements | 436.6 | 159.7 | 2.73× faster |
| minimum | 3 elements | 380.7 | 139.2 | 2.73× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,874.8 | 1,050.9 | 2.74× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,764.3 | 644.8 | 2.74× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 29,907.2 | 10,926.9 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,209.5 | 441.9 | 2.74× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,928.6 | 704.0 | 2.74× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 209,882.9 | 76,563.7 | 2.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,217.7 | 1,537.8 | 2.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,238.6 | 2,638.6 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 957.1 | 348.3 | 2.75× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,633.0 | 5,324.3 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,168.2 | 425.0 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,131.5 | 1,502.8 | 2.75× faster |
| operator.right shift | 1,024 elements | 832.4 | 302.6 | 2.75× faster |
| logical and: int64 / int scalar | 10,000 elements | 13,988.8 | 5,085.8 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 798.1 | 290.1 | 2.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,775.8 | 645.4 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,699.5 | 8,249.1 | 2.75× faster |
| true divide | 3 elements | 359.9 | 130.8 | 2.75× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,242.8 | 2,267.8 | 2.75× faster |
| arange | 3 elements | 377.3 | 137.0 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 948.0 | 344.2 | 2.75× faster |
| arange | 1,024 elements | 680.4 | 247.0 | 2.75× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,031.5 | 1,463.4 | 2.75× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 881.1 | 319.8 | 2.76× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 538,487.6 | 195,419.4 | 2.76× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,942.9 | 3,245.4 | 2.76× faster |
| divide | 3 elements | 360.4 | 130.8 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,355.5 | 9,198.5 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,039.8 | 1,465.1 | 2.76× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,924.5 | 1,423.1 | 2.76× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 538,586.7 | 195,292.6 | 2.76× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,467.5 | 1,255.6 | 2.76× faster |
| round.decimals | 3 elements | 2,288.2 | 828.5 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,397.0 | 1,229.5 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,134.0 | 8,733.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,378.3 | 1,584.0 | 2.76× faster |
| left shift | 1,024 elements | 715.3 | 258.7 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,191.0 | 8,747.5 | 2.77× faster |
| allclose | 128 × 128, strided float64, broadcast column | 74,525.8 | 26,938.9 | 2.77× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 803.1 | 290.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,153.1 | 1,499.7 | 2.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 668.1 | 241.1 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,836.0 | 6,437.5 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,161.5 | 419.1 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,326.0 | 9,499.5 | 2.77× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,983.6 | 3,239.3 | 2.77× faster |
| fmin | 3 elements | 446.1 | 160.8 | 2.77× faster |
| fliplr | 3 elements | 351.9 | 126.8 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,162.9 | 1,500.6 | 2.77× faster |
| floor divide | 3 elements | 390.4 | 140.7 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 977.7 | 352.2 | 2.78× faster |
| fliplr | 1,024 elements | 351.9 | 126.6 | 2.78× faster |
| Output reuse: logical not | 8 × 3, float64 | 341.8 | 123.0 | 2.78× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 683.1 | 245.7 | 2.78× faster |
| invert | 1,024 elements | 561.1 | 201.8 | 2.78× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 2,739.1 | 984.6 | 2.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,792.8 | 644.3 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 961.9 | 345.4 | 2.79× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,902,682.4 | 1,401,094.4 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,217.4 | 1,514.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,180.9 | 1,500.6 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,956.9 | 1,420.2 | 2.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 658.9 | 236.4 | 2.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,229.9 | 441.0 | 2.79× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,845.4 | 2,095.9 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,916.9 | 1,404.3 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 966.9 | 346.2 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 685.9 | 245.4 | 2.80× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,764.5 | 16,361.7 | 2.80× faster |
| vecdot | 1,024 elements | 797.3 | 284.9 | 2.80× faster |
| logical and: int64 / float scalar | 576 elements | 1,774.8 | 634.1 | 2.80× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,267.0 | 2,238.7 | 2.80× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 15,444.3 | 5,517.0 | 2.80× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,308.9 | 2,964.6 | 2.80× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,718.5 | 3,109.3 | 2.80× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,798,936.6 | 997,555.0 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 959.3 | 341.2 | 2.81× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,533.0 | 2,677.5 | 2.81× faster |
| bitwise not | 1,024 elements | 554.9 | 197.2 | 2.81× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 214,555.4 | 76,238.5 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 959.8 | 341.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,517.0 | 1,248.6 | 2.82× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,363.4 | 483.6 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 978.0 | 346.6 | 2.82× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 90,467.4 | 32,059.6 | 2.82× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,861.6 | 1,013.7 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,194.3 | 423.0 | 2.82× faster |
| logical and: int64 / float scalar first | 576 elements | 1,797.6 | 635.9 | 2.83× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,410.9 | 852.7 | 2.83× faster |
| integer minimum | 3 elements, int64 | 371.9 | 131.5 | 2.83× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,998.1 | 6,364.1 | 2.83× faster |
| Array protocol: pickle | 3 int64 elements | 4,069.9 | 1,438.6 | 2.83× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 897.5 | 317.2 | 2.83× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,122.7 | 396.7 | 2.83× faster |
| integer maximum | 3 elements, int64 | 372.8 | 131.6 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,283.8 | 1,512.9 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,384.4 | 1,548.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,368.2 | 1,541.6 | 2.83× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 91,066.1 | 32,132.2 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,159.9 | 409.2 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,262.0 | 1,502.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 967.8 | 341.1 | 2.84× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,917.3 | 1,027.9 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,260.5 | 8,546.5 | 2.84× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,850,481.4 | 1,004,120.4 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,012.9 | 1,413.5 | 2.84× faster |
| bitwise invert | 1,024 elements | 554.0 | 195.1 | 2.84× faster |
| dot | 1,024 elements | 662.2 | 233.2 | 2.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,565.1 | 2,311.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,461.0 | 1,218.0 | 2.84× faster |
| Output reuse: sqrt | 8 × 3, float64 | 315.5 | 111.0 | 2.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,761.7 | 971.4 | 2.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,980,189.4 | 1,397,901.8 | 2.85× faster |
| negative | 3 elements | 343.2 | 120.5 | 2.85× faster |
| Output reuse: sign | 512 × 3, float64 | 1,663.9 | 584.2 | 2.85× faster |
| abs | 3 elements | 342.5 | 120.2 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,467.5 | 8,238.5 | 2.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,264.5 | 4,656.5 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 354.0 | 124.3 | 2.85× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 663.8 | 233.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,285.7 | 1,504.1 | 2.85× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 972.1 | 341.1 | 2.85× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,144.2 | 401.0 | 2.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,362.5 | 6,434.5 | 2.85× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 17,965.3 | 6,294.7 | 2.85× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 634.1 | 222.1 | 2.86× faster |
| absolute | 3 elements | 343.4 | 120.3 | 2.86× faster |
| 3D vector absolute value | pre-existing rows | 343.5 | 120.2 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,660.0 | 2,330.0 | 2.86× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 212,504.1 | 74,290.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,196.9 | 418.3 | 2.86× faster |
| integer operator.invert | 3 elements, int64 | 353.1 | 123.4 | 2.86× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,121.6 | 3,186.6 | 2.86× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,424.4 | 846.9 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,194.5 | 7,752.0 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,076.9 | 376.0 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,516.0 | 528.8 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,067.0 | 372.1 | 2.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,187.7 | 414.2 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,663.6 | 2,323.5 | 2.87× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 945.2 | 329.5 | 2.87× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 39,967.3 | 13,923.0 | 2.87× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 985.2 | 343.2 | 2.87× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,863,264.6 | 2,041,931.2 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,359.5 | 7,786.5 | 2.87× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 4,686.0 | 1,631.5 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,654.0 | 2,316.5 | 2.87× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,816.5 | 631.6 | 2.88× faster |
| logical xor | 1,024 elements | 1,595.4 | 553.9 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,348.5 | 1,509.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,113.9 | 9,057.5 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,055.2 | 1,406.3 | 2.88× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 46,740.4 | 16,206.9 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 969.9 | 336.2 | 2.89× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 46,790.4 | 16,206.7 | 2.89× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,434.9 | 843.3 | 2.89× faster |
| 2D vector absolute value | pre-existing rows | 344.2 | 119.2 | 2.89× faster |
| hypot | 1,024 elements | 9,075.7 | 3,143.0 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,068.5 | 370.0 | 2.89× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,823.3 | 631.1 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,074.0 | 371.5 | 2.89× faster |
| logical not | 3 elements | 335.8 | 116.1 | 2.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,077.5 | 372.1 | 2.90× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,444.1 | 844.1 | 2.90× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,397.8 | 2,208.8 | 2.90× faster |
| column stack | 3 elements | 1,697.9 | 585.8 | 2.90× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 690.0 | 237.8 | 2.90× faster |
| Output reuse: rint | 8 × 3, float64 | 317.5 | 109.3 | 2.90× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 215,596.3 | 74,214.5 | 2.91× faster |
| count nonzero | 3 elements | 292.1 | 100.5 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,961.0 | 8,245.5 | 2.91× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 382,976.4 | 131,764.8 | 2.91× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,136.5 | 391.0 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,076.8 | 370.4 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,204.8 | 414.4 | 2.91× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,871.0 | 71,129.9 | 2.91× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,150.9 | 5,204.7 | 2.91× faster |
| random.rand | 3 elements | 543.6 | 186.6 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,920.0 | 8,210.9 | 2.91× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,864.6 | 70,913.2 | 2.92× faster |
| Output reuse: sign | 8 × 3, float64 | 347.7 | 119.1 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,589.5 | 1,228.9 | 2.92× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 978,200.6 | 334,827.3 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,928.4 | 1,001.6 | 2.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,594.5 | 1,229.0 | 2.92× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,298.1 | 1,811.2 | 2.93× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 685.6 | 234.2 | 2.93× faster |
| Array protocol: contains | 1,024 int64 elements | 1,669.0 | 570.0 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,243.3 | 424.2 | 2.93× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,118.5 | 381.6 | 2.93× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,179.3 | 402.1 | 2.93× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 946.9 | 322.8 | 2.93× faster |
| operator.matmul | 1,024 elements | 858.6 | 292.6 | 2.93× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,952,751.0 | 2,027,782.6 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,191.5 | 405.5 | 2.94× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 150,228.3 | 51,020.7 | 2.94× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 936.8 | 318.0 | 2.95× faster |
| around.decimals | 1,024 elements | 3,645.7 | 1,237.0 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 953.9 | 323.6 | 2.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,648.5 | 5,983.8 | 2.95× faster |
| integer operator.true divide | 3 elements, int64 | 842.9 | 285.7 | 2.95× faster |
| Arguments: bincount weights | 512 elements | 1,057.7 | 358.3 | 2.95× faster |
| Output reuse: floor | 8 × 3, float64 | 329.7 | 111.6 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,293.5 | 4,496.5 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,425.1 | 1,496.3 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 945.6 | 319.5 | 2.96× faster |
| logical not | 1,024 elements | 1,070.7 | 361.5 | 2.96× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,088.6 | 1,717.9 | 2.96× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 150,636.7 | 50,849.0 | 2.96× faster |
| sort | 64 × 64, bool, strided axis 0 | 21,242.7 | 7,170.4 | 2.96× faster |
| sign | 1,024 elements | 1,196.1 | 403.7 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,579.0 | 2,220.0 | 2.96× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,706.3 | 575.5 | 2.97× faster |
| logical xor | 3 elements | 371.0 | 125.0 | 2.97× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 151,227.7 | 50,914.4 | 2.97× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,358.0 | 457.2 | 2.97× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,189.3 | 1,409.9 | 2.97× faster |
| round.decimals | 1,024 elements | 3,720.3 | 1,251.5 | 2.97× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 298,699.8 | 100,472.4 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,446.0 | 2,838.0 | 2.98× faster |
| Output reuse: signbit | 8 × 3, float64 | 322.0 | 108.1 | 2.98× faster |
| Output reuse: ceil | 8 × 3, float64 | 329.7 | 110.7 | 2.98× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,793.3 | 5,972.0 | 2.98× faster |
| diff | 1,024 elements | 2,466.9 | 827.2 | 2.98× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,423.1 | 2,153.2 | 2.98× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,534.7 | 514.3 | 2.98× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,563.5 | 1,194.0 | 2.98× faster |
| sort | 3 elements, non-monotonic | 819.2 | 274.3 | 2.99× faster |
| operator.xor | 1,024 elements | 716.6 | 239.9 | 2.99× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 152,073.0 | 50,913.3 | 2.99× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,149.6 | 2,728.0 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,343.0 | 448.5 | 2.99× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,069.2 | 357.0 | 3.00× faster |
| Arguments: take clip | 512 × 3, float64 | 2,550.0 | 851.3 | 3.00× faster |
| Output reuse: clip | 512 × 3, float64 | 2,445.2 | 816.1 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,738.1 | 2,248.0 | 3.00× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,814.4 | 2,605.1 | 3.00× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,683.0 | 561.0 | 3.00× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 477,231.9 | 158,996.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,218.6 | 1,404.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,069.4 | 355.9 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,208.5 | 1,732.0 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 350.5 | 116.5 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 972.4 | 323.2 | 3.01× faster |
| inner | 1,024 elements | 859.5 | 285.6 | 3.01× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,185.9 | 393.9 | 3.01× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 253,922,626.4 | 84,319,874.2 | 3.01× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 741.6 | 246.2 | 3.01× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,707.3 | 1,562.7 | 3.01× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 539,433.6 | 178,967.8 | 3.01× faster |
| Arguments: unique equal nan | 512 elements | 10,910.0 | 3,619.1 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,140.2 | 377.9 | 3.02× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 298,492.6 | 98,910.4 | 3.02× faster |
| array equal | 1,024 elements | 1,614.0 | 534.7 | 3.02× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,852.1 | 2,600.3 | 3.02× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 735.8 | 243.6 | 3.02× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 539,778.6 | 178,640.8 | 3.02× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,858.4 | 2,600.5 | 3.02× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,063.5 | 351.9 | 3.02× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,321.5 | 2,752.7 | 3.02× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 480,303.3 | 158,795.0 | 3.02× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,723.7 | 2,552.5 | 3.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,508.1 | 1,159.3 | 3.03× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 639.4 | 211.3 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 977.8 | 323.0 | 3.03× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,182.1 | 1,050.7 | 3.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,377.5 | 2,763.0 | 3.03× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,066.9 | 351.7 | 3.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,497.5 | 1,152.7 | 3.03× faster |
| in-place power | 3 elements | 437.0 | 144.0 | 3.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,634.5 | 1,527.0 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 955.5 | 314.8 | 3.04× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 392,305.0 | 129,189.4 | 3.04× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,232.8 | 2,052.3 | 3.04× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,751.9 | 2,552.0 | 3.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,426.4 | 1,456.2 | 3.04× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,509.5 | 1,154.3 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,228.0 | 1,389.1 | 3.04× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,059.3 | 348.0 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,866.5 | 1,598.0 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 970.1 | 318.5 | 3.05× faster |
| Arguments: bincount minlength | 512 elements | 976.1 | 320.4 | 3.05× faster |
| integer pow | 3 elements, int64 | 368.9 | 121.1 | 3.05× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,699.1 | 2,524.2 | 3.05× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,082.2 | 354.8 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,154.6 | 378.4 | 3.05× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 592,729.8 | 194,247.6 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 966.3 | 316.7 | 3.05× faster |
| integer power | 3 elements, int64 | 368.4 | 120.7 | 3.05× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.4 | 1,163.4 | 3.05× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,153.9 | 378.1 | 3.05× faster |
| integer positive | 1,024 elements, int64 | 574.3 | 188.1 | 3.05× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 896.2 | 293.4 | 3.05× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 973.7 | 318.4 | 3.06× faster |
| in-place multiply | 1,024 elements | 1,393.5 | 455.5 | 3.06× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,260.4 | 2,045.1 | 3.06× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 297,200.8 | 97,066.4 | 3.06× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,143.4 | 373.0 | 3.07× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 297,323.0 | 96,971.8 | 3.07× faster |
| broadcast arrays | 1,024 elements | 1,083.9 | 353.4 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,586.5 | 1,169.2 | 3.07× faster |
| copy | 3 elements | 429.8 | 139.9 | 3.07× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,541.1 | 4,406.2 | 3.07× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,653.6 | 2,488.9 | 3.08× faster |
| Arguments: array dtype | 512 × 3, int64 | 123,294.7 | 40,080.0 | 3.08× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 157,048.3 | 51,049.4 | 3.08× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,350.3 | 2,062.5 | 3.08× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,411.9 | 2,082.1 | 3.08× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 156,906.4 | 50,947.3 | 3.08× faster |
| diag | 3 elements | 1,061.8 | 344.6 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 969.0 | 314.5 | 3.08× faster |
| broadcast arrays | 3 elements | 1,089.0 | 353.3 | 3.08× faster |
| isneginf | 1,024 elements | 1,745.6 | 566.1 | 3.08× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,802.6 | 1,232.4 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,189.0 | 1,357.5 | 3.09× faster |
| vstack | 1,024 elements | 2,518.9 | 816.2 | 3.09× faster |
| Output reuse: hypot | 8 × 3, float64 | 776.4 | 251.4 | 3.09× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 62,945,312.3 | 20,382,837.2 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,559.0 | 1,151.2 | 3.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,776.4 | 4,778.4 | 3.09× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,082.0 | 349.6 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.7 | 387.9 | 3.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,165.6 | 1,022.1 | 3.10× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,179.9 | 1,024.6 | 3.10× faster |
| integer operator.positive | 3 elements, int64 | 348.4 | 112.3 | 3.10× faster |
| bool | scalar 3 | 258.4 | 83.2 | 3.11× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,634.1 | 1,169.6 | 3.11× faster |
| Output reuse: isnan | 8 × 3, float64 | 335.0 | 107.8 | 3.11× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 921.8 | 296.6 | 3.11× faster |
| integer not equal | 3 elements, int64 | 365.5 | 117.6 | 3.11× faster |
| integer less equal | 3 elements, int64 | 369.5 | 118.9 | 3.11× faster |
| integer equal | 3 elements, int64 | 366.4 | 117.8 | 3.11× faster |
| bool | scalar 1,024 | 258.2 | 83.0 | 3.11× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,780.2 | 2,498.8 | 3.11× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,718.0 | 2,478.5 | 3.11× faster |
| Output reuse: negative | 8 × 3, float64 | 332.0 | 106.6 | 3.11× faster |
| Output reuse: abs | 8 × 3, float64 | 331.8 | 106.5 | 3.11× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 729.0 | 234.0 | 3.11× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 190,600.0 | 61,145.6 | 3.12× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 190,535.5 | 61,116.4 | 3.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,408.6 | 1,093.2 | 3.12× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,661.0 | 1,173.9 | 3.12× faster |
| integer greater | 3 elements, int64 | 370.9 | 118.9 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,141.9 | 366.1 | 3.12× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,653.0 | 1,170.8 | 3.12× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,347.0 | 1,072.5 | 3.12× faster |
| not equal | 3 elements | 377.6 | 120.9 | 3.12× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,368.8 | 2,358.4 | 3.12× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 2,887.8 | 923.7 | 3.13× faster |
| 2D vector unary plus | pre-existing rows | 353.9 | 113.2 | 3.13× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 190,815.8 | 61,024.9 | 3.13× faster |
| ptp | 1,024 elements | 2,496.6 | 797.9 | 3.13× faster |
| integer greater equal | 3 elements, int64 | 372.2 | 118.9 | 3.13× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,648.5 | 1,165.3 | 3.13× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,743.0 | 8,538.9 | 3.13× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,011.0 | 642.0 | 3.13× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,487.7 | 1,113.2 | 3.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,346.4 | 1,067.9 | 3.13× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 34,036.6 | 10,859.0 | 3.13× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,805.3 | 1,213.3 | 3.14× faster |
| squared length | 128 values, packed bool | 245.0 | 78.1 | 3.14× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,844.5 | 177,454.5 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,870.1 | 1,551.5 | 3.14× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 555,587.4 | 176,987.1 | 3.14× faster |
| ix | 1,024 elements | 1,922.9 | 612.5 | 3.14× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,485.7 | 791.5 | 3.14× faster |
| integer less | 3 elements, int64 | 369.4 | 117.6 | 3.14× faster |
| 3D vector unary plus | pre-existing rows | 354.5 | 112.9 | 3.14× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 173,547.0 | 55,233.4 | 3.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,420.1 | 1,088.3 | 3.14× faster |
| less equal | 3 elements | 377.2 | 120.0 | 3.14× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,475.6 | 1,423.1 | 3.14× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,107.1 | 2,894.4 | 3.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,378.5 | 1,073.6 | 3.15× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 40,048.3 | 12,725.7 | 3.15× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,511.7 | 1,115.7 | 3.15× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,154.3 | 366.7 | 3.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,050.0 | 968.8 | 3.15× faster |
| cross | 1,024 × 3 | 22,747.9 | 7,222.7 | 3.15× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,132.0 | 359.4 | 3.15× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,241.3 | 1,028.4 | 3.15× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,448.5 | 1,093.9 | 3.15× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,148.8 | 364.1 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,525.5 | 1,749.5 | 3.16× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,687.6 | 850.6 | 3.16× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,920.2 | 1,556.0 | 3.16× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,450.5 | 1,090.5 | 3.16× faster |
| less | 3 elements | 379.2 | 119.8 | 3.17× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,232.2 | 1,966.1 | 3.17× faster |
| logical or | 3 elements | 374.0 | 117.9 | 3.17× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 190,434.6 | 60,041.2 | 3.17× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,420.0 | 1,076.9 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,117.3 | 981.2 | 3.18× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,580.3 | 812.1 | 3.18× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 40,088.7 | 12,606.0 | 3.18× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,720.3 | 855.1 | 3.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,002.0 | 1,257.5 | 3.18× faster |
| distance | 1,024 elements | 2,267.1 | 712.0 | 3.18× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,351.6 | 1,992.3 | 3.19× faster |
| greater equal | 3 elements | 378.1 | 118.5 | 3.19× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,238.1 | 3,831.6 | 3.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,126.9 | 5,674.5 | 3.19× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 172,114.9 | 53,825.0 | 3.20× faster |
| bitwise xor | 3 elements | 363.1 | 113.5 | 3.20× faster |
| diag | 32 elements | 1,407.5 | 439.7 | 3.20× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,531.5 | 1,103.1 | 3.20× faster |
| greater | 3 elements | 379.2 | 118.4 | 3.20× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,685.6 | 3,025.3 | 3.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,103.8 | 5,653.1 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,432.2 | 1,071.5 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,367.5 | 1,051.1 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,217.0 | 379.7 | 3.21× faster |
| Array method: sum | 1,024 elements | 741.8 | 231.2 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,945.4 | 1,229.7 | 3.21× faster |
| bitwise and | 3 elements | 363.3 | 113.2 | 3.21× faster |
| equal | 3 elements | 379.0 | 118.1 | 3.21× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,502.5 | 468.0 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,783.0 | 1,177.8 | 3.21× faster |
| in-place left shift | 1,024 elements | 1,212.5 | 377.0 | 3.22× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,139.9 | 354.4 | 3.22× faster |
| integer subtract | 3 elements, int64 | 363.4 | 112.9 | 3.22× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 23,496.1 | 7,292.3 | 3.22× faster |
| Output reuse: add | 32,768 elements, packed float64 | 20,182.4 | 6,261.5 | 3.22× faster |
| flatnonzero | 3 elements | 901.8 | 279.7 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,728.0 | 3,948.0 | 3.22× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 23,197.0 | 7,195.0 | 3.22× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,386.5 | 430.0 | 3.22× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,329.2 | 412.2 | 3.23× faster |
| argmin | 1,024 elements | 1,167.5 | 361.9 | 3.23× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,320.2 | 1,958.8 | 3.23× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 753.9 | 233.6 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,624.3 | 1,431.9 | 3.23× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,417.2 | 748.4 | 3.23× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 24,602.9 | 7,617.1 | 3.23× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,936.9 | 2,764.0 | 3.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,135.6 | 351.2 | 3.23× faster |
| remainder | 3 elements | 388.4 | 120.1 | 3.24× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 4,028.6 | 1,245.0 | 3.24× faster |
| Output reuse: positive | 8 × 3, float64 | 330.0 | 101.9 | 3.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,080.1 | 950.9 | 3.24× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,361.6 | 1,037.7 | 3.24× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,350.9 | 416.6 | 3.24× faster |
| mod | 3 elements | 389.0 | 119.9 | 3.24× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,514.7 | 1,083.1 | 3.24× faster |
| in-place power | 1,024 elements | 810.5 | 249.5 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,628.0 | 3,886.5 | 3.25× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,096.4 | 2,490.5 | 3.25× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,675.0 | 1,130.4 | 3.25× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 40,132.7 | 12,341.7 | 3.25× faster |
| squared length | 1,024 elements | 745.4 | 229.2 | 3.25× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,844.8 | 567.0 | 3.25× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,857.3 | 1,183.8 | 3.26× faster |
| bitwise or | 3 elements | 363.8 | 111.7 | 3.26× faster |
| ix | 3 elements | 1,928.3 | 591.4 | 3.26× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 137,253.2 | 42,084.2 | 3.26× faster |
| integer operator.invert | 1,024 elements, int64 | 611.0 | 187.3 | 3.26× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,559.9 | 784.7 | 3.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,127.0 | 1,571.5 | 3.26× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,208.4 | 983.0 | 3.26× faster |
| integer multiply | 3 elements, int64 | 363.6 | 111.3 | 3.27× faster |
| diff | 3 elements | 1,787.4 | 547.0 | 3.27× faster |
| 3D vector negation | pre-existing rows | 363.6 | 111.2 | 3.27× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,577.1 | 788.2 | 3.27× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 23,198.0 | 7,093.7 | 3.27× faster |
| integer add | 3 elements, int64 | 364.0 | 111.3 | 3.27× faster |
| eye | 2 × 2 | 1,066.4 | 325.6 | 3.28× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,422.4 | 1,960.2 | 3.28× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 373.4 | 113.9 | 3.28× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,138.8 | 347.3 | 3.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,074.0 | 1,547.5 | 3.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,608.4 | 490.4 | 3.28× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,413.6 | 734.0 | 3.29× faster |
| operator.left shift | 1,024 elements | 730.4 | 221.9 | 3.29× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,656.5 | 1,414.9 | 3.29× faster |
| copy | 1,024 elements | 702.8 | 213.5 | 3.29× faster |
| array equiv | 1,024 elements | 2,010.1 | 610.7 | 3.29× faster |
| Output reuse: isfinite | 8 × 3, float64 | 337.0 | 102.4 | 3.29× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,906.4 | 1,185.5 | 3.30× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,231.0 | 1,283.5 | 3.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,552.4 | 1,684.4 | 3.30× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,369.7 | 1,628.2 | 3.30× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,233.1 | 1,889.2 | 3.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,568.3 | 1,686.3 | 3.30× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,868.4 | 1,473.7 | 3.30× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,177.6 | 658.8 | 3.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,999.5 | 1,210.0 | 3.31× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,596.9 | 785.3 | 3.31× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 23,693.4 | 7,164.1 | 3.31× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,326.5 | 5,532.6 | 3.31× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,618.1 | 790.0 | 3.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,399.8 | 1,629.4 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,774.5 | 3,851.5 | 3.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,651.1 | 1,100.8 | 3.32× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,628.6 | 792.0 | 3.32× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,605.1 | 784.3 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,148.0 | 1,248.5 | 3.32× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,579.9 | 776.5 | 3.32× faster |
| Array method: prod | 1,024 elements | 1,773.4 | 533.4 | 3.32× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,469.1 | 742.7 | 3.32× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 23,652.6 | 7,112.4 | 3.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,098.3 | 2,735.7 | 3.33× faster |
| full like | 1,024 elements | 1,203.1 | 361.5 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,091.0 | 928.2 | 3.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 342.6 | 102.8 | 3.33× faster |
| Arguments: allclose atol | 512 × 3, float64 | 21,165.8 | 6,349.0 | 3.33× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 23,540.7 | 7,048.5 | 3.34× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,611.4 | 781.9 | 3.34× faster |
| 2D vector negation | pre-existing rows | 363.0 | 108.6 | 3.34× faster |
| full | 1,024 elements | 1,018.9 | 304.9 | 3.34× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 21,314.8 | 6,376.2 | 3.34× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,650.7 | 1,390.3 | 3.35× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,664.1 | 1,094.6 | 3.35× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,086.7 | 324.6 | 3.35× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 14,991.7 | 4,477.6 | 3.35× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,151.3 | 343.9 | 3.35× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,619.6 | 782.0 | 3.35× faster |
| Output reuse: isinf | 8 × 3, float64 | 337.0 | 100.6 | 3.35× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,162.0 | 943.1 | 3.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,091.0 | 1,219.0 | 3.36× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 968.3 | 288.4 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,361.5 | 1,299.0 | 3.36× faster |
| cumsum | 1,024 elements | 4,001.6 | 1,191.6 | 3.36× faster |
| Output reuse: invert | 8 × 3, int64 | 319.3 | 95.0 | 3.36× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 480,759.0 | 143,087.3 | 3.36× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,915.0 | 2,650.8 | 3.36× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 23,206.1 | 6,898.4 | 3.36× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,869.0 | 1,149.9 | 3.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,774.8 | 7,659.7 | 3.36× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 479,755.9 | 142,519.0 | 3.37× faster |
| fmin.different | 3 elements | 417.6 | 124.0 | 3.37× faster |
| integer operator.positive | 1,024 elements, int64 | 610.2 | 180.5 | 3.38× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,393.2 | 707.1 | 3.38× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,041,880.6 | 1,194,120.0 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 721.5 | 213.1 | 3.39× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,309.6 | 5,408.4 | 3.39× faster |
| Array protocol: iter | 1,024 int64 elements | 28,656.8 | 8,453.9 | 3.39× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 479,740.1 | 141,455.1 | 3.39× faster |
| right shift | 3 elements | 362.5 | 106.7 | 3.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,021.9 | 7,650.7 | 3.40× faster |
| Arguments: searchsorted right | 512 elements | 1,006.4 | 295.8 | 3.40× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 301.1 | 88.4 | 3.40× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,544.3 | 453.5 | 3.41× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 306.2 | 89.8 | 3.41× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 23,306.7 | 6,836.5 | 3.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,863.0 | 3,773.0 | 3.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,774.7 | 7,851.1 | 3.41× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,264.0 | 1,250.0 | 3.41× faster |
| left shift | 3 elements | 367.7 | 107.8 | 3.41× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,116.6 | 2,378.3 | 3.41× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 311,686.4 | 91,314.4 | 3.41× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 308.4 | 90.3 | 3.42× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,141.9 | 918.9 | 3.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,563.1 | 457.0 | 3.42× faster |
| Array method: max | 3 elements | 517.4 | 151.2 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,850.5 | 3,462.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,945.0 | 3,479.0 | 3.43× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,478.1 | 2,174.6 | 3.44× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,412.8 | 3,898.5 | 3.44× faster |
| integer operator.subtract | 3 elements, int64 | 391.2 | 113.7 | 3.44× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,088.1 | 316.0 | 3.44× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 480,012.8 | 139,386.1 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,826.0 | 3,430.5 | 3.45× faster |
| trace | 32 × 32 | 1,010.3 | 292.9 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,687.1 | 1,067.9 | 3.45× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,962.5 | 4,331.0 | 3.45× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,697.8 | 1,935.6 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,171.5 | 1,205.5 | 3.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,358.8 | 1,258.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,072.0 | 3,480.0 | 3.47× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,765.5 | 4,543.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,998.5 | 3,457.5 | 3.47× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,568.8 | 451.7 | 3.47× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,539.0 | 1,018.4 | 3.48× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 31,001.4 | 8,910.0 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,547.0 | 1,878.5 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,858.5 | 3,402.0 | 3.49× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 303.7 | 87.1 | 3.49× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 425,063.2 | 121,772.7 | 3.49× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,425.8 | 1,553.8 | 3.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,019.0 | 3,439.5 | 3.49× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,942.9 | 555.5 | 3.50× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,732.3 | 1,066.9 | 3.50× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,689.8 | 1,909.8 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,561.0 | 3,300.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,112.5 | 317.3 | 3.51× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,283.9 | 651.1 | 3.51× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,927.0 | 4,254.6 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,857.9 | 3,379.5 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,303.1 | 3,504.5 | 3.51× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 75,918.9 | 21,620.9 | 3.51× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,137.4 | 2,601.8 | 3.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,422.0 | 3,535.5 | 3.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,072.5 | 305.2 | 3.51× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 428,794.7 | 121,967.2 | 3.52× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,374,518.0 | 390,830.4 | 3.52× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,320.8 | 375.5 | 3.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,419.6 | 5,519.9 | 3.52× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,312.1 | 372.9 | 3.52× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,332.8 | 2,083.6 | 3.52× faster |
| Array method: min | 3 elements | 546.1 | 155.2 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,252.5 | 3,197.0 | 3.52× faster |
| rollaxis | 16 × 64 | 615.2 | 174.8 | 3.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,388.5 | 1,246.6 | 3.52× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,049.5 | 1,150.1 | 3.52× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,927.5 | 1,115.0 | 3.52× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,545.1 | 1,006.3 | 3.52× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 557,139.7 | 158,121.5 | 3.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,672.5 | 1,326.0 | 3.52× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,815.9 | 3,920.5 | 3.52× faster |
| Output reuse: round | 512 × 3, float64 | 1,339.9 | 379.8 | 3.53× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,746.5 | 4,463.0 | 3.53× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,202.5 | 2,324.2 | 3.53× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 305.5 | 86.5 | 3.53× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,297.3 | 367.1 | 3.53× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 59,842.9 | 16,923.8 | 3.54× faster |
| rollaxis | 1 × 3 | 615.9 | 174.1 | 3.54× faster |
| eye | 32 × 32 | 1,524.7 | 430.9 | 3.54× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,533.5 | 2,127.0 | 3.54× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 76,345.3 | 21,543.4 | 3.54× faster |
| Array method: prod | 3 elements | 679.2 | 191.6 | 3.55× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,082.2 | 305.2 | 3.55× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,145.6 | 323.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,718.5 | 1,330.0 | 3.55× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,546.9 | 8,890.2 | 3.55× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,915.5 | 7,865.7 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,158.0 | 3,144.0 | 3.55× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,127.3 | 156,690.5 | 3.55× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 39,906.0 | 11,236.6 | 3.55× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 30,364.9 | 8,540.0 | 3.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 968.4 | 272.3 | 3.56× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 39,925.4 | 11,226.0 | 3.56× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 298.0 | 83.8 | 3.56× faster |
| vstack | 3 elements | 1,820.8 | 510.9 | 3.56× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,230.4 | 345.0 | 3.57× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,899,234.4 | 532,513.8 | 3.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,154.5 | 1,164.5 | 3.57× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,787.7 | 1,061.5 | 3.57× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 13,824.6 | 3,873.5 | 3.57× faster |
| isposinf | 1,024 elements | 2,237.0 | 626.8 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,949.0 | 3,343.5 | 3.57× faster |
| integer operator.less equal | 3 elements, int64 | 397.3 | 111.2 | 3.57× faster |
| integer operator.equal | 3 elements, int64 | 394.1 | 110.2 | 3.58× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,491.5 | 416.5 | 3.58× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,266.0 | 353.5 | 3.58× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,404.5 | 392.0 | 3.58× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,974.7 | 1,667.3 | 3.58× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,925.9 | 2,487.0 | 3.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,732.9 | 1,318.5 | 3.59× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,326.4 | 369.4 | 3.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,862.2 | 1,075.2 | 3.59× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,844.9 | 1,069.4 | 3.60× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,658.9 | 1,573.3 | 3.60× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,653.6 | 1,571.6 | 3.60× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,258.8 | 2,295.3 | 3.60× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 600,851.8 | 166,975.4 | 3.60× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,843.5 | 1,068.0 | 3.60× faster |
| integer operator.greater equal | 3 elements, int64 | 398.6 | 110.6 | 3.60× faster |
| in-place subtract | 1,024 elements | 1,225.0 | 339.9 | 3.60× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,317.1 | 365.4 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,804.5 | 1,055.0 | 3.61× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,419.1 | 1,501.0 | 3.61× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,579.6 | 2,098.5 | 3.61× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 313,584.4 | 86,622.6 | 3.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 572.1 | 158.0 | 3.62× faster |
| integer operator.less | 3 elements, int64 | 397.9 | 109.9 | 3.62× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,115.2 | 307.8 | 3.62× faster |
| integer operator.not equal | 3 elements, int64 | 394.1 | 108.6 | 3.63× faster |
| int64 | scalar 1,024 | 295.9 | 81.5 | 3.63× faster |
| Array method: any | 3 elements | 1,118.0 | 308.1 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,134.0 | 3,067.5 | 3.63× faster |
| hstack | 1,024 elements | 1,904.1 | 524.6 | 3.63× faster |
| Output reuse: fmax | 8 × 3, float64 | 578.3 | 159.3 | 3.63× faster |
| intp | scalar 3 | 296.1 | 81.5 | 3.63× faster |
| array equiv | 3 elements | 1,470.6 | 404.7 | 3.63× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,558.4 | 2,355.0 | 3.63× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 45,447.6 | 12,489.4 | 3.64× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 974.7 | 267.8 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,886.0 | 1,342.0 | 3.64× faster |
| intp | scalar 1,024 | 295.7 | 81.1 | 3.65× faster |
| integer operator.greater | 3 elements, int64 | 398.3 | 109.1 | 3.65× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,867.7 | 511.3 | 3.65× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,608.8 | 2,355.0 | 3.66× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,198.7 | 3,883.5 | 3.66× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,913,218.8 | 522,830.2 | 3.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,542.2 | 1,514.3 | 3.66× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,947.4 | 1,078.4 | 3.66× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,954.5 | 1,079.8 | 3.66× faster |
| array equal | 3 elements | 1,228.3 | 335.1 | 3.67× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,051.7 | 286.9 | 3.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,327.5 | 362.1 | 3.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,530.1 | 1,506.8 | 3.67× faster |
| int64 | scalar 3 | 295.8 | 80.6 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,736.0 | 3,738.0 | 3.67× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,889.1 | 2,417.9 | 3.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,516.3 | 1,500.5 | 3.68× faster |
| Arguments: take clip | 8 × 3, float64 | 1,037.8 | 282.0 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,796.0 | 3,746.5 | 3.68× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 201,025.2 | 54,560.9 | 3.68× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,171.0 | 1,674.6 | 3.69× faster |
| Arguments: full dtype | 8 × 3, int64 | 940.5 | 255.1 | 3.69× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,712.2 | 2,091.5 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,590.0 | 3,141.5 | 3.69× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 478.9 | 129.8 | 3.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,583.9 | 971.2 | 3.69× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 478.1 | 129.4 | 3.69× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,774.9 | 54,354.4 | 3.69× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,779.6 | 1,023.1 | 3.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,153.5 | 1,394.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,664.9 | 3,695.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,294.5 | 3,053.5 | 3.70× faster |
| trace | 1 × 3 | 1,008.5 | 272.4 | 3.70× faster |
| arange: float dtype | 576 elements | 779.5 | 210.3 | 3.71× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 820.9 | 221.4 | 3.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,193.5 | 1,399.2 | 3.71× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,029.2 | 1,623.6 | 3.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,052.0 | 1,360.4 | 3.71× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,851.2 | 2,111.2 | 3.72× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,401.4 | 72,856.4 | 3.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,902.5 | 1,314.0 | 3.73× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,264.5 | 873.5 | 3.74× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,627.1 | 969.9 | 3.74× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,672.9 | 1,516.3 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,284.5 | 1,412.0 | 3.74× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,864.0 | 1,299.0 | 3.74× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,184.3 | 72,412.3 | 3.75× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,658.6 | 2,043.7 | 3.75× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,618.4 | 16,695.5 | 3.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,361.0 | 1,162.2 | 3.75× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,268.5 | 871.0 | 3.75× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,278.0 | 873.3 | 3.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,869.5 | 1,030.5 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,848.0 | 3,687.5 | 3.76× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,616.1 | 16,669.0 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,779.5 | 1,271.5 | 3.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,664.5 | 1,771.5 | 3.76× faster |
| count nonzero | 128 values, packed bool | 245.5 | 65.2 | 3.76× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,381.6 | 367.1 | 3.76× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,547.0 | 411.0 | 3.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,076.5 | 1,348.5 | 3.76× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,407.1 | 1,965.7 | 3.77× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 48,920.7 | 12,964.0 | 3.77× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,224.6 | 854.4 | 3.77× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,067.6 | 282.8 | 3.77× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.9 | 104.6 | 3.78× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,984.3 | 525.4 | 3.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,187.5 | 1,372.5 | 3.78× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,636.1 | 962.0 | 3.78× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,174.7 | 839.8 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,717.5 | 1,247.5 | 3.78× faster |
| argwhere | 1,024 elements | 5,187.2 | 1,371.5 | 3.78× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,669.2 | 705.7 | 3.78× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,737.5 | 1,515.8 | 3.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,440.2 | 1,172.7 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,413.5 | 1,429.5 | 3.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,399.5 | 1,161.4 | 3.79× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,259.9 | 332.6 | 3.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,343.5 | 1,409.8 | 3.79× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,101.4 | 2,399.8 | 3.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,685.4 | 5,187.2 | 3.79× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 709,701.0 | 186,935.0 | 3.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,982.1 | 2,101.8 | 3.80× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,586.9 | 1,470.9 | 3.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,415.4 | 1,161.5 | 3.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,697.1 | 972.2 | 3.80× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,213.3 | 318.8 | 3.81× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 13,605.2 | 3,572.9 | 3.81× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,538.9 | 928.8 | 3.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 509.5 | 133.6 | 3.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,424.1 | 1,160.4 | 3.81× faster |
| operator.right shift | 3 elements | 391.8 | 102.7 | 3.82× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,985.0 | 1,305.9 | 3.82× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,614.8 | 1,469.7 | 3.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,435.6 | 1,160.6 | 3.82× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 976.1 | 255.3 | 3.82× faster |
| integer operator.bitwise or | 3 elements, int64 | 395.2 | 103.4 | 3.82× faster |
| in-place add | 1,024 elements | 1,222.0 | 319.6 | 3.82× faster |
| integer operator.add | 3 elements, int64 | 393.4 | 102.7 | 3.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,871.0 | 1,010.1 | 3.83× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,243.9 | 1,627.4 | 3.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,392.5 | 1,404.8 | 3.84× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,421.9 | 1,411.5 | 3.84× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 44,141.2 | 11,481.8 | 3.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,824.1 | 1,254.5 | 3.85× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,544.0 | 401.5 | 3.85× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,130.0 | 293.4 | 3.85× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,941.3 | 5,169.6 | 3.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 983.0 | 254.8 | 3.86× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 372,617.3 | 96,555.8 | 3.86× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,806.0 | 1,244.5 | 3.86× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,464.9 | 637.6 | 3.87× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,189.3 | 307.5 | 3.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,214.0 | 1,347.3 | 3.87× faster |
| linalg.norm | 1,024 elements | 1,223.7 | 316.1 | 3.87× faster |
| stack | 1,024 elements | 2,725.5 | 703.1 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,013.0 | 1,293.0 | 3.88× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 61,323.3 | 15,811.4 | 3.88× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 35,085.9 | 9,040.6 | 3.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,394.9 | 1,389.9 | 3.88× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,517.4 | 648.1 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,117.5 | 3,377.0 | 3.88× faster |
| integer operator.multiply | 3 elements, int64 | 394.1 | 101.3 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,689.5 | 1,204.0 | 3.90× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,780.8 | 1,737.9 | 3.90× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,604.2 | 411.1 | 3.90× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,383.4 | 2,660.3 | 3.90× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,619.4 | 927.3 | 3.90× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 76,011.9 | 19,445.2 | 3.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,752.5 | 1,983.1 | 3.91× faster |
| 2D vector addition | indexed row, tuple as left operand | 827.2 | 211.6 | 3.91× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 75,803.9 | 19,386.0 | 3.91× faster |
| operator.xor | 3 elements | 396.3 | 101.3 | 3.91× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 61,653.3 | 15,759.0 | 3.91× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,532.5 | 646.1 | 3.92× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,561.9 | 1,673.1 | 3.92× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,613.5 | 920.9 | 3.92× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 38,289.4 | 9,757.6 | 3.92× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 26,290.4 | 6,699.3 | 3.92× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 38,359.0 | 9,769.5 | 3.93× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,373.5 | 858.0 | 3.93× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,313.5 | 334.0 | 3.93× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,935.1 | 745.8 | 3.94× faster |
| full like | 3 elements | 883.9 | 224.1 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 830.2 | 210.4 | 3.95× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,310,736.4 | 585,455.0 | 3.95× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 821.2 | 208.0 | 3.95× faster |
| 2D vector addition | indexed row, tuple as right operand | 850.2 | 215.1 | 3.95× faster |
| ravel multi index | 3 elements | 1,033.5 | 261.4 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,394.9 | 3,387.0 | 3.95× faster |
| operator.left shift | 3 elements | 399.2 | 100.8 | 3.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,614.3 | 1,162.2 | 3.97× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,741.2 | 1,697.3 | 3.97× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,049.7 | 264.3 | 3.97× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 838.2 | 210.7 | 3.98× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,669.8 | 671.2 | 3.98× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,338.4 | 1,089.8 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 981.6 | 246.5 | 3.98× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,620.5 | 406.9 | 3.98× faster |
| degrees | 1,024 elements | 1,743.7 | 437.7 | 3.98× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,330,868.6 | 584,880.8 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,427.0 | 3,366.5 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,243.5 | 3,315.0 | 3.99× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 191,627.1 | 47,917.0 | 4.00× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,280.0 | 2,070.3 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,595.5 | 1,898.5 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,319.5 | 1,079.5 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,584.5 | 1,645.5 | 4.00× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,119,798.4 | 779,586.6 | 4.00× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 168,776.6 | 42,147.7 | 4.00× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,675.6 | 667.9 | 4.01× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 319,950.8 | 79,836.0 | 4.01× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 2,871.8 | 716.6 | 4.01× faster |
| Array protocol: iter | 3 int64 elements | 573.5 | 143.1 | 4.01× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 4,016.8 | 1,001.5 | 4.01× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,313.5 | 327.5 | 4.01× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,374.5 | 591.6 | 4.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,869.6 | 964.1 | 4.01× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,542.5 | 633.4 | 4.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,538.3 | 2,126.7 | 4.01× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 863.9 | 214.9 | 4.02× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,624.0 | 1,149.7 | 4.02× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 2,880.9 | 715.9 | 4.02× faster |
| squared length | 128 values, stepped bool | 280.1 | 69.6 | 4.02× faster |
| rad2deg | 1,024 elements | 1,742.0 | 432.6 | 4.03× faster |
| in-place bitwise and | 1,024 elements | 1,210.0 | 300.5 | 4.03× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,151.0 | 1,526.5 | 4.03× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,085.5 | 1,510.0 | 4.03× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 631,182.6 | 156,215.0 | 4.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,354.5 | 5,284.5 | 4.04× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 845.1 | 209.0 | 4.04× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,379.1 | 1,082.9 | 4.04× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,229.4 | 303.9 | 4.05× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,358.2 | 582.8 | 4.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 849.2 | 209.7 | 4.05× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 167,991.1 | 41,487.7 | 4.05× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 822.4 | 203.0 | 4.05× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 40,065.1 | 9,888.1 | 4.05× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 497.0 | 122.4 | 4.06× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,619.5 | 11,972.6 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,832.0 | 1,681.5 | 4.06× faster |
| Output reuse: argmax | 8 × 3, float64 | 882.4 | 217.2 | 4.06× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 528.8 | 130.0 | 4.07× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 40,157.8 | 9,846.5 | 4.08× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 856.2 | 209.6 | 4.08× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 32,783.5 | 8,013.6 | 4.09× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,461.6 | 845.9 | 4.09× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 955,847.6 | 233,515.6 | 4.09× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 529.8 | 129.3 | 4.10× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,818.7 | 8,003.9 | 4.10× faster |
| 3D vector addition | indexed row, tuple as right operand | 884.5 | 215.5 | 4.10× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 873.3 | 212.2 | 4.12× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,578.6 | 2,083.9 | 4.12× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 541.1 | 131.4 | 4.12× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,157.3 | 766.4 | 4.12× faster |
| logical or | 1,024 elements | 1,595.9 | 387.3 | 4.12× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,954.4 | 1,201.5 | 4.12× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 40,242.4 | 9,751.8 | 4.13× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,580.4 | 1,351.6 | 4.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,016.5 | 5,329.5 | 4.13× faster |
| 3D vector addition | indexed row, tuple as left operand | 880.0 | 212.7 | 4.14× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 40,190.6 | 9,710.9 | 4.14× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,526.5 | 1,574.6 | 4.14× faster |
| Arguments: fromiter count | 512 Python integers | 10,292.0 | 2,482.8 | 4.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,486.5 | 1,806.0 | 4.15× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,239.4 | 539.6 | 4.15× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,084.7 | 502.3 | 4.15× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,396.8 | 577.5 | 4.15× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,934.5 | 48,834.5 | 4.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,500.7 | 1,322.0 | 4.16× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,216.7 | 292.4 | 4.16× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,265.0 | 1,265.0 | 4.16× faster |
| Arguments: index range | 512 × 3, float64 | 26,931.8 | 6,470.8 | 4.16× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,765.5 | 48,716.5 | 4.16× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,385.0 | 332.5 | 4.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,046.8 | 731.2 | 4.17× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,036.8 | 1,688.5 | 4.17× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,981.0 | 48,703.4 | 4.17× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 852.1 | 204.3 | 4.17× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 879.3 | 210.4 | 4.18× faster |
| Output reuse: argmin | 8 × 3, float64 | 874.9 | 209.2 | 4.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 884.0 | 211.3 | 4.18× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 204,708.9 | 48,862.9 | 4.19× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 192,199.0 | 45,868.6 | 4.19× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,778.3 | 424.3 | 4.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 883.6 | 210.8 | 4.19× faster |
| around | 1,024 elements | 1,364.1 | 325.3 | 4.19× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 32,690.1 | 7,787.2 | 4.20× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,636.0 | 389.5 | 4.20× faster |
| full | 3 elements | 702.5 | 167.2 | 4.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,362.0 | 1,037.5 | 4.20× faster |
| Output reuse: copysign | 8 × 3, float64 | 577.1 | 137.2 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,686.0 | 638.5 | 4.21× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,369.7 | 563.2 | 4.21× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,496.5 | 592.3 | 4.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,567.0 | 1,320.4 | 4.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,078.9 | 729.4 | 4.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,208.6 | 1,233.5 | 4.22× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 419,298.0 | 99,294.1 | 4.22× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,533.7 | 1,546.3 | 4.23× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,845.1 | 1,619.3 | 4.23× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,995.0 | 1,417.8 | 4.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,554.6 | 5,334.0 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 868.9 | 205.2 | 4.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,696.5 | 5,122.5 | 4.24× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,833.3 | 1,377.2 | 4.24× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,006.8 | 1,417.3 | 4.24× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,337.5 | 551.2 | 4.24× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,809.3 | 1,605.1 | 4.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,537.1 | 1,069.4 | 4.24× faster |
| ones | 1,024 elements | 1,075.6 | 253.4 | 4.24× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,216.6 | 757.2 | 4.25× faster |
| Arguments: searchsorted right | 8 elements | 962.8 | 226.3 | 4.25× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,870.4 | 1,379.3 | 4.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 424,522.5 | 99,742.1 | 4.26× faster |
| Output reuse: maximum | 8 × 3, float64 | 583.2 | 137.0 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,345.4 | 1,255.5 | 4.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,871.6 | 909.1 | 4.26× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 376,307.9 | 88,356.2 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,479.0 | 1,286.4 | 4.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,432.0 | 1,040.5 | 4.26× faster |
| divmod | 3 elements | 935.1 | 219.5 | 4.26× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,672.6 | 1,800.8 | 4.26× faster |
| identity | 2 × 2 | 1,496.2 | 351.0 | 4.26× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 422,067.4 | 98,880.2 | 4.27× faster |
| in-place bitwise xor | 1,024 elements | 1,166.9 | 273.1 | 4.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,331.0 | 5,224.5 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,131.4 | 498.4 | 4.28× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,399.7 | 560.4 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,237.8 | 289.0 | 4.28× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,019.3 | 470.9 | 4.29× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,348.3 | 547.6 | 4.29× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,443.6 | 1,502.1 | 4.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,016.2 | 936.1 | 4.29× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 379,186.2 | 88,351.9 | 4.29× faster |
| integer operator.power | 1,024 elements, int64 | 2,406.6 | 560.7 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,548.8 | 1,525.1 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,525.3 | 1,053.7 | 4.29× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,909.5 | 1,608.3 | 4.30× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,484.4 | 578.2 | 4.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,715.0 | 631.0 | 4.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,687.5 | 624.0 | 4.31× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,466.2 | 1,500.5 | 4.31× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,066.1 | 479.4 | 4.31× faster |
| Output reuse: minimum | 8 × 3, float64 | 591.1 | 137.1 | 4.31× faster |
| positive | 1,024 elements | 815.4 | 189.0 | 4.31× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,505.4 | 1,738.2 | 4.32× faster |
| fromiter | 1,024 elements | 19,918.9 | 4,613.1 | 4.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,314.0 | 1,230.5 | 4.32× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,003.3 | 232.3 | 4.32× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,320.3 | 537.1 | 4.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,416.5 | 1,253.4 | 4.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,975.9 | 920.0 | 4.32× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 34,966.8 | 8,087.2 | 4.32× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 944.8 | 218.4 | 4.33× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,281.0 | 17,616.9 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,004.0 | 231.9 | 4.33× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,223.9 | 744.4 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,510.5 | 579.0 | 4.34× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,705.4 | 623.5 | 4.34× faster |
| Output reuse: positive | 512 × 3, float64 | 950.9 | 219.1 | 4.34× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,217.8 | 280.0 | 4.35× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 803.2 | 184.5 | 4.35× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 76,715.6 | 17,625.1 | 4.35× faster |
| interp | 1,024 elements | 7,355.1 | 1,689.1 | 4.35× faster |
| amax | 1,024 elements | 1,462.7 | 335.9 | 4.35× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,231.2 | 511.9 | 4.36× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,091,363.0 | 1,167,953.8 | 4.36× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,621.6 | 1,289.2 | 4.36× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,103,547.6 | 1,168,741.6 | 4.37× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,918.9 | 1,126.4 | 4.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,099.3 | 480.7 | 4.37× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,772,283.4 | 1,092,190.0 | 4.37× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 7,033.0 | 1,605.7 | 4.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,783.1 | 863.3 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,540.5 | 579.5 | 4.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,223.5 | 279.0 | 4.38× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,117.8 | 483.0 | 4.39× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 423,478.7 | 96,542.0 | 4.39× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,137.2 | 1,171.1 | 4.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,924.5 | 894.5 | 4.39× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,988.3 | 1,136.1 | 4.39× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,636.6 | 828.0 | 4.39× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 958.6 | 218.2 | 4.39× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,599.8 | 1,502.2 | 4.39× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,200.4 | 272.9 | 4.40× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,185.5 | 496.3 | 4.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 964.7 | 218.9 | 4.41× faster |
| indices | 32 × 32 | 3,342.8 | 758.3 | 4.41× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,241.2 | 281.5 | 4.41× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,912.3 | 433.3 | 4.41× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 523,390.3 | 118,558.8 | 4.41× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,718.0 | 615.0 | 4.42× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,921.2 | 1,113.4 | 4.42× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,622.6 | 592.8 | 4.42× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,608.9 | 1,493.9 | 4.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,588.0 | 584.5 | 4.43× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,158.8 | 713.2 | 4.43× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,183.8 | 1,395.9 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,241.9 | 280.3 | 4.43× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 524,245.2 | 118,290.2 | 4.43× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,178.6 | 717.2 | 4.43× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,258.0 | 1,186.3 | 4.43× faster |
| vecdot | 3 elements | 709.4 | 159.9 | 4.44× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,739.2 | 1,518.4 | 4.44× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,207.9 | 1,398.3 | 4.44× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,239.4 | 279.1 | 4.44× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,631.9 | 592.5 | 4.44× faster |
| identity | 32 × 32 | 2,006.8 | 451.7 | 4.44× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,214.0 | 273.2 | 4.44× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,645.7 | 594.5 | 4.45× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 479,663.7 | 107,664.8 | 4.46× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,223.7 | 274.1 | 4.46× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,649.7 | 593.4 | 4.47× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,643.6 | 591.7 | 4.47× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 428,498.6 | 95,871.4 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,242.4 | 277.9 | 4.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,774.2 | 1,515.0 | 4.47× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,654.3 | 593.6 | 4.47× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 527,840.8 | 118,009.4 | 4.47× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,834.0 | 633.5 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,764.5 | 1,288.5 | 4.47× faster |
| take | 1,024 elements | 2,353.6 | 525.9 | 4.48× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,061.9 | 460.1 | 4.48× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,770.3 | 1,509.3 | 4.49× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,907.9 | 870.7 | 4.49× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,238.8 | 276.0 | 4.49× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,371.4 | 528.0 | 4.49× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,769.7 | 1,507.3 | 4.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,141.0 | 5,151.0 | 4.49× faster |
| repeat | 3 elements | 915.9 | 203.8 | 4.49× faster |
| interp.unordered | 1,024 elements | 61,324.1 | 13,641.4 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,643.5 | 588.0 | 4.50× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,343.5 | 4,077.8 | 4.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 527,452.1 | 117,214.8 | 4.50× faster |
| logical and: int64 / int scalar first | 576 elements | 1,892.0 | 420.4 | 4.50× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,257.6 | 723.3 | 4.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,392.5 | 4,969.9 | 4.51× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,571.4 | 570.2 | 4.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,024.0 | 892.2 | 4.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,383.5 | 4,963.0 | 4.51× faster |
| amin | 1,024 elements | 1,509.6 | 334.7 | 4.51× faster |
| logical and: int64 / int scalar | 576 elements | 1,890.6 | 419.1 | 4.51× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.6 | 287.5 | 4.52× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,819.4 | 1,729.5 | 4.52× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,583.5 | 1,234.5 | 4.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,214.6 | 268.5 | 4.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,077.5 | 900.5 | 4.53× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 195,541.4 | 43,178.6 | 4.53× faster |
| broadcast shapes | 1,024 elements | 1,122.8 | 247.9 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,566.5 | 1,227.5 | 4.53× faster |
| Arguments: ones dtype | 8 × 3, int64 | 919.3 | 202.7 | 4.53× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 953.3 | 209.9 | 4.54× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 955.5 | 210.3 | 4.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,889.5 | 855.5 | 4.55× faster |
| coplanar: integer points | 10,000 elements | 123,471.2 | 27,132.9 | 4.55× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,237.1 | 271.6 | 4.56× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 479,964.4 | 105,181.3 | 4.56× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 15,299.9 | 3,351.1 | 4.57× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,565.5 | 1,218.4 | 4.57× faster |
| Output reuse: equal | 8 × 3, float64 | 551.8 | 120.6 | 4.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,259.5 | 275.1 | 4.58× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,804.5 | 8,468.1 | 4.58× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,276.5 | 1,805.7 | 4.58× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,613.9 | 1,660.9 | 4.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,556.5 | 1,211.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,575.5 | 1,215.0 | 4.59× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,640.0 | 575.0 | 4.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,270.7 | 276.6 | 4.59× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,666.9 | 797.5 | 4.60× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,389.0 | 2,909.1 | 4.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,576.7 | 1,211.4 | 4.60× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 196,940.0 | 42,771.7 | 4.60× faster |
| Output reuse: greater | 8 × 3, float64 | 563.2 | 122.2 | 4.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,219.7 | 264.7 | 4.61× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 196,413.7 | 42,620.3 | 4.61× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,896.0 | 5,830.0 | 4.61× faster |
| Array method: any | 1,024 elements | 1,453.6 | 315.1 | 4.61× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,619.1 | 567.5 | 4.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,204.5 | 261.0 | 4.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,033.5 | 1,088.7 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,794.5 | 604.0 | 4.63× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,136.4 | 1,326.1 | 4.63× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 572,731.4 | 123,766.2 | 4.63× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,227.7 | 5,883.5 | 4.63× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,278.0 | 492.2 | 4.63× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 198,021.3 | 42,777.9 | 4.63× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,778.0 | 600.0 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,704.0 | 584.0 | 4.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,591.7 | 343.3 | 4.64× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,856.7 | 8,377.9 | 4.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,223.7 | 910.2 | 4.64× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,474.8 | 1,179.3 | 4.64× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,717.5 | 1,446.9 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,697.7 | 5,532.9 | 4.64× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,983.9 | 8,389.1 | 4.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,968.5 | 853.4 | 4.65× faster |
| Output reuse: remainder | 512 × 3, float64 | 11,984.3 | 2,574.7 | 4.65× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,719.0 | 584.0 | 4.66× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,212.7 | 260.4 | 4.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,975.0 | 1,282.5 | 4.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,270.7 | 272.7 | 4.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,285.5 | 4,568.5 | 4.66× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 976.9 | 209.7 | 4.66× faster |
| 2D vector addition | existing row, tuple as right operand | 689.9 | 148.0 | 4.66× faster |
| broadcast shapes | 3 elements | 1,150.5 | 246.7 | 4.66× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 524,061.5 | 112,318.5 | 4.67× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,082.2 | 43,522.0 | 4.67× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,594.4 | 1,627.3 | 4.67× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 202,954.3 | 43,458.9 | 4.67× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,573.4 | 1,621.2 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,730.0 | 1,226.5 | 4.67× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 202,895.9 | 43,427.9 | 4.67× faster |
| moveaxis | 1 × 3 | 2,094.8 | 448.4 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,297.5 | 4,557.4 | 4.67× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 197,406.8 | 42,235.1 | 4.67× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,559.8 | 1,402.5 | 4.68× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 524,832.3 | 112,192.3 | 4.68× faster |
| meshgrid | two 32-element vectors | 11,439.6 | 2,445.3 | 4.68× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,755,487.2 | 375,196.4 | 4.68× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,993.8 | 43,382.7 | 4.68× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,653.0 | 566.9 | 4.68× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,757,203.6 | 375,431.2 | 4.68× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,964.4 | 418.3 | 4.70× faster |
| moveaxis | 16 × 64 | 2,100.0 | 447.1 | 4.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,599.6 | 553.0 | 4.70× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,128.1 | 1,727.8 | 4.70× faster |
| determinant | 32 × 32 | 9,754.0 | 2,072.3 | 4.71× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 426,093.6 | 90,438.7 | 4.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,409.0 | 4,542.0 | 4.71× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,943.3 | 8,249.0 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,861.9 | 5,477.0 | 4.72× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,978.8 | 419.0 | 4.72× faster |
| Output reuse: sum | 512 × 3, float64 | 8,982.0 | 1,898.3 | 4.73× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,158.5 | 877.0 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,725.0 | 574.5 | 4.74× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 7,440.6 | 1,567.7 | 4.75× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,740.8 | 1,209.4 | 4.75× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,658.2 | 1,824.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,604.0 | 1,180.0 | 4.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 527,941.9 | 111,128.2 | 4.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,977.2 | 1,047.3 | 4.75× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 18,763.6 | 3,947.4 | 4.75× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 379,637.2 | 79,835.6 | 4.76× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 7,442.6 | 1,565.1 | 4.76× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 13,601.8 | 2,860.0 | 4.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,025.9 | 845.7 | 4.76× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,975.2 | 1,044.7 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,927.0 | 614.0 | 4.77× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,540.9 | 532.9 | 4.77× faster |
| round | 1,024 elements | 1,319.3 | 276.6 | 4.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,980.4 | 1,044.0 | 4.77× faster |
| Output reuse: less | 8 × 3, float64 | 560.2 | 117.4 | 4.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,540.0 | 4,513.0 | 4.77× faster |
| Arguments: isclose atol | 512 × 3, float64 | 18,866.4 | 3,950.9 | 4.78× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 4,913.8 | 1,029.0 | 4.78× faster |
| linalg.det | 32 × 32 | 9,723.3 | 2,034.7 | 4.78× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 527,344.5 | 110,212.5 | 4.78× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,109.1 | 231.6 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,232.0 | 882.5 | 4.80× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,466.0 | 1,139.8 | 4.80× faster |
| bincount | 1,024 elements | 1,298.2 | 270.5 | 4.80× faster |
| matmul | 3 elements | 765.4 | 159.4 | 4.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,096.5 | 1,269.5 | 4.80× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 8,009.3 | 1,667.1 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,619.5 | 1,169.5 | 4.80× faster |
| 2D vector subtraction | existing row, tuple as left operand | 689.5 | 143.5 | 4.81× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 672.5 | 139.8 | 4.81× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,231.9 | 13,553.0 | 4.81× faster |
| count nonzero | 1,024 elements | 786.5 | 163.3 | 4.82× faster |
| random.randint | 1,024 elements | 11,580.0 | 2,404.5 | 4.82× faster |
| Output reuse: not equal | 8 × 3, float64 | 579.7 | 120.2 | 4.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,746.5 | 1,190.5 | 4.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,307.1 | 892.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,335.6 | 483.4 | 4.83× faster |
| integer pow | 1,024 elements, int64 | 2,368.6 | 489.5 | 4.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,659.0 | 4,476.1 | 4.84× faster |
| ones like | 1,024 elements | 1,433.2 | 296.1 | 4.84× faster |
| Output reuse: stack | 8 × 3, float64 | 2,129.1 | 439.7 | 4.84× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 330,661.3 | 68,259.9 | 4.84× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,690.2 | 1,174.3 | 4.85× faster |
| where | 3 elements | 818.3 | 168.7 | 4.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 693.1 | 142.8 | 4.85× faster |
| in-place bitwise or | 1,024 elements | 1,189.5 | 245.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,583.5 | 532.0 | 4.86× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 60,019.9 | 12,358.8 | 4.86× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,242.5 | 55,773.9 | 4.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,812.0 | 4,483.5 | 4.86× faster |
| 2D vector subtraction | existing row, tuple as right operand | 686.3 | 141.0 | 4.87× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 60,009.2 | 12,327.7 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,651.0 | 544.5 | 4.87× faster |
| 2D vector addition | existing row, tuple as left operand | 691.9 | 142.1 | 4.87× faster |
| integer power | 1,024 elements, int64 | 2,369.7 | 486.4 | 4.87× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,664.7 | 1,570.8 | 4.88× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 487,313.5 | 99,843.4 | 4.88× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,056.5 | 55,515.5 | 4.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,683.0 | 549.5 | 4.88× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,640.8 | 1,564.2 | 4.88× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,132.3 | 231.7 | 4.89× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,774.5 | 1,180.5 | 4.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,408.6 | 900.6 | 4.90× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,910.5 | 594.5 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,120.0 | 228.7 | 4.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 691.4 | 141.2 | 4.90× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,084.7 | 1,445.6 | 4.90× faster |
| 3D vector addition | existing row, tuple as right operand | 723.4 | 147.6 | 4.90× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,918.7 | 799.2 | 4.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,978.5 | 1,218.6 | 4.91× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 333,705.7 | 68,017.1 | 4.91× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,776.1 | 2,396.8 | 4.91× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 42,892.4 | 8,726.9 | 4.91× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,796.5 | 568.9 | 4.92× faster |
| Output reuse: greater equal | 8 × 3, float64 | 573.4 | 116.6 | 4.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,357.5 | 886.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,171.3 | 441.1 | 4.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,116.6 | 226.8 | 4.92× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 335,484.8 | 68,094.6 | 4.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,389.4 | 1,093.9 | 4.93× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,766.3 | 2,383.5 | 4.94× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 338,070.6 | 68,268.0 | 4.95× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 154,067.3 | 31,109.2 | 4.95× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,320.4 | 670.1 | 4.95× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,922.8 | 993.3 | 4.96× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,696.5 | 544.0 | 4.96× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,615.5 | 527.5 | 4.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,989.0 | 4,433.0 | 4.96× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,332.1 | 1,477.2 | 4.96× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,136.6 | 228.8 | 4.97× faster |
| Output reuse: less equal | 8 × 3, float64 | 577.6 | 116.2 | 4.97× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,735.5 | 549.9 | 4.97× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,921.6 | 36,364.0 | 4.98× faster |
| stack | 3 elements | 1,957.6 | 393.4 | 4.98× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,114.3 | 223.9 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,535.5 | 509.0 | 4.98× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,071.6 | 215.1 | 4.98× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 385,514.2 | 77,344.6 | 4.98× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,002.1 | 201.0 | 4.98× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 351,045.3 | 70,400.9 | 4.99× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,321.5 | 1,466.7 | 4.99× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 4,490.4 | 899.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,780.0 | 556.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,875.5 | 575.6 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,131.3 | 226.4 | 5.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 705.7 | 141.2 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,195.0 | 1,239.5 | 5.00× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,047.5 | 1,209.6 | 5.00× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 350,953.5 | 70,163.5 | 5.00× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 78,761.1 | 15,733.4 | 5.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,366.3 | 872.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,623.9 | 524.0 | 5.01× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 43,254.9 | 8,635.4 | 5.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,173.5 | 4,423.5 | 5.01× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,982.0 | 1,990.8 | 5.01× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,983.9 | 36,090.6 | 5.01× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,871.0 | 572.5 | 5.02× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,742.5 | 544.5 | 5.04× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,653.4 | 1,122.0 | 5.04× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,128.6 | 224.0 | 5.04× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,330.0 | 660.5 | 5.04× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,667.5 | 529.0 | 5.04× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,114.4 | 1,212.2 | 5.04× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,430.1 | 14,557.1 | 5.04× faster |
| clip | 1,024 elements | 2,197.5 | 435.6 | 5.04× faster |
| prod | 1,024 elements | 2,422.2 | 480.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,839.0 | 1,156.5 | 5.05× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 31,903.4 | 6,314.0 | 5.05× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,774.5 | 549.0 | 5.05× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,901,407.8 | 969,729.6 | 5.05× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,122.8 | 221.9 | 5.06× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,715.4 | 536.6 | 5.06× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,195.7 | 235.9 | 5.07× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,807.3 | 1,539.9 | 5.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,124.0 | 1,207.5 | 5.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,701.1 | 532.0 | 5.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,786.0 | 548.4 | 5.08× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,014.0 | 6,295.7 | 5.09× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,563.5 | 504.0 | 5.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 726.4 | 142.7 | 5.09× faster |
| 3D vector addition | existing row, tuple as left operand | 725.2 | 142.5 | 5.09× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,668.5 | 1,110.2 | 5.11× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,640.3 | 1,104.2 | 5.11× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 691.5 | 135.3 | 5.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,191.6 | 233.1 | 5.11× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,463.9 | 2,437.8 | 5.11× faster |
| 3D vector subtraction | existing row, tuple as right operand | 719.1 | 140.6 | 5.11× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,544.0 | 497.4 | 5.11× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,840.1 | 1,141.9 | 5.11× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,208.6 | 236.2 | 5.12× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 7,975.4 | 1,557.3 | 5.12× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,647.0 | 516.5 | 5.13× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,634.5 | 514.0 | 5.13× faster |
| mean: empty rows | 10,000 elements | 13,456.1 | 2,624.8 | 5.13× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,477.5 | 52,953.4 | 5.13× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,664.0 | 519.0 | 5.13× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 7,862.7 | 1,531.7 | 5.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 728.2 | 141.8 | 5.14× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,937.9 | 571.3 | 5.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,923.8 | 1,538.1 | 5.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 724.2 | 140.6 | 5.15× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,974.2 | 1,934.6 | 5.16× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,903.5 | 1,144.8 | 5.16× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 2,772.7 | 537.6 | 5.16× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,121,003.2 | 1,958,614.2 | 5.17× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,331.8 | 12,252.4 | 5.17× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,006.2 | 773.5 | 5.18× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,100.1 | 52,304.6 | 5.18× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,237.5 | 1,395.5 | 5.19× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 41,883.0 | 8,066.0 | 5.19× faster |
| broadcast to | 3 elements | 2,093.5 | 402.8 | 5.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,726.0 | 524.5 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,907.0 | 559.0 | 5.20× faster |
| Array method: mean | 1,024 elements | 2,264.3 | 435.1 | 5.20× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,943.6 | 1,140.7 | 5.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,814.5 | 922.1 | 5.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,818.5 | 539.5 | 5.22× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,647.7 | 2,228.5 | 5.23× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 376,526.1 | 72,032.8 | 5.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,435.1 | 847.5 | 5.23× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 521.3 | 99.6 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,677.0 | 1,084.0 | 5.24× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 377,610.6 | 72,090.4 | 5.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,836.5 | 541.5 | 5.24× faster |
| broadcast to | 1,024 elements | 2,113.8 | 403.3 | 5.24× faster |
| linspace: dtype=bool | 512 samples | 6,466.3 | 1,232.4 | 5.25× faster |
| outer | 3 elements | 1,791.2 | 341.4 | 5.25× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,205.2 | 2,513.0 | 5.25× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 8,048.5 | 1,531.3 | 5.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,361.5 | 1,588.0 | 5.27× faster |
| Output reuse: radians | 512 × 3, float64 | 2,358.5 | 447.7 | 5.27× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,204.8 | 1,177.6 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,824.5 | 536.0 | 5.27× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 2,834.3 | 537.3 | 5.28× faster |
| flatnonzero | 1,024 elements | 3,405.6 | 645.1 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,029.5 | 952.5 | 5.28× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,756.0 | 521.5 | 5.28× faster |
| take | 3 elements | 923.8 | 174.8 | 5.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,889.4 | 923.5 | 5.29× faster |
| integer operator.matmul | 3 elements, int64 | 752.6 | 142.0 | 5.30× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,123.6 | 4,172.9 | 5.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,803.0 | 528.0 | 5.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,854.0 | 537.5 | 5.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,465.5 | 1,217.7 | 5.31× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 185,377.6 | 34,878.6 | 5.31× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 7,647.8 | 1,437.6 | 5.32× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 315,285.0 | 59,198.8 | 5.33× faster |
| nonzero | 1,024 elements | 2,958.9 | 555.2 | 5.33× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,138.0 | 1,526.1 | 5.33× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 41,158.0 | 7,716.1 | 5.33× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 182,919.4 | 34,285.7 | 5.34× faster |
| Arguments: index range | 8 × 3, float64 | 2,131.9 | 399.5 | 5.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,773.9 | 894.2 | 5.34× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,810.0 | 526.0 | 5.34× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,230.5 | 977.0 | 5.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.8 | 896.7 | 5.35× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 315,544.0 | 58,918.5 | 5.36× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 723.4 | 135.1 | 5.36× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,459.3 | 458.1 | 5.37× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,693.2 | 1,059.2 | 5.37× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,890.8 | 1,095.9 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,055.5 | 1,126.0 | 5.38× faster |
| repeat | 1,024 elements | 2,959.8 | 550.3 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,593.5 | 1,040.0 | 5.38× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 490,446.6 | 91,152.8 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,659.5 | 1,051.5 | 5.38× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,561.9 | 5,114.5 | 5.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,804.1 | 1,077.0 | 5.39× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,757.0 | 511.0 | 5.40× faster |
| Arguments: split axis | 512 × 3, float64 | 5,710.8 | 1,057.4 | 5.40× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,768.0 | 512.5 | 5.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,175.5 | 1,143.0 | 5.40× faster |
| Array protocol: repr | 1,024 int64 elements | 29,773.3 | 5,510.6 | 5.40× faster |
| Arguments: split axis | 8 × 3, float64 | 5,661.8 | 1,047.0 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,883.0 | 533.1 | 5.41× faster |
| around | 3 elements | 936.0 | 172.9 | 5.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,258.3 | 232.4 | 5.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,240.5 | 1,521.5 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,997.5 | 921.5 | 5.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,049.0 | 930.5 | 5.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,356.9 | 434.2 | 5.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,261.6 | 232.2 | 5.43× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 171,134.0 | 31,448.6 | 5.44× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 4,909.3 | 900.5 | 5.45× faster |
| expand dims | 1,024 elements | 1,270.1 | 232.9 | 5.45× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,257.6 | 230.5 | 5.46× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,517.9 | 1,376.8 | 5.46× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,172.8 | 1,129.8 | 5.46× faster |
| Output reuse: mean | 512 × 3, float64 | 11,144.5 | 2,036.9 | 5.47× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,378,016.0 | 982,773.4 | 5.47× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,536,209.4 | 463,263.4 | 5.47× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,091.5 | 1,293.5 | 5.48× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 306,943.4 | 55,983.6 | 5.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,096.5 | 929.5 | 5.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,263.8 | 230.3 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,151.5 | 938.0 | 5.49× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,866.0 | 885.5 | 5.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 782.0 | 142.0 | 5.51× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 623.7 | 112.9 | 5.52× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,191.4 | 1,120.9 | 5.52× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 87,671.2 | 15,872.2 | 5.52× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,637.1 | 1,382.4 | 5.52× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 259,445.8 | 46,960.2 | 5.52× faster |
| argsort | 3 elements, non-monotonic | 1,131.5 | 204.8 | 5.53× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 621.4 | 112.4 | 5.53× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 671.4 | 121.4 | 5.53× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,380.7 | 430.1 | 5.53× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,501.3 | 993.9 | 5.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,854.0 | 876.0 | 5.54× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,008,791.2 | 1,986,435.6 | 5.54× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,070.7 | 552.6 | 5.56× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,229.3 | 1,120.9 | 5.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,759.5 | 1,035.5 | 5.56× faster |
| deg2rad | 1,024 elements | 1,762.7 | 316.8 | 5.56× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 43,032.0 | 7,730.6 | 5.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,673.0 | 479.5 | 5.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,176.0 | 748.5 | 5.58× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,493.6 | 1,343.0 | 5.58× faster |
| expand dims | 3 elements | 1,277.1 | 228.9 | 5.58× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,237,950.6 | 1,833,446.2 | 5.58× faster |
| radians | 1,024 elements | 1,768.6 | 316.4 | 5.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,392.5 | 784.0 | 5.60× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,278.5 | 1,655.1 | 5.61× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 307,192.0 | 54,777.0 | 5.61× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,808.0 | 500.5 | 5.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,871.5 | 2,114.0 | 5.62× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,888.3 | 2,116.8 | 5.62× faster |
| linspace: dtype=int64 | 512 samples | 7,455.7 | 1,326.9 | 5.62× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 158,366.8 | 28,183.4 | 5.62× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 730,905.6 | 129,904.8 | 5.63× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,742.7 | 665.1 | 5.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,874.0 | 510.0 | 5.64× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 738.5 | 131.0 | 5.64× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,242.1 | 1,637.6 | 5.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,364.2 | 418.7 | 5.65× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,164.3 | 129,458.6 | 5.65× faster |
| fabs | 1,024 elements | 1,803.3 | 318.5 | 5.66× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 667.9 | 117.9 | 5.66× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,580.0 | 1,336.6 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,713.5 | 478.0 | 5.68× faster |
| zeros like: dtype=bool | 8 elements | 1,139.2 | 200.4 | 5.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,972.0 | 874.2 | 5.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.5 | 457.0 | 5.69× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 671.9 | 118.1 | 5.69× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,644.7 | 990.7 | 5.70× faster |
| searchsorted | 3 elements | 946.0 | 166.0 | 5.70× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,368.3 | 10,062.6 | 5.70× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,794.5 | 490.1 | 5.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,627.9 | 810.7 | 5.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,593.5 | 454.0 | 5.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,591.0 | 452.9 | 5.72× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,195.0 | 1,606.5 | 5.72× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,685.5 | 468.0 | 5.74× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,265.1 | 219.8 | 5.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,786.9 | 484.1 | 5.76× faster |
| Arguments: interp period | 8 elements | 9,389.6 | 1,629.0 | 5.76× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,792.5 | 484.5 | 5.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,966.1 | 514.2 | 5.77× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 43,189.6 | 7,485.2 | 5.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,670.7 | 807.1 | 5.79× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,752.3 | 993.8 | 5.79× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,706.8 | 986.0 | 5.79× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 425,982.9 | 73,579.1 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,034.5 | 867.5 | 5.80× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 159,760.0 | 27,510.9 | 5.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,633.5 | 453.0 | 5.81× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,632.9 | 451.8 | 5.83× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,515.9 | 53,955.4 | 5.83× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 13,312.6 | 2,283.7 | 5.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,234.3 | 897.7 | 5.83× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,539.6 | 2,149.4 | 5.83× faster |
| array | 1,024 elements | 30,092.5 | 5,146.6 | 5.85× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 772.0 | 132.0 | 5.85× faster |
| split | 1,024 elements | 6,223.3 | 1,063.4 | 5.85× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,624.9 | 1,131.5 | 5.85× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,062.3 | 1,034.3 | 5.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,603.0 | 444.0 | 5.86× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,070.2 | 1,035.0 | 5.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,786.5 | 474.5 | 5.87× faster |
| array split | 1,024 elements | 5,671.9 | 965.8 | 5.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,671.5 | 965.5 | 5.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,662.0 | 452.6 | 5.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,348.0 | 1,585.1 | 5.90× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,877.1 | 53,375.5 | 5.90× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,659.2 | 1,128.7 | 5.90× faster |
| Output reuse: stack | 512 × 3, float64 | 6,944.7 | 1,176.7 | 5.90× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,636.1 | 1,119.5 | 5.93× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,543.0 | 429.0 | 5.93× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,255.8 | 885.8 | 5.93× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 318,231.0 | 53,616.0 | 5.94× faster |
| in-place right shift | 3 elements | 855.5 | 144.0 | 5.94× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,567.0 | 768.5 | 5.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,703.5 | 454.5 | 5.95× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,668.7 | 2,129.2 | 5.95× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,664.0 | 447.5 | 5.95× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,176.8 | 1,204.7 | 5.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,128.5 | 1,532.0 | 5.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,665.3 | 1,118.1 | 5.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 671.7 | 112.5 | 5.97× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,645.0 | 442.5 | 5.98× faster |
| Array method: sum | 3 elements | 536.9 | 89.7 | 5.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,783.0 | 464.5 | 5.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,837.0 | 473.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,129.5 | 854.0 | 6.01× faster |
| meshgrid | two 3-element vectors | 10,257.6 | 1,703.8 | 6.02× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,804.5 | 465.5 | 6.02× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,855.0 | 473.0 | 6.04× faster |
| zeros like: dtype=int | 8 elements | 1,129.9 | 187.1 | 6.04× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,437.3 | 1,065.5 | 6.04× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,610.0 | 432.0 | 6.04× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,184,434.4 | 1,850,338.6 | 6.04× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,215.0 | 862.5 | 6.05× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,687.6 | 444.5 | 6.05× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,189.4 | 196.7 | 6.05× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,694.5 | 445.6 | 6.05× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,952.2 | 322.8 | 6.05× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,586.0 | 427.5 | 6.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,929.6 | 1,144.8 | 6.05× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,416.2 | 26,661.7 | 6.05× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,722.0 | 449.5 | 6.06× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,686.5 | 443.0 | 6.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,994.5 | 822.5 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,385.0 | 722.0 | 6.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,655.5 | 437.0 | 6.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,905.0 | 477.9 | 6.08× faster |
| inner | 3 elements | 722.3 | 118.7 | 6.08× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,666.2 | 1,588.8 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,375.0 | 719.1 | 6.08× faster |
| zeros like: dtype=bool | 512 elements | 1,213.7 | 199.5 | 6.09× faster |
| split | 3 elements | 5,498.8 | 902.3 | 6.09× faster |
| operator.matmul | 3 elements | 786.8 | 128.6 | 6.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,581.5 | 911.5 | 6.12× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,563,605.0 | 745,230.0 | 6.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 669.7 | 109.3 | 6.13× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 906,101.0 | 147,862.8 | 6.13× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,083.4 | 2,134.8 | 6.13× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,690.3 | 601.7 | 6.13× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,662.0 | 433.5 | 6.14× faster |
| zeros like: dtype=float | 8 elements | 1,140.9 | 185.3 | 6.16× faster |
| array split | 3 elements | 4,974.9 | 808.0 | 6.16× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,585,937.0 | 744,717.0 | 6.16× faster |
| in-place bitwise or | 3 elements | 875.0 | 142.0 | 6.16× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 928,682.8 | 150,722.8 | 6.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,636.0 | 427.4 | 6.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,658.5 | 430.5 | 6.18× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,603.5 | 421.5 | 6.18× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,903.0 | 469.5 | 6.18× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,532.0 | 409.5 | 6.18× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,136.7 | 345.4 | 6.19× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,253.4 | 202.6 | 6.19× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,616.5 | 423.0 | 6.19× faster |
| in-place bitwise xor | 3 elements | 878.0 | 141.9 | 6.19× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,728.5 | 441.0 | 6.19× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,360.3 | 219.8 | 6.19× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,144.7 | 828.4 | 6.21× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,009.4 | 1,128.0 | 6.21× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,576.5 | 414.5 | 6.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,786.1 | 447.6 | 6.22× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,018.3 | 1,127.1 | 6.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,520.0 | 1,046.0 | 6.23× faster |
| interp.periodic | 3 elements | 9,085.9 | 1,457.2 | 6.24× faster |
| zeros like: dtype=int | 512 elements | 1,359.7 | 218.0 | 6.24× faster |
| in-place bitwise and | 3 elements | 880.0 | 141.1 | 6.24× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 918,670.6 | 147,167.8 | 6.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,575.5 | 412.5 | 6.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,541.5 | 407.0 | 6.24× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,506.5 | 1,040.9 | 6.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,785.5 | 445.5 | 6.25× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,367.8 | 218.5 | 6.26× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,867.4 | 458.0 | 6.26× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,379.9 | 539.0 | 6.27× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,577.7 | 889.2 | 6.27× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,870.0 | 457.5 | 6.27× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,257.3 | 200.4 | 6.27× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,597.4 | 414.0 | 6.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,634.0 | 1,054.1 | 6.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,609.0 | 414.4 | 6.30× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 331,428.6 | 52,645.8 | 6.30× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,139.0 | 1,451.1 | 6.30× faster |
| allclose | 1,024 elements | 18,772.8 | 2,975.5 | 6.31× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,602.3 | 887.9 | 6.31× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 924,553.2 | 146,440.4 | 6.31× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,747.3 | 909.3 | 6.32× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 331,440.1 | 52,430.2 | 6.32× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,499.7 | 2,926.2 | 6.32× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,218.4 | 3,197.5 | 6.32× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,786.5 | 440.5 | 6.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 401.0 | 6.34× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,889.2 | 455.6 | 6.34× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,916.2 | 774.2 | 6.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,837.0 | 1,389.5 | 6.36× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,332.8 | 209.4 | 6.36× faster |
| zeros like: dtype=float | 512 elements | 1,385.9 | 217.7 | 6.37× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,117.0 | 1,114.1 | 6.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,180.3 | 340.7 | 6.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,152.6 | 336.1 | 6.40× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,965.0 | 1,243.3 | 6.41× faster |
| in-place left shift | 3 elements | 913.5 | 142.5 | 6.41× faster |
| 2D vector cross product | pre-existing rows | 449.4 | 70.1 | 6.41× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,968.5 | 929.9 | 6.42× faster |
| Array method: mean | 3 elements | 1,891.6 | 294.2 | 6.43× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,114.4 | 483.8 | 6.44× faster |
| unique: return index | 512 elements | 14,905.7 | 2,313.6 | 6.44× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,105.0 | 24,668.7 | 6.45× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,356.6 | 675.0 | 6.45× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 350,384.6 | 54,187.4 | 6.47× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 360,959.6 | 55,792.2 | 6.47× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,084.9 | 321.8 | 6.48× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 351,344.7 | 54,211.1 | 6.48× faster |
| in-place mod | 3 elements | 909.0 | 139.9 | 6.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,494.0 | 1,305.0 | 6.51× faster |
| ptp | 3 elements | 2,028.0 | 311.5 | 6.51× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,766.5 | 1,653.6 | 6.51× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,722.0 | 1,335.5 | 6.53× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,835.9 | 1,655.7 | 6.54× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,741.9 | 266.1 | 6.55× faster |
| argmin | 3 elements | 944.4 | 144.3 | 6.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,778.1 | 1,340.0 | 6.55× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,946.0 | 602.0 | 6.56× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,605.6 | 1,921.8 | 6.56× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,016.3 | 1,221.4 | 6.56× faster |
| sum | 1,024 elements | 1,587.6 | 241.8 | 6.57× faster |
| argmax | 3 elements | 944.9 | 143.7 | 6.58× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,561.7 | 12,369.3 | 6.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,869.0 | 1,343.4 | 6.60× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,571.3 | 3,114.8 | 6.60× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,985.3 | 1,208.6 | 6.61× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,935.5 | 595.5 | 6.61× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 487,954.2 | 73,688.0 | 6.62× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,802.4 | 1,779.9 | 6.63× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,376.0 | 659.8 | 6.63× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,935.2 | 1,195.0 | 6.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,503.5 | 1,280.0 | 6.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,104.7 | 918.8 | 6.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,102.5 | 617.0 | 6.65× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,999.2 | 1,200.4 | 6.66× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,159.8 | 1,072.3 | 6.68× faster |
| ones like | 3 elements | 1,052.0 | 157.5 | 6.68× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,164.0 | 1,068.5 | 6.70× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 121,307.2 | 18,080.6 | 6.71× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,124.8 | 912.5 | 6.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,380.9 | 499.6 | 6.77× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 13,607.5 | 2,009.7 | 6.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,259.5 | 1,072.0 | 6.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,521.0 | 1,257.5 | 6.78× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,488.3 | 952.4 | 6.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,130.5 | 899.3 | 6.82× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,180,022.8 | 759,511.0 | 6.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,874.9 | 1,300.5 | 6.82× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,678.6 | 391.9 | 6.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,484.5 | 800.0 | 6.86× faster |
| in-place add | 3 elements | 898.5 | 131.0 | 6.86× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,879.6 | 274.0 | 6.86× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,746.2 | 1,565.8 | 6.86× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 734,283.8 | 106,839.0 | 6.87× faster |
| remainder | 1,024 elements | 8,055.8 | 1,171.7 | 6.88× faster |
| mod | 1,024 elements | 8,062.7 | 1,172.0 | 6.88× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 734,338.0 | 106,730.2 | 6.88× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,790.9 | 1,565.2 | 6.89× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,465.3 | 9,775.5 | 6.90× faster |
| hstack | 3 elements | 1,260.1 | 182.4 | 6.91× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 372,295.8 | 53,881.8 | 6.91× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 31,501.0 | 4,555.8 | 6.91× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 31,595.5 | 4,559.8 | 6.93× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 170,078.9 | 24,529.3 | 6.93× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,814.2 | 1,703.7 | 6.93× faster |
| ravel multi index | 1,024 elements | 5,767.2 | 830.9 | 6.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,296.5 | 762.5 | 6.95× faster |
| in-place subtract | 3 elements | 893.0 | 128.5 | 6.95× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 887,079.0 | 127,581.8 | 6.95× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 372,606.0 | 53,574.2 | 6.95× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,926.4 | 1,139.6 | 6.96× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,719.0 | 821.2 | 6.96× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 91,237.7 | 13,060.7 | 6.99× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,033.8 | 1,864.8 | 6.99× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 709.5 | 101.5 | 6.99× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 91,012.0 | 13,014.7 | 6.99× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,378.3 | 767.4 | 7.01× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,492.1 | 926.3 | 7.01× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,740.1 | 819.0 | 7.01× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 871,267.4 | 124,100.2 | 7.02× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 169,318.0 | 24,019.4 | 7.05× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,548.3 | 927.3 | 7.06× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,651.5 | 375.0 | 7.07× faster |
| indices | 2 × 2 | 2,256.5 | 318.5 | 7.09× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,577.7 | 9,661.0 | 7.10× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,416.8 | 903.6 | 7.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,725.1 | 805.7 | 7.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,122.0 | 580.0 | 7.11× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 170,513.2 | 23,958.8 | 7.12× faster |
| tile | 1,024 elements | 2,907.7 | 408.2 | 7.12× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 87,167.8 | 12,218.3 | 7.13× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,097.5 | 993.3 | 7.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,557.7 | 497.5 | 7.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,709.5 | 2,472.0 | 7.16× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,340.0 | 5,202.7 | 7.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,361.5 | 606.0 | 7.20× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,084.9 | 427.9 | 7.21× faster |
| linspace | 1,024 elements | 5,423.8 | 752.0 | 7.21× faster |
| Output reuse: prod | 512 × 3, float64 | 8,560.1 | 1,184.1 | 7.23× faster |
| Output reuse: take | 512 × 3, float64 | 3,577.9 | 494.8 | 7.23× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,441.8 | 475.2 | 7.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,820.5 | 527.5 | 7.24× faster |
| zeros like | 1,024 elements | 1,271.0 | 175.3 | 7.25× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,370,209.2 | 739,993.6 | 7.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,155.1 | 296.7 | 7.26× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,955.8 | 1,230.1 | 7.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,735.7 | 786.5 | 7.29× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,446.9 | 472.1 | 7.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,107.0 | 424.0 | 7.33× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,182.0 | 5,073.7 | 7.33× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,507.2 | 885.7 | 7.35× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 183,854.0 | 25,013.5 | 7.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,268.9 | 580.3 | 7.36× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,169.9 | 974.3 | 7.36× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,990.1 | 270.3 | 7.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,662.0 | 1,583.5 | 7.36× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,571.6 | 348.0 | 7.39× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,424.6 | 866.7 | 7.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,431.1 | 732.0 | 7.42× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 183,828.4 | 24,768.4 | 7.42× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 293,438.1 | 39,524.9 | 7.42× faster |
| linspace: endpoint=False | 512 samples | 4,702.7 | 631.6 | 7.45× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,723.8 | 231.4 | 7.45× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 944,050.8 | 126,471.6 | 7.46× faster |
| round | 3 elements | 943.1 | 126.0 | 7.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,988.2 | 398.9 | 7.49× faster |
| Output reuse: round | 8 × 3, float64 | 874.1 | 116.5 | 7.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,820.0 | 508.4 | 7.51× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,969.3 | 395.1 | 7.52× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,861.2 | 3,703.3 | 7.52× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 708.1 | 94.1 | 7.53× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,530.8 | 8,171.5 | 7.53× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,163.8 | 552.4 | 7.54× faster |
| in-place multiply | 3 elements | 965.5 | 128.0 | 7.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,172.0 | 420.0 | 7.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,746.8 | 1,025.5 | 7.55× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,543.1 | 204.3 | 7.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,601.0 | 343.6 | 7.57× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 720.6 | 95.0 | 7.58× faster |
| in-place true divide | 3 elements | 955.5 | 126.0 | 7.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,764.0 | 1,022.6 | 7.59× faster |
| cumsum | 3 elements | 1,416.9 | 186.6 | 7.59× faster |
| mean: empty rows | 576 elements | 6,736.3 | 885.0 | 7.61× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 184,080.5 | 24,173.0 | 7.62× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 183,935.3 | 24,145.0 | 7.62× faster |
| random.uniform | 3 elements | 1,714.8 | 224.1 | 7.65× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 407,518.2 | 53,000.1 | 7.69× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,997.5 | 53,904.7 | 7.70× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,871.3 | 53,834.2 | 7.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 720.8 | 93.5 | 7.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,051.6 | 654.5 | 7.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 729.2 | 94.4 | 7.73× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 729.1 | 94.3 | 7.73× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 942,731.6 | 121,974.2 | 7.73× faster |
| isneginf | 3 elements | 1,220.6 | 157.8 | 7.74× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,815.3 | 8,096.3 | 7.76× faster |
| squared length | 16,384 values, stepped bool | 5,881.7 | 757.7 | 7.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,516.0 | 710.0 | 7.77× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,475.6 | 189.9 | 7.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,498.5 | 320.4 | 7.80× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,660.8 | 212.7 | 7.81× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,401.5 | 307.5 | 7.81× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,782.0 | 355.0 | 7.84× faster |
| std | 1,024 elements | 10,998.9 | 1,402.5 | 7.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,839.2 | 2,529.7 | 7.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,810.0 | 357.5 | 7.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,644.7 | 463.5 | 7.86× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 747.5 | 95.0 | 7.87× faster |
| var | 1,024 elements | 10,625.7 | 1,346.7 | 7.89× faster |
| clip | 3 elements | 1,730.7 | 218.8 | 7.91× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,674.5 | 2,738.5 | 7.91× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,946.1 | 244.7 | 7.95× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 307,148.6 | 38,593.9 | 7.96× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,511.0 | 315.5 | 7.96× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,983.0 | 626.0 | 7.96× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 307,002.6 | 38,549.3 | 7.96× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 306,871.0 | 38,506.8 | 7.97× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 308,010.9 | 38,623.3 | 7.97× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,893.1 | 613.5 | 7.98× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,489.2 | 562.8 | 7.98× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,113.4 | 264.0 | 8.00× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,829.4 | 353.0 | 8.02× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,778.6 | 720.3 | 8.02× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,635.5 | 328.5 | 8.02× faster |
| Output reuse: std | 512 × 3, float64 | 29,512.1 | 3,668.8 | 8.04× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,732.4 | 711.5 | 8.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,675.5 | 456.2 | 8.06× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,467.0 | 305.0 | 8.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,039.5 | 375.0 | 8.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,661.0 | 328.0 | 8.11× faster |
| Output reuse: amin | 512 × 3, float64 | 18,756.6 | 2,307.6 | 8.13× faster |
| linspace: retstep=True | 512 samples | 5,444.4 | 668.0 | 8.15× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,879.1 | 230.3 | 8.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,765.0 | 338.0 | 8.18× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,754.0 | 336.5 | 8.18× faster |
| ones | 3 elements | 810.7 | 98.7 | 8.21× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,344.5 | 529.0 | 8.21× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,625.2 | 2,506.0 | 8.23× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,490.5 | 302.6 | 8.23× faster |
| dot | 3 elements | 563.3 | 68.3 | 8.25× faster |
| mean | 1,024 elements | 2,601.1 | 314.8 | 8.26× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,198.0 | 749.0 | 8.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,112.0 | 375.0 | 8.30× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,360.0 | 283.9 | 8.31× faster |
| 2D vector dot product | pre-existing rows | 572.7 | 68.8 | 8.32× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 26,031.7 | 3,121.0 | 8.34× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,345.0 | 400.5 | 8.35× faster |
| Output reuse: sum | 8 × 3, float64 | 1,809.5 | 216.6 | 8.35× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,216.1 | 744.1 | 8.35× faster |
| operator.divmod | 1,024 elements | 10,195.0 | 1,217.4 | 8.37× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,127.0 | 1,446.8 | 8.38× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,764.7 | 2,349.7 | 8.41× faster |
| 3D vector dot product | pre-existing rows | 572.7 | 68.0 | 8.42× faster |
| diagflat | 32 elements | 4,402.2 | 521.5 | 8.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,027.0 | 595.0 | 8.45× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,328.5 | 275.6 | 8.45× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,239.7 | 381.7 | 8.49× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,939.0 | 346.0 | 8.49× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 862.7 | 101.4 | 8.50× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 651,674.6 | 76,571.7 | 8.51× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,313.9 | 1,445.5 | 8.52× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,039.5 | 356.5 | 8.53× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,262.5 | 382.5 | 8.53× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,415.0 | 282.9 | 8.54× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,494.6 | 175.0 | 8.54× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,604.5 | 3,233.1 | 8.54× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,844.0 | 3,495.3 | 8.54× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 353,726.7 | 41,369.4 | 8.55× faster |
| Arguments: std correction | 512 × 3, float64 | 29,636.5 | 3,465.4 | 8.55× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 654,859.6 | 76,544.7 | 8.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,422.0 | 283.0 | 8.56× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,730.9 | 319.0 | 8.56× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,031.1 | 3,507.4 | 8.56× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 353,515.3 | 41,284.4 | 8.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,854.0 | 333.0 | 8.57× faster |
| Output reuse: amax | 512 × 3, float64 | 18,783.1 | 2,190.4 | 8.58× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 349,438.4 | 40,714.7 | 8.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 350,160.2 | 40,763.9 | 8.59× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,457.1 | 1,448.9 | 8.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,096.0 | 358.5 | 8.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,558.5 | 296.0 | 8.64× faster |
| isclose | 1,024 elements | 17,259.3 | 1,988.6 | 8.68× faster |
| diagflat | 3 elements | 3,717.1 | 427.6 | 8.69× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,447.6 | 166.3 | 8.71× faster |
| integer divmod | 1,024 elements, int64 | 10,138.8 | 1,164.2 | 8.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,235.5 | 256.0 | 8.73× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,866.9 | 1,015.1 | 8.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,354.6 | 3,013.0 | 8.75× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,157.9 | 53,313.8 | 8.76× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,249.8 | 256.4 | 8.78× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,727.9 | 1,448.6 | 8.79× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,452.3 | 53,109.4 | 8.80× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,437.0 | 162.9 | 8.82× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,425.5 | 500.7 | 8.84× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,536.8 | 626.4 | 8.84× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,968.8 | 221.4 | 8.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,344.5 | 376.0 | 8.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,292.0 | 594.5 | 8.90× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,737.0 | 1,205.6 | 8.91× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 732,104.4 | 82,141.0 | 8.91× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,519.7 | 618.9 | 8.92× faster |
| linspace: dtype=float64 | 512 samples | 5,842.9 | 654.5 | 8.93× faster |
| zeros like | 3 elements | 971.8 | 108.3 | 8.97× faster |
| squared length | 3 elements | 597.8 | 66.6 | 8.98× faster |
| Output reuse: prod | 8 × 3, float64 | 1,734.8 | 193.2 | 8.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,516.5 | 280.0 | 8.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,257.5 | 361.5 | 9.01× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,424.0 | 379.5 | 9.02× faster |
| Output reuse: all | 8 × 3, float64 | 1,712.5 | 189.8 | 9.02× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,688.3 | 36,652.1 | 9.05× faster |
| Output reuse: amin | 8 × 3, float64 | 1,965.8 | 216.9 | 9.06× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,730.2 | 80,726.3 | 9.06× faster |
| linspace: dtype=int64 | 8 samples | 5,881.3 | 648.6 | 9.07× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,530.5 | 279.0 | 9.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,144.0 | 346.6 | 9.07× faster |
| Output reuse: var | 512 × 3, float64 | 28,372.8 | 3,126.9 | 9.07× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 327,413.2 | 36,074.7 | 9.08× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 653,914.0 | 72,018.7 | 9.08× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 327,163.0 | 35,963.5 | 9.10× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,630.3 | 36,422.1 | 9.11× faster |
| prod | 3 elements | 1,284.7 | 141.0 | 9.11× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,922.8 | 538.9 | 9.14× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,930.6 | 320.5 | 9.14× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,078.4 | 664.6 | 9.15× faster |
| Output reuse: amax | 8 × 3, float64 | 1,951.6 | 213.3 | 9.15× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,703.4 | 51,072.7 | 9.16× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 656,825.4 | 71,670.0 | 9.16× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,682.1 | 35,936.6 | 9.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,543.5 | 277.0 | 9.18× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 469,431.4 | 51,071.2 | 9.19× faster |
| 3D vector squared length | pre-existing rows | 610.8 | 66.4 | 9.20× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 330,400.5 | 35,838.8 | 9.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,459.2 | 1,676.6 | 9.22× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,067.0 | 332.5 | 9.22× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,516.5 | 272.5 | 9.23× faster |
| 2D vector squared length | pre-existing rows | 604.2 | 65.4 | 9.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,136.0 | 337.5 | 9.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,701.5 | 290.0 | 9.32× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,382.0 | 255.0 | 9.34× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,341.0 | 3,031.0 | 9.35× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,625.2 | 173.6 | 9.36× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,754.1 | 293.0 | 9.40× faster |
| linalg.det | 3 × 3 | 2,498.7 | 265.6 | 9.41× faster |
| cumprod | 3 elements | 1,306.3 | 138.8 | 9.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,746.5 | 609.0 | 9.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,663.5 | 282.0 | 9.44× faster |
| determinant | 3 × 3 | 2,510.1 | 265.7 | 9.45× faster |
| any | 3 elements | 1,786.3 | 188.6 | 9.47× faster |
| Output reuse: any | 8 × 3, float64 | 1,756.2 | 185.2 | 9.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,457.5 | 258.9 | 9.49× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,126.1 | 49,094.4 | 9.51× faster |
| Arguments: var correction | 512 × 3, float64 | 28,393.6 | 2,980.8 | 9.53× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,488.0 | 48,815.7 | 9.58× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,689.0 | 280.5 | 9.59× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,826.2 | 190.4 | 9.59× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,167.5 | 536.6 | 9.63× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,787.8 | 1,119.0 | 9.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,733.5 | 283.5 | 9.64× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,069.7 | 3,011.1 | 9.65× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,706.5 | 280.0 | 9.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,688.7 | 277.8 | 9.68× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,701.6 | 278.5 | 9.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,366.5 | 243.0 | 9.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,645.5 | 579.5 | 9.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,048.0 | 312.5 | 9.75× faster |
| unique: return index | 8 elements | 4,973.4 | 509.6 | 9.76× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,766.1 | 2,943.4 | 9.77× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,521.0 | 257.5 | 9.79× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,745.5 | 3,034.5 | 9.80× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 375,906.9 | 38,308.4 | 9.81× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,720.0 | 277.0 | 9.82× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,387.0 | 243.0 | 9.82× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 158,233.7 | 16,096.7 | 9.83× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,839.5 | 898.7 | 9.84× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 376,467.3 | 38,269.2 | 9.84× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 376,843.9 | 38,237.4 | 9.86× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 377,483.9 | 38,271.5 | 9.86× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,372.2 | 8,235.5 | 9.88× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,667.3 | 267.8 | 9.96× faster |
| Output reuse: all | 512 × 3, float64 | 8,256.0 | 828.8 | 9.96× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,936.8 | 41,539.4 | 9.99× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 23,309.4 | 2,332.8 | 9.99× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,930.0 | 41,520.8 | 9.99× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,328.4 | 233.0 | 9.99× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,464.1 | 246.4 | 10.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,179.1 | 517.8 | 10.00× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 378,898.1 | 37,876.7 | 10.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,848.0 | 184.4 | 10.02× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 670.0 | 66.8 | 10.03× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 670.9 | 66.7 | 10.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,564.0 | 254.9 | 10.06× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,556.0 | 254.0 | 10.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 382,363.0 | 37,977.9 | 10.07× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,428.7 | 141.5 | 10.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,167.5 | 313.5 | 10.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 386,060.9 | 37,954.4 | 10.17× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,789.3 | 175.8 | 10.18× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 385,736.7 | 37,875.4 | 10.18× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,373.9 | 36,391.9 | 10.23× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,218.1 | 216.4 | 10.25× faster |
| isposinf | 3 elements | 1,612.5 | 157.1 | 10.27× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,231.6 | 216.9 | 10.29× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,185.1 | 36,245.8 | 10.32× faster |
| Output reuse: take | 8 × 3, float64 | 1,488.8 | 144.1 | 10.33× faster |
| linspace: dtype=bool | 8 samples | 5,539.3 | 535.8 | 10.34× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,409.4 | 329.8 | 10.34× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,057.3 | 489.1 | 10.34× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,531.5 | 244.5 | 10.36× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,396.9 | 327.9 | 10.36× faster |
| Output reuse: clip | 8 × 3, float64 | 1,753.6 | 169.2 | 10.37× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,083,038.2 | 489,254.6 | 10.39× faster |
| Array method: all | 3 elements | 958.4 | 92.0 | 10.42× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,750.9 | 548.9 | 10.48× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 145,345.3 | 13,865.0 | 10.48× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 37,736.4 | 3,585.1 | 10.53× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 11,881.7 | 1,128.4 | 10.53× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,789.4 | 3,482.4 | 10.56× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,962.2 | 38,764.5 | 10.70× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,942.7 | 38,731.6 | 10.71× faster |
| linspace: endpoint=False | 8 samples | 4,009.9 | 373.9 | 10.72× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 22,631.8 | 2,106.4 | 10.74× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 89,414.7 | 8,288.6 | 10.79× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 22,466.7 | 2,080.2 | 10.80× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 145,117.7 | 13,430.3 | 10.81× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 173,996.5 | 16,066.3 | 10.83× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,956.4 | 272.6 | 10.85× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 22,658.5 | 2,084.6 | 10.87× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 12,344.7 | 1,135.4 | 10.87× faster |
| linspace: subnormal scalar endpoints | 8 samples | 5,772.8 | 530.7 | 10.88× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,782.2 | 345.5 | 10.95× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,750.0 | 342.5 | 10.95× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,359.2 | 1,127.3 | 10.96× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,066.9 | 461.7 | 10.98× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,101.1 | 1,371.3 | 11.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,127.1 | 1,370.8 | 11.04× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,862,962.2 | 979,448.0 | 11.09× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 23,236.8 | 2,094.4 | 11.09× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,176.6 | 105.4 | 11.16× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,050.2 | 2,866.8 | 11.18× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,481,363.6 | 488,736.6 | 11.22× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 371,922.4 | 33,102.9 | 11.24× faster |
| any | 1,024 elements | 2,176.3 | 193.1 | 11.27× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 12,836.4 | 1,136.8 | 11.29× faster |
| linspace: retstep=True | 8 samples | 4,648.1 | 409.6 | 11.35× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,865.9 | 340.5 | 11.35× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,142.9 | 32,949.7 | 11.35× faster |
| Arguments: unique options | 512 elements | 31,219.3 | 2,732.1 | 11.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,107.4 | 1,317.8 | 11.46× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,764.7 | 27,337.8 | 11.62× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,380,054.2 | 978,855.6 | 11.63× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,246.1 | 193.1 | 11.63× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 145,530.7 | 12,504.7 | 11.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,910.5 | 1,107.0 | 11.66× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,966.4 | 27,180.1 | 11.70× faster |
| Arguments: size axis | 512 × 3, float64 | 1,842.2 | 156.1 | 11.80× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 317,840.0 | 26,919.1 | 11.81× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,085.8 | 26,869.8 | 11.84× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,658.4 | 645.5 | 11.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,535.0 | 1,049.9 | 11.94× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,780.2 | 232.6 | 11.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,475.5 | 1,043.5 | 11.96× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,144.9 | 1,517.0 | 11.96× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 7,709.8 | 639.9 | 12.05× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,716.8 | 223.9 | 12.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,745.5 | 1,049.0 | 12.15× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,953.8 | 28,202.8 | 12.16× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,088.3 | 252.7 | 12.22× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 345,614.2 | 28,188.2 | 12.26× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 149,717.4 | 12,184.0 | 12.29× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,250.1 | 27,990.8 | 12.30× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,666.7 | 135.4 | 12.31× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 344,932.5 | 27,975.3 | 12.33× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,326.5 | 27,949.2 | 12.36× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,741.3 | 221.7 | 12.36× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,481.3 | 27,905.3 | 12.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 345,723.2 | 27,923.7 | 12.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,858.5 | 2,317.0 | 12.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 346,067.6 | 27,783.2 | 12.46× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,921.4 | 234.4 | 12.47× faster |
| integer mod | 1,024 elements, int64 | 8,469.5 | 676.4 | 12.52× faster |
| integer remainder | 1,024 elements, int64 | 8,466.2 | 674.8 | 12.55× faster |
| Arguments: size axis | 8 × 3, float64 | 1,828.6 | 145.6 | 12.56× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 21,547.9 | 1,697.0 | 12.70× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,063.3 | 1,653.7 | 12.74× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,417.5 | 658.9 | 12.78× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,759.0 | 372.1 | 12.79× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,257.6 | 28,941.5 | 12.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,304.5 | 1,034.0 | 12.87× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,494.3 | 504.7 | 12.87× faster |
| integer floor divide | 1,024 elements, int64 | 8,382.4 | 650.7 | 12.88× faster |
| mean | 3 elements | 2,222.2 | 172.2 | 12.90× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,761.6 | 213.9 | 12.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,458.5 | 1,041.0 | 12.93× faster |
| linspace: dtype=float64 | 8 samples | 5,050.4 | 390.4 | 12.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,562.6 | 1,047.5 | 12.95× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,605.8 | 28,854.4 | 12.95× faster |
| tile | 3 elements | 2,378.8 | 183.2 | 12.98× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,002.0 | 2,078.4 | 12.99× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,274.3 | 1,546.9 | 13.11× faster |
| random.seed | seed value | 1,437.4 | 109.5 | 13.12× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,491.1 | 4,597.3 | 13.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,173.8 | 1,225.4 | 13.20× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,038.1 | 20,603.4 | 13.20× faster |
| amin | 3 elements | 1,271.5 | 96.3 | 13.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,943.0 | 373.5 | 13.23× faster |
| amax | 3 elements | 1,264.2 | 95.4 | 13.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,713.2 | 4,583.0 | 13.25× faster |
| linalg.norm | 3 elements | 1,051.0 | 79.1 | 13.28× faster |
| sum | 3 elements | 1,305.6 | 98.2 | 13.30× faster |
| argwhere | 3 elements | 1,947.1 | 146.4 | 13.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,397.5 | 1,005.5 | 13.32× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,299.1 | 1,518.3 | 13.37× faster |
| unravel index | 1,024 elements | 15,417.4 | 1,148.1 | 13.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,718.7 | 4,549.3 | 13.57× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 175,811.8 | 12,949.2 | 13.58× faster |
| roll | 1,024 elements | 6,276.7 | 462.2 | 13.58× faster |
| unique: axis=0, return counts | 512 × 2 | 194,849.3 | 14,335.9 | 13.59× faster |
| Arguments: randint dtype | 8 Boolean elements | 4,931.1 | 362.5 | 13.60× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,921.3 | 4,513.8 | 13.72× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,491.8 | 4,612.8 | 13.76× faster |
| 3D vector length (norm) | pre-existing rows | 1,091.3 | 79.2 | 13.78× faster |
| operator.floordiv | 1,024 elements | 8,492.4 | 612.9 | 13.86× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 64,015.6 | 4,589.7 | 13.95× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,275.4 | 4,567.7 | 14.07× faster |
| 2D vector length (norm) | pre-existing rows | 1,093.1 | 77.4 | 14.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,779.5 | 337.0 | 14.18× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,468.9 | 4,537.0 | 14.21× faster |
| distance | 3 elements | 1,624.0 | 114.0 | 14.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,822.5 | 338.1 | 14.26× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,511.6 | 105.9 | 14.28× faster |
| 2D vector distance | pre-existing rows | 1,619.6 | 113.1 | 14.32× faster |
| 3D vector distance | pre-existing rows | 1,633.6 | 113.8 | 14.36× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 652,170.8 | 45,295.8 | 14.40× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 655,559.0 | 45,506.5 | 14.41× faster |
| Output reuse: any | 512 × 3, float64 | 7,427.8 | 515.2 | 14.42× faster |
| unique: axis=0, return index | 512 × 2 | 204,712.4 | 14,179.4 | 14.44× faster |
| 3D vector squared distance | pre-existing rows | 1,037.1 | 71.8 | 14.44× faster |
| 2D vector squared distance | pre-existing rows | 1,025.1 | 70.9 | 14.47× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,255.7 | 4,356.6 | 14.52× faster |
| squared distance | 3 elements | 1,048.4 | 71.9 | 14.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,889.0 | 332.9 | 14.68× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,933.8 | 871.6 | 14.84× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,352.0 | 4,304.1 | 14.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,171.5 | 344.5 | 15.01× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,037.5 | 793.0 | 15.18× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,601.8 | 1,547.7 | 15.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,007.5 | 784.0 | 15.32× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,607.1 | 169.8 | 15.36× faster |
| random.randint | 3 elements | 4,212.4 | 273.9 | 15.38× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,658.5 | 4,393.5 | 15.63× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,834.6 | 1,842.0 | 15.65× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,872.0 | 14,544.5 | 15.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,738.3 | 939.7 | 15.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,808.8 | 940.5 | 15.75× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,836.5 | 1,806.5 | 15.96× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 328,265.1 | 20,434.5 | 16.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,497.5 | 4,323.6 | 16.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,081.1 | 750.5 | 16.10× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 328,336.8 | 20,382.7 | 16.11× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 327,918.0 | 20,308.6 | 16.15× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,332.7 | 20,372.6 | 16.26× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 5,198.3 | 319.0 | 16.30× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,822.9 | 20,403.6 | 16.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,957.0 | 732.0 | 16.34× faster |
| sum | 128 values, packed bool | 2,037.0 | 124.7 | 16.34× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,331.6 | 20,258.6 | 16.36× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,753.8 | 20,187.5 | 16.48× faster |
| Output reuse: mean | 8 × 3, float64 | 3,641.1 | 220.8 | 16.49× faster |
| all | 3 elements | 1,823.7 | 110.3 | 16.53× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 332,990.4 | 20,125.9 | 16.55× faster |
| roll | 3 elements | 5,605.3 | 337.3 | 16.62× faster |
| normalize | 3 elements | 1,846.1 | 110.5 | 16.70× faster |
| nansum | 1,024 elements, finite/NaN | 7,122.0 | 425.1 | 16.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,031.0 | 771.9 | 16.88× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,044.9 | 297.4 | 16.96× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,188.7 | 188.0 | 16.97× faster |
| 3D vector normalization | pre-existing rows | 1,877.2 | 110.5 | 16.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,979.0 | 351.0 | 17.03× faster |
| 2D vector normalization | pre-existing rows | 1,880.4 | 109.3 | 17.20× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,074.0 | 291.6 | 17.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,126.5 | 352.0 | 17.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,884.0 | 740.0 | 17.41× faster |
| linspace | 3 elements | 4,297.6 | 244.8 | 17.56× faster |
| nanmin | 3 elements, finite/NaN | 2,420.4 | 135.4 | 17.88× faster |
| nanmax | 3 elements, finite/NaN | 2,463.3 | 137.1 | 17.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,979.5 | 719.6 | 18.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,029.6 | 719.0 | 18.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,602.0 | 196.3 | 18.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,977.5 | 325.0 | 18.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,663.2 | 197.0 | 18.60× faster |
| Output reuse: var | 8 × 3, float64 | 9,282.4 | 498.6 | 18.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,752.7 | 146.8 | 18.75× faster |
| unique | 1,024 elements | 10,390.3 | 545.8 | 19.04× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,067.8 | 265.1 | 19.11× faster |
| unique: return counts | 8 elements | 8,916.9 | 462.9 | 19.26× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,661.5 | 760.0 | 19.29× faster |
| allclose | 16 × 16, strided float64, broadcast column | 21,258.8 | 1,089.3 | 19.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,874.9 | 196.4 | 19.73× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,899.5 | 297.0 | 19.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,979.5 | 543.0 | 20.22× faster |
| Array protocol: contains | 3 int64 elements | 1,364.1 | 66.8 | 20.41× faster |
| coplanar: integer points | 576 elements | 33,132.1 | 1,620.3 | 20.45× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,355.5 | 1,184.9 | 20.55× faster |
| Output reuse: std | 8 × 3, float64 | 9,922.4 | 473.0 | 20.98× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,005.5 | 1,189.0 | 21.03× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,309.0 | 964.6 | 21.05× faster |
| Arguments: unique equal nan | 8 elements | 8,531.8 | 405.0 | 21.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,931.5 | 515.5 | 21.21× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,610.1 | 213.4 | 21.61× faster |
| isclose | 16 × 16, strided float64, broadcast column | 19,514.4 | 900.4 | 21.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,974.4 | 2,852.9 | 21.72× faster |
| sum | 16,384 values, packed bool | 9,731.0 | 445.1 | 21.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,866.0 | 221.8 | 21.94× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 62,207.1 | 2,831.6 | 21.97× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,690.8 | 2,805.9 | 22.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,592.0 | 514.0 | 22.55× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,763.6 | 2,774.0 | 22.63× faster |
| in-place mod | 1,024 elements | 9,096.0 | 400.0 | 22.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,639.5 | 506.5 | 22.98× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,190.5 | 434.3 | 23.46× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,158.5 | 764.5 | 23.75× faster |
| nansum | 3 elements, finite/NaN | 3,541.1 | 142.5 | 24.85× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 34,361.1 | 1,381.5 | 24.87× faster |
| Arguments: isclose atol | 8 × 3, float64 | 13,450.3 | 534.3 | 25.17× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 13,471.2 | 533.9 | 25.23× faster |
| Arguments: var correction | 8 × 3, float64 | 10,018.8 | 396.4 | 25.27× faster |
| Arguments: unique options | 8 elements | 17,784.9 | 667.1 | 26.66× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,596.8 | 2,110.7 | 27.29× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,881.8 | 397.4 | 27.38× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,956.0 | 473.0 | 27.39× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,529.9 | 2,100.2 | 27.39× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,126.0 | 476.0 | 27.57× faster |
| isclose | 3 elements | 13,287.0 | 473.9 | 28.04× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,605.5 | 515.0 | 28.36× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,034.1 | 353.6 | 28.38× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,965.7 | 2,049.3 | 28.77× faster |
| Arguments: std correction | 8 × 3, float64 | 10,549.2 | 363.9 | 28.99× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,167.9 | 2,018.8 | 29.31× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,610.4 | 353.5 | 30.01× faster |
| unique: return counts | 512 elements | 12,272.2 | 400.7 | 30.63× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,870.5 | 474.0 | 31.37× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 15,393.6 | 487.4 | 31.58× faster |
| unique | 3 elements | 7,250.0 | 224.9 | 32.24× faster |
| Arguments: allclose atol | 8 × 3, float64 | 15,335.9 | 412.4 | 37.19× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 15,450.7 | 412.9 | 37.42× faster |
| allclose | 3 elements | 14,715.5 | 343.0 | 42.91× faster |
| std | 3 elements | 9,177.9 | 206.2 | 44.50× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 119,099.6 | 2,487.0 | 47.89× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 17,106.7 | 343.6 | 49.78× faster |
| unique: axis=0, return index | 8 × 2 | 32,326.8 | 625.4 | 51.69× faster |
| var | 3 elements | 8,635.7 | 159.3 | 54.22× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,768.7 | 754.0 | 55.39× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,210.6 | 866.2 | 59.12× faster |
| unique: axis=0, return counts | 8 × 2 | 38,956.6 | 644.6 | 60.44× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 31,890.6 | 261.0 | 122.20× faster |
| 3D vector cross product | pre-existing rows | 15,062.8 | 116.7 | 129.02× faster |
| cross | 3 elements | 15,240.2 | 116.2 | 131.18× faster |
| Array protocol: repr | 3 int64 elements | 19,334.6 | 102.4 | 188.76× faster |
| coplanar | 4 points | 20,310.8 | 68.8 | 295.05× faster |
| coplanar | 1,024 points | 1,157,838.6 | 2,326.5 | 497.68× faster |
| get vector math | Python setting | — | 57.0 | — |
| set vector math | Python setting | — | 55.6 | — |
| vector math | Python setting | — | 1,124.0 | — |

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

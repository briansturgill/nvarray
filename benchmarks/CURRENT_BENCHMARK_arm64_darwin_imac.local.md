# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-22 15:33 MST on **imac.local**

Transcendental math: **scalar default**

**9005 benchmark measurements** · **4501 NumPy comparisons**

nvarray faster than NumPy: **4456/4501**
Output reuse at or above 2.0× NumPy: **907/1118**
Median nvarray vs NumPy: **2.96× faster** · Average nvarray vs NumPy: **4.72× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,029.2 | 8,214.5 | 2.71× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 21,153.0 | 41,902.6 | 1.98× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 4,000.0 | 7,652.7 | 1.91× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 23,833.4 | 42,666.7 | 1.79× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 270.5 | 483.7 | 1.79× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 283.3 | 495.8 | 1.75× slower |
| arange: integer step **NumPy wins** | 10,000 elements | 1,749.8 | 2,959.9 | 1.69× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,430.7 | 29,347.3 | 1.68× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,430.7 | 29,291.7 | 1.68× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,500.0 | 29,305.3 | 1.67× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,597.3 | 29,305.3 | 1.67× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,361.0 | 28,777.7 | 1.66× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,472.3 | 28,750.0 | 1.65× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,527.6 | 28,694.4 | 1.64× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,638.7 | 28,694.4 | 1.63× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 44.2 | 59.6 | 1.35× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 44.2 | 59.2 | 1.34× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 38,758.3 | 51,758.4 | 1.34× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 3,969.6 | 4,723.5 | 1.19× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 3,988.6 | 4,723.5 | 1.18× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 459.5 | 516.0 | 1.12× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 477.1 | 525.0 | 1.10× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 10,003.8 | 10,886.4 | 1.09× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,133.5 | 9,896.0 | 1.08× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 10,011.4 | 10,840.9 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 686.5 | 737.5 | 1.07× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,973.5 | 10,541.7 | 1.06× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,962.2 | 10,439.4 | 1.05× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 41,166.7 | 42,777.7 | 1.04× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,996.3 | 10,306.8 | 1.03× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 698.7 | 720.1 | 1.03× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 10,011.4 | 10,299.3 | 1.03× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 47,958.3 | 49,125.0 | 1.02× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,402.8 | 18,784.7 | 1.02× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,402.7 | 18,757.0 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 7,672.1 | 7,784.2 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,672.4 | 7,784.6 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.6 | 60.3 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.7 | 60.3 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 59.6 | 60.2 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.7 | 60.0 | 1.01× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 46,833.3 | 47,014.0 | 1.00× slower |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 17,180.3 | 17,222.3 | 1.00× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 46,861.0 | 46,902.6 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 38.0 | 38.0 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | 1.00× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,981.1 | 9,973.5 | 1.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,229.5 | 13,209.1 | 1.00× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 46,986.0 | 46,861.3 | 1.00× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 15,437.4 | 15,391.8 | 1.00× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 47,111.3 | 46,944.7 | 1.00× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 48,305.3 | 48,000.0 | 1.01× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,961.4 | 9,885.2 | 1.01× faster |
| minimum | 512 × 1, float64 | 419.9 | 416.5 | 1.01× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 10,007.6 | 9,924.2 | 1.01× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 42,166.7 | 41,791.7 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,699.8 | 6,639.6 | 1.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,954.3 | 1,936.2 | 1.01× faster |
| arctan2 | 1,024 elements | 6,849.5 | 6,782.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.5 | 11,708.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,125.1 | 21,854.5 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 13,167.0 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,616.1 | 10,466.1 | 1.01× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 308,575.0 | 303,275.0 | 1.02× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,894.4 | 9,696.3 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,043.9 | 11,800.4 | 1.02× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 28,042.7 | 27,473.7 | 1.02× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 16,347.3 | 16,014.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.0 | 21,875.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,917.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,608.0 | 6,470.9 | 1.02× faster |
| arcsinh | 1,024 elements | 7,268.9 | 7,102.4 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,458.0 | 12,167.0 | 1.02× faster |
| arcsin | 1,024 elements | 4,512.4 | 4,405.4 | 1.02× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,430.5 | 17,937.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,169.6 | 6,000.0 | 1.03× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,407.5 | 5,258.3 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 13,208.0 | 1.03× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,387.5 | 5,237.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.5 | 13,083.0 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,686.9 | 9,415.0 | 1.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,974.6 | 1,918.5 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,104.5 | 11,750.0 | 1.03× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,437.5 | 17,888.8 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 12,292.0 | 1.03× faster |
| log1p | 1,024 elements | 4,588.9 | 4,428.5 | 1.04× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,897.1 | 7,620.0 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,423.5 | 5,231.9 | 1.04× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 4,963.6 | 4,786.5 | 1.04× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 313,666.6 | 302,341.6 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,333.0 | 9,957.9 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 216.7 | 208.8 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,374.9 | 9,979.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 9,208.0 | 1.04× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,380.3 | 8,973.9 | 1.05× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,680.2 | 9,260.0 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,374.9 | 8,958.0 | 1.05× faster |
| Arguments: sort axis | 512 × 3, float64 | 54,185.4 | 51,700.0 | 1.05× faster |
| arccos | 1,024 elements | 4,172.9 | 3,975.9 | 1.05× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 5,026.0 | 4,786.4 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,778.9 | 5,498.3 | 1.05× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,608.3 | 6,268.1 | 1.05× faster |
| tan | 1,024 elements | 3,559.1 | 3,374.4 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 8,044.8 | 7,626.7 | 1.05× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,364.6 | 8,869.7 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,208.0 | 1.06× faster |
| Array method: reshape | 1,024 elements | 144.1 | 136.2 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,583.0 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 8,833.0 | 1.07× faster |
| sinh | 1,024 elements | 3,503.3 | 3,285.9 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 203.4 | 190.1 | 1.07× faster |
| arctan | 1,024 elements | 3,990.8 | 3,725.1 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,916.8 | 3,653.3 | 1.07× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 18,930.6 | 17,638.7 | 1.07× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,776.9 | 6,302.3 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,146.5 | 4,781.7 | 1.08× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 317,225.0 | 293,400.0 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,701.8 | 4,334.6 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,656.6 | 4,291.4 | 1.09× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,088.5 | 999.9 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,395.5 | 6,792.0 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,652.1 | 4,270.3 | 1.09× faster |
| log10 | 1,024 elements | 3,579.9 | 3,278.5 | 1.09× faster |
| exp | 1,024 elements | 2,757.8 | 2,523.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.3 | 1.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,687.5 | 8,833.0 | 1.10× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 928.0 | 845.6 | 1.10× faster |
| log2 | 1,024 elements | 3,308.3 | 3,009.1 | 1.10× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 666,975.0 | 606,183.2 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.1 | 1.10× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,085.9 | 986.2 | 1.10× faster |
| log | 1,024 elements | 3,253.9 | 2,953.5 | 1.10× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 650,375.0 | 589,341.6 | 1.10× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,093.1 | 990.2 | 1.10× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,709.0 | 5,166.0 | 1.11× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 666,483.2 | 602,933.2 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,479.5 | 1.11× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,476.1 | 4,048.1 | 1.11× faster |
| Array method: tolist | 3 elements | 110.6 | 99.9 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,125.8 | 10,947.5 | 1.11× faster |
| expm1 | 1,024 elements | 3,239.2 | 2,921.5 | 1.11× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,674.0 | 2,409.2 | 1.11× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,111.0 | 36,944.6 | 1.11× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,079.8 | 970.2 | 1.11× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,394.0 | 1,252.1 | 1.11× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 670,725.0 | 602,333.4 | 1.11× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,091.8 | 980.0 | 1.11× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,078.5 | 967.3 | 1.12× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,548.4 | 3,180.2 | 1.12× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,173.7 | 16,284.8 | 1.12× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,049.3 | 6,306.8 | 1.12× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,102.3 | 6,344.7 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,278.7 | 9,182.1 | 1.12× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 674,016.8 | 600,858.2 | 1.12× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,347.2 | 16,326.3 | 1.12× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 41,222.0 | 36,680.3 | 1.12× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,718.1 | 3,307.3 | 1.12× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 18,333.3 | 16,305.7 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,646.7 | 59,272.8 | 1.12× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 18,333.3 | 16,291.7 | 1.13× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 18,291.7 | 16,250.0 | 1.13× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 18,319.5 | 16,263.8 | 1.13× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,281.7 | 9,123.7 | 1.13× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 18,312.5 | 16,250.0 | 1.13× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,869.8 | 12,291.6 | 1.13× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,458.3 | 8,382.0 | 1.13× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,875.0 | 12,291.8 | 1.13× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,479.2 | 8,392.4 | 1.13× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 18,361.0 | 16,250.0 | 1.13× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,895.8 | 12,286.4 | 1.13× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,875.0 | 12,265.6 | 1.13× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,479.2 | 8,378.5 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,483.3 | 46,383.5 | 1.13× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,911.5 | 12,286.5 | 1.13× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,489.6 | 8,375.0 | 1.13× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,510.4 | 8,392.3 | 1.13× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,937.5 | 12,296.9 | 1.13× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,375.0 | 36,500.0 | 1.13× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,500.0 | 8,378.5 | 1.13× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,916.6 | 12,270.9 | 1.13× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,937.5 | 12,286.4 | 1.13× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,520.8 | 8,388.9 | 1.13× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,923.6 | 8,743.1 | 1.14× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,506.9 | 8,371.5 | 1.14× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,251.0 | 5,492.9 | 1.14× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,951.3 | 8,704.8 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 57,838.5 | 50,549.4 | 1.14× faster |
| sin | 1,024 elements | 2,771.0 | 2,417.4 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,500.1 | 6,542.0 | 1.15× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 42,111.0 | 36,597.3 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 80,972.3 | 70,125.0 | 1.15× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,841.5 | 2,454.0 | 1.16× faster |
| cos | 1,024 elements | 2,848.6 | 2,459.1 | 1.16× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 81,027.7 | 69,833.3 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 1,770.9 | 1,525.0 | 1.16× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 80,791.7 | 69,569.7 | 1.16× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 1,792.0 | 1.16× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 1,791.0 | 1.16× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,937.5 | 8,538.2 | 1.16× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 80,958.3 | 69,541.7 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,690.3 | 38,381.4 | 1.16× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 80,972.0 | 69,486.0 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 81,111.3 | 69,555.3 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 27,583.3 | 23,653.0 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 80,944.3 | 69,389.0 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 27,625.0 | 23,680.7 | 1.17× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,930.6 | 8,510.4 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.5 | 500.0 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 27,541.7 | 23,597.3 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,319.7 | 69,625.0 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 27,611.0 | 23,639.0 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,389.0 | 69,666.7 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 81,125.0 | 69,430.7 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 27,514.0 | 23,541.7 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 81,319.3 | 69,569.3 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,250.0 | 69,486.3 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 81,305.7 | 69,527.7 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 27,708.3 | 23,694.4 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 81,291.7 | 69,513.7 | 1.17× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 81,458.4 | 69,652.7 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,111.0 | 69,319.3 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 81,166.7 | 69,361.3 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 81,291.7 | 69,458.3 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 81,250.0 | 69,416.7 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 81,319.6 | 69,472.3 | 1.17× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,347.3 | 50,694.3 | 1.17× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,718.7 | 5,737.9 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 81,403.0 | 69,389.0 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 27,750.0 | 23,653.0 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 81,444.3 | 69,416.7 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 81,264.0 | 69,236.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 159.6 | 135.9 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 81,236.3 | 69,125.0 | 1.18× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 59,403.0 | 50,541.7 | 1.18× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,305.7 | 50,458.3 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 27,819.7 | 23,666.7 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 27,750.0 | 23,597.3 | 1.18× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 59,416.7 | 50,514.0 | 1.18× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 81,472.3 | 69,250.0 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 27,819.3 | 23,639.0 | 1.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 81,528.0 | 69,222.3 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 27,764.0 | 23,569.6 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 27,666.7 | 23,486.0 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 27,666.6 | 23,486.0 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 27,736.3 | 23,541.7 | 1.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 81,500.0 | 69,041.7 | 1.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 81,486.3 | 69,027.7 | 1.18× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 18,972.4 | 16,069.3 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 27,791.7 | 23,527.7 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 27,750.0 | 23,486.0 | 1.18× faster |
| Array method: transpose | 3 elements | 160.4 | 135.7 | 1.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 81,416.6 | 68,847.4 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 27,875.0 | 23,569.7 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 27,764.0 | 23,472.0 | 1.18× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 190.8 | 161.2 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 27,916.7 | 23,583.3 | 1.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,472.3 | 68,819.7 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 27,666.7 | 23,361.0 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 27,889.0 | 23,541.7 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 27,722.3 | 23,389.0 | 1.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 27,889.0 | 23,500.0 | 1.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 27,875.0 | 23,444.6 | 1.19× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 27,694.7 | 23,264.0 | 1.19× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 27,666.7 | 23,208.3 | 1.19× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 10,928.6 | 9,130.9 | 1.20× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 11,059.4 | 9,238.2 | 1.20× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 10,934.4 | 9,131.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 27,694.7 | 23,097.0 | 1.20× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 27,750.0 | 23,097.0 | 1.20× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,371.5 | 10,283.8 | 1.20× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 11,035.7 | 9,166.7 | 1.20× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,012.5 | 12,466.1 | 1.20× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 11,000.0 | 9,131.0 | 1.20× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 27,861.3 | 23,125.0 | 1.20× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 10,839.3 | 8,994.1 | 1.21× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 27,778.0 | 23,041.7 | 1.21× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.4 | 6,458.0 | 1.21× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,980.9 | 4,128.5 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,249.2 | 1,035.2 | 1.21× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 11,047.7 | 9,148.9 | 1.21× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,989.6 | 4,123.3 | 1.21× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 10,982.2 | 9,071.4 | 1.21× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,719.9 | 3,072.2 | 1.21× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,000.0 | 4,128.5 | 1.21× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,998.3 | 4,126.8 | 1.21× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,998.3 | 4,126.7 | 1.21× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 10,916.7 | 9,006.0 | 1.21× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,458.0 | 4,499.9 | 1.21× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,102.7 | 89,114.1 | 1.21× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 10,934.6 | 9,011.9 | 1.21× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 10,976.2 | 9,041.6 | 1.21× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 10,928.6 | 9,000.0 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.3 | 82.6 | 1.21× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,825.0 | 2,325.0 | 1.22× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,012.2 | 4,125.0 | 1.22× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,001.8 | 4,116.3 | 1.22× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,005.2 | 4,118.1 | 1.22× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,573.4 | 4,583.3 | 1.22× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 10,916.6 | 8,976.3 | 1.22× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 10,886.8 | 8,946.4 | 1.22× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 11,000.0 | 9,035.7 | 1.22× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,585.3 | 4,587.3 | 1.22× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 11,023.9 | 9,047.7 | 1.22× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 10,988.1 | 9,017.8 | 1.22× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,463.5 | 7,765.6 | 1.22× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,589.3 | 4,585.3 | 1.22× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,589.3 | 4,585.3 | 1.22× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 10,958.3 | 8,988.1 | 1.22× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 11,315.4 | 9,279.7 | 1.22× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 11,142.9 | 9,136.9 | 1.22× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,591.3 | 4,583.3 | 1.22× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,350.0 | 4,385.2 | 1.22× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,253.6 | 88,710.0 | 1.22× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 11,053.6 | 9,047.7 | 1.22× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,597.2 | 4,579.3 | 1.22× faster |
| Arguments: array copy | 8 × 3, float64 | 101.9 | 83.3 | 1.22× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,601.2 | 4,581.4 | 1.22× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,605.1 | 4,581.3 | 1.22× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,082.1 | 15,590.5 | 1.22× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,473.9 | 7,734.4 | 1.22× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 10,833.3 | 8,827.4 | 1.23× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 358.4 | 291.7 | 1.23× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,064.3 | 4,121.5 | 1.23× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,468.7 | 7,703.1 | 1.23× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,064.2 | 4,119.8 | 1.23× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 10,857.1 | 8,827.3 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.9 | 542.0 | 1.23× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,427.1 | 7,661.4 | 1.23× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,074.7 | 4,123.2 | 1.23× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 733,683.4 | 596,041.8 | 1.23× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,069.5 | 4,118.0 | 1.23× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 11,053.6 | 8,976.1 | 1.23× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 11,113.1 | 9,023.7 | 1.23× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 11,029.7 | 8,934.6 | 1.23× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 10,863.1 | 8,797.6 | 1.23× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,427.1 | 7,630.3 | 1.24× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 3,986.0 | 3,222.3 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 10,964.3 | 8,851.3 | 1.24× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 11,113.1 | 8,970.3 | 1.24× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,437.5 | 7,609.4 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,856.7 | 11,149.3 | 1.24× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 11,089.3 | 8,916.7 | 1.24× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,706.3 | 4,585.3 | 1.24× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,720.2 | 4,583.3 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 520.5 | 417.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 520.5 | 417.0 | 1.25× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,730.1 | 4,587.3 | 1.25× faster |
| Array method: reshape | 3 elements | 144.0 | 115.2 | 1.25× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,726.2 | 4,579.4 | 1.25× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 9,647.7 | 7,700.7 | 1.25× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,547.8 | 2,825.9 | 1.26× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 9,666.6 | 7,693.2 | 1.26× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,613.6 | 7,647.7 | 1.26× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,617.4 | 7,632.5 | 1.26× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,797.6 | 2,220.2 | 1.26× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,791.7 | 2,214.3 | 1.26× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,142.1 | 5,663.3 | 1.26× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 4,027.8 | 3,192.4 | 1.26× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 4,021.8 | 3,186.5 | 1.26× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,223.5 | 5,720.8 | 1.26× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,010.1 | 11,087.2 | 1.26× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,553.5 | 2,811.3 | 1.26× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,240.4 | 5,727.9 | 1.26× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,142.9 | 3,275.8 | 1.26× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 385.0 | 304.4 | 1.26× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 4,025.8 | 3,182.6 | 1.26× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 4,043.6 | 3,188.5 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,134.9 | 3,259.9 | 1.27× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,181.7 | 5,661.2 | 1.27× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 4,039.7 | 3,174.6 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,125.0 | 3,236.1 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.9 | 458.0 | 1.27× faster |
| Array method: tolist.rows | 3 × 3 float64 | 173.5 | 136.0 | 1.28× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 47,097.3 | 36,902.6 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,117.1 | 3,222.2 | 1.28× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 94,014.0 | 73,486.4 | 1.28× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,180.7 | 3,263.7 | 1.28× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,102.3 | 5,541.6 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,135.0 | 3,224.2 | 1.28× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 94,500.0 | 73,666.7 | 1.28× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,349.6 | 9,617.3 | 1.28× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 47,152.7 | 36,708.4 | 1.28× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,210.3 | 3,273.8 | 1.29× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,917.5 | 8,488.3 | 1.29× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 4,152.8 | 3,226.2 | 1.29× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 94,528.0 | 73,430.7 | 1.29× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 47,458.3 | 36,861.4 | 1.29× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 384.3 | 298.2 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,148.8 | 3,218.3 | 1.29× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 94,055.7 | 72,958.3 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,200.4 | 3,258.0 | 1.29× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,140.2 | 5,537.9 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,287.7 | 3,319.5 | 1.29× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 47,528.0 | 36,791.7 | 1.29× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 712.4 | 550.9 | 1.29× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,936.5 | 8,444.8 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,184.5 | 3,228.2 | 1.30× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 298,466.6 | 229,833.4 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,230.1 | 3,256.0 | 1.30× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,121.3 | 5,481.1 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.9 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.5 | 101.0 | 1.30× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 403,516.8 | 309,916.6 | 1.30× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,909.7 | 18,361.0 | 1.30× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 403,550.0 | 309,841.8 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,192.4 | 3,218.3 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,220.2 | 3,238.1 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,206.4 | 3,226.2 | 1.30× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,916.7 | 18,333.3 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,261.9 | 3,263.9 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,222.2 | 3,232.1 | 1.31× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,990.6 | 115,741.8 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,238.1 | 3,224.2 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,234.1 | 3,220.2 | 1.31× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,140.1 | 5,424.3 | 1.32× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,685.5 | 115,181.8 | 1.32× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 152,571.7 | 115,758.4 | 1.32× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 152,213.6 | 115,105.3 | 1.32× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,335.3 | 3,275.8 | 1.32× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,327.4 | 3,250.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.1 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 97,430.3 | 73,041.7 | 1.33× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,592.0 | 1,192.1 | 1.34× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,317.6 | 4,729.1 | 1.34× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 371.4 | 277.9 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 108.7 | 81.3 | 1.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 6,338.5 | 4,729.1 | 1.34× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,281.8 | 3,192.5 | 1.34× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,327.4 | 3,222.2 | 1.34× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,285.7 | 3,190.5 | 1.34× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 96,152.7 | 71,527.7 | 1.34× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 385.3 | 286.5 | 1.35× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 96,014.0 | 71,347.0 | 1.35× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 96,055.6 | 71,375.0 | 1.35× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,575.2 | 4,142.6 | 1.35× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 94,444.3 | 70,152.7 | 1.35× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 94,055.7 | 69,722.3 | 1.35× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 94,472.4 | 70,013.7 | 1.35× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 94,055.4 | 69,666.7 | 1.35× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,055.5 | 3,003.5 | 1.35× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,055.6 | 3,000.0 | 1.35× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,604.1 | 12,270.7 | 1.35× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,430.5 | 3,273.8 | 1.35× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 778,305.3 | 574,903.0 | 1.35× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,614.6 | 12,270.8 | 1.35× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,938.4 | 2,170.1 | 1.35× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,263.7 | 34,903.0 | 1.35× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,635.5 | 12,281.2 | 1.35× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,895.8 | 17,639.0 | 1.35× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 47,472.3 | 35,041.7 | 1.35× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,619.8 | 12,265.6 | 1.35× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,941.8 | 2,171.0 | 1.36× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,940.1 | 2,169.3 | 1.36× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 47,541.7 | 35,069.3 | 1.36× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,222.0 | 34,833.3 | 1.36× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,937.5 | 17,638.8 | 1.36× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,941.8 | 2,167.5 | 1.36× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,941.8 | 2,166.7 | 1.36× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 380,555.7 | 280,125.0 | 1.36× faster |
| arange: integer step | 576 elements | 409.5 | 301.4 | 1.36× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,946.2 | 2,167.5 | 1.36× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,947.9 | 2,168.4 | 1.36× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,947.9 | 2,168.4 | 1.36× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 6,380.2 | 4,692.7 | 1.36× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,949.6 | 2,168.4 | 1.36× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,953.1 | 2,170.1 | 1.36× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,952.2 | 2,169.3 | 1.36× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,922.5 | 5,820.2 | 1.36× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 775,027.7 | 568,889.0 | 1.36× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,057.3 | 2,975.7 | 1.36× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,960.9 | 2,169.3 | 1.36× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 358.4 | 262.5 | 1.37× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,316.7 | 14,862.5 | 1.37× faster |
| Array method: ravel | 1,024 elements | 97.8 | 71.5 | 1.37× faster |
| Array method: ravel | 3 elements | 97.8 | 71.5 | 1.37× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,066.0 | 2,972.3 | 1.37× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 190,875.0 | 139,319.3 | 1.37× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 190,902.7 | 139,180.6 | 1.37× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,539.2 | 2,579.0 | 1.37× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 775,111.0 | 564,625.0 | 1.37× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 380,486.0 | 277,041.7 | 1.37× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,364.7 | 993.6 | 1.37× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 6,145.7 | 4,468.7 | 1.38× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 190,986.3 | 138,847.3 | 1.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 6,291.6 | 4,572.9 | 1.38× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 17,278.0 | 12,555.7 | 1.38× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 191,000.0 | 138,764.0 | 1.38× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 380,875.0 | 276,680.3 | 1.38× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 777,916.7 | 564,819.3 | 1.38× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 17,278.0 | 12,541.7 | 1.38× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 6,151.0 | 4,463.5 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 332.9 | 1.38× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 190,875.0 | 138,444.7 | 1.38× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 385,375.0 | 279,291.7 | 1.38× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 6,479.3 | 4,682.3 | 1.38× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 191,041.7 | 137,930.3 | 1.39× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,362.2 | 982.7 | 1.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,349.0 | 4,578.1 | 1.39× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 110,402.7 | 79,597.3 | 1.39× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 387,222.0 | 279,000.0 | 1.39× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 110,472.0 | 79,583.3 | 1.39× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 191,111.0 | 137,652.7 | 1.39× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 110,430.7 | 79,347.3 | 1.39× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,245.6 | 5,921.6 | 1.39× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,261.1 | 5,931.8 | 1.39× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,821.9 | 10,640.1 | 1.39× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 14,833.4 | 10,647.7 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,479.2 | 1,061.0 | 1.39× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 110,375.0 | 79,069.7 | 1.40× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,780.3 | 10,579.5 | 1.40× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,805.2 | 7,733.4 | 1.40× faster |
| float64 | scalar 3 | 86.8 | 62.1 | 1.40× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,923.1 | 4,236.8 | 1.40× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 391,180.3 | 279,625.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.5 | 833.5 | 1.40× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 387,888.7 | 277,055.7 | 1.40× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,803.0 | 10,571.9 | 1.40× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,249.1 | 5,884.6 | 1.40× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,235.4 | 881.2 | 1.40× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,277.5 | 5,903.1 | 1.40× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,259.4 | 5,889.0 | 1.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,378.2 | 982.0 | 1.40× faster |
| float64 | scalar 1,024 | 86.9 | 61.9 | 1.40× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,653.5 | 16,122.7 | 1.41× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,914.9 | 4,206.5 | 1.41× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,520.5 | 1,792.0 | 1.41× faster |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,922.5 | 4,210.2 | 1.41× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,390.6 | 4,541.8 | 1.41× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 111,861.0 | 79,472.0 | 1.41× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 299.0 | 212.4 | 1.41× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 308,383.2 | 218,975.0 | 1.41× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 439,791.8 | 312,133.4 | 1.41× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,798.2 | 4,114.1 | 1.41× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 111,930.7 | 79,389.0 | 1.41× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 6,925.2 | 4,903.5 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,906.8 | 2,057.5 | 1.41× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 441,058.4 | 312,183.2 | 1.41× faster |
| Arguments: ravel multi index modes | 512 elements | 2,150.0 | 1,520.8 | 1.41× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 111,944.3 | 79,097.3 | 1.42× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 196,097.3 | 138,528.0 | 1.42× faster |
| zeros | 1,024 elements | 245.1 | 173.1 | 1.42× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,925.7 | 4,183.4 | 1.42× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 391,583.3 | 276,333.3 | 1.42× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 111,972.3 | 79,000.0 | 1.42× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 442,950.0 | 312,433.4 | 1.42× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,816.8 | 7,626.3 | 1.42× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 10,979.2 | 7,738.6 | 1.42× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,513.6 | 4,590.9 | 1.42× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 443,850.0 | 312,341.8 | 1.42× faster |
| Arguments: ravel multi index modes | 8 elements | 625.5 | 438.9 | 1.43× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 152,324.7 | 106,863.9 | 1.43× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 764,391.6 | 535,716.6 | 1.43× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,988.6 | 7,000.0 | 1.43× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 458,691.8 | 321,300.0 | 1.43× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,913.0 | 4,139.5 | 1.43× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,374,725.0 | 962,158.4 | 1.43× faster |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,936.4 | 4,151.5 | 1.43× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,929.3 | 4,145.7 | 1.43× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,162.5 | 3,608.4 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,978.2 | 2,081.4 | 1.43× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,380.8 | 963.5 | 1.43× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,974.8 | 7,657.0 | 1.43× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 6,474.0 | 4,515.6 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,926.6 | 2,039.7 | 1.43× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 20,768.9 | 14,465.9 | 1.44× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,482.2 | 5,900.6 | 1.44× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,516.6 | 4,530.7 | 1.44× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 315,016.8 | 218,950.0 | 1.44× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,447.2 | 4,470.8 | 1.44× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,954.5 | 14,530.4 | 1.44× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,264.0 | 32,763.7 | 1.44× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 47,666.7 | 33,013.6 | 1.44× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 298.1 | 206.5 | 1.44× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,942.4 | 4,114.5 | 1.44× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 20,890.1 | 14,462.1 | 1.44× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,969.6 | 6,901.5 | 1.44× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 48,097.3 | 33,291.7 | 1.44× faster |
| nvarray | 1,024 elements | 237.3 | 164.1 | 1.45× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,936.0 | 4,099.2 | 1.45× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 772,783.2 | 533,600.0 | 1.45× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 21,026.5 | 14,511.4 | 1.45× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,420.4 | 5,119.4 | 1.45× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,416.7 | 32,694.4 | 1.45× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,713.5 | 3,250.0 | 1.45× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,430.8 | 5,119.0 | 1.45× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,093.2 | 4,195.4 | 1.45× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,535.3 | 5,875.2 | 1.45× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,424.4 | 1,666.0 | 1.46× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 452,300.0 | 310,766.6 | 1.46× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,423.1 | 1,664.8 | 1.46× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,423.7 | 1,664.7 | 1.46× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,425.6 | 1,664.7 | 1.46× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,426.3 | 1,664.1 | 1.46× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,427.6 | 1,664.7 | 1.46× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,427.6 | 1,664.7 | 1.46× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 6,087.5 | 4,174.5 | 1.46× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 144,250.0 | 98,916.7 | 1.46× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,682.4 | 18,979.1 | 1.46× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,430.1 | 1,665.4 | 1.46× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,697.9 | 3,218.8 | 1.46× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,428.8 | 1,664.1 | 1.46× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 454,791.8 | 311,550.0 | 1.46× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,692.7 | 18,968.8 | 1.46× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,430.8 | 1,664.7 | 1.46× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,433.3 | 1,666.0 | 1.46× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,453.3 | 4,415.3 | 1.46× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,691.8 | 5,944.4 | 1.46× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 27,661.5 | 18,916.6 | 1.46× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,434.6 | 1,664.7 | 1.46× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 27,666.6 | 18,916.6 | 1.46× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 454,808.4 | 310,741.6 | 1.46× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 152,082.2 | 103,874.4 | 1.46× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 6,089.1 | 4,158.2 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,974.2 | 2,029.8 | 1.47× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 1,734.9 | 1,181.8 | 1.47× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 457,575.0 | 311,483.4 | 1.47× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,681.9 | 5,909.4 | 1.47× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 277.2 | 188.6 | 1.47× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,667.2 | 5,891.8 | 1.47× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 782,491.8 | 531,625.0 | 1.47× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 6,092.0 | 4,137.8 | 1.47× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,497.7 | 1,695.5 | 1.47× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 328.0 | 222.6 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,000.0 | 2,035.7 | 1.47× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 145,680.7 | 98,847.3 | 1.47× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,704.2 | 5,905.7 | 1.47× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,682.0 | 5,888.0 | 1.47× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,693.4 | 5,893.8 | 1.48× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,690.1 | 5,891.5 | 1.48× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,093.0 | 4,130.5 | 1.48× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,686.5 | 5,886.1 | 1.48× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 146,041.7 | 98,916.7 | 1.48× faster |
| Column-major output: square | 99 × 331, float64, transposed | 6,102.0 | 4,131.0 | 1.48× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 146,277.6 | 98,958.3 | 1.48× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 4,869.8 | 3,291.6 | 1.48× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 4,828.1 | 3,255.1 | 1.48× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,669.7 | 5,841.5 | 1.48× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,451.9 | 978.2 | 1.48× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,792.5 | 5,913.0 | 1.49× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,063.4 | 4,076.9 | 1.49× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,806.4 | 5,919.9 | 1.49× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,679.3 | 5,834.3 | 1.49× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,006.0 | 2,019.9 | 1.49× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,849.3 | 5,943.6 | 1.49× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,816.5 | 5,918.7 | 1.49× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,546.1 | 1,705.4 | 1.49× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 47,389.0 | 31,722.0 | 1.49× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 8,807.1 | 5,892.3 | 1.49× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,673.1 | 5,128.5 | 1.50× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,807.2 | 5,885.3 | 1.50× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,139.0 | 4,094.3 | 1.50× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,693.3 | 5,129.6 | 1.50× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 785,658.4 | 523,833.4 | 1.50× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 6,143.8 | 4,094.4 | 1.50× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,853.9 | 5,900.2 | 1.50× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,855.1 | 5,897.4 | 1.50× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 285.5 | 190.1 | 1.50× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 862,236.0 | 573,583.3 | 1.50× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,825.2 | 5,866.8 | 1.50× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 876,569.3 | 582,083.3 | 1.51× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,827.4 | 5,858.4 | 1.51× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,852.9 | 5,867.2 | 1.51× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,946.9 | 6,587.2 | 1.51× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,854.2 | 5,862.4 | 1.51× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 8,862.6 | 5,865.9 | 1.51× faster |
| sqrt | 1,024 elements | 594.4 | 393.3 | 1.51× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,113.6 | 736.4 | 1.51× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,977.3 | 6,594.6 | 1.51× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,854.2 | 5,846.0 | 1.51× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,890.0 | 5,859.9 | 1.52× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,846.6 | 5,827.7 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,089.3 | 2,033.8 | 1.52× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 889,208.4 | 584,138.7 | 1.52× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 48,319.7 | 31,722.4 | 1.52× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 48,361.3 | 31,736.3 | 1.52× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 48,389.0 | 31,750.0 | 1.52× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 439,758.2 | 288,300.0 | 1.53× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 48,402.7 | 31,722.3 | 1.53× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,857.5 | 5,149.6 | 1.53× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,848.9 | 7,109.4 | 1.53× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 48,389.0 | 31,694.7 | 1.53× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 332.4 | 217.6 | 1.53× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,822.9 | 7,078.1 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,073.4 | 2,009.9 | 1.53× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 48,444.3 | 31,680.3 | 1.53× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 330.1 | 215.8 | 1.53× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 10,890.6 | 7,119.9 | 1.53× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 48,375.0 | 31,625.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,646.2 | 1,075.7 | 1.53× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 883,625.0 | 577,180.3 | 1.53× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,540.9 | 1,658.6 | 1.53× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 48,694.3 | 31,777.7 | 1.53× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,819.5 | 16,194.3 | 1.53× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 782,916.6 | 510,450.0 | 1.53× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,901.2 | 5,150.8 | 1.53× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,819.3 | 16,173.7 | 1.53× faster |
| Arguments: empty dtype | 8 × 3, int64 | 188.3 | 122.7 | 1.53× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,819.5 | 16,166.7 | 1.54× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 48,750.0 | 31,736.0 | 1.54× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,826.3 | 16,159.8 | 1.54× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 10,932.2 | 7,114.5 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,451.3 | 944.2 | 1.54× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 48,791.6 | 31,736.0 | 1.54× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 48,791.7 | 31,722.3 | 1.54× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,502.7 | 6,173.8 | 1.54× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 66,402.7 | 43,139.0 | 1.54× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 55,111.0 | 35,791.7 | 1.54× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 64,875.0 | 42,083.4 | 1.54× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 55,208.3 | 35,764.0 | 1.54× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 194.0 | 125.6 | 1.54× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 55,180.4 | 35,736.0 | 1.54× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,612.8 | 1,692.0 | 1.54× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 55,236.0 | 35,763.7 | 1.54× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 64,889.0 | 42,000.0 | 1.54× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 55,278.0 | 35,777.6 | 1.55× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 55,264.0 | 35,764.0 | 1.55× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 55,222.3 | 35,736.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 17,277.7 | 11,180.6 | 1.55× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 783,266.6 | 506,500.0 | 1.55× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 55,319.3 | 35,764.0 | 1.55× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,193.7 | 2,710.5 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,639.2 | 1,058.3 | 1.55× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 53,986.0 | 34,777.7 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 17,388.6 | 11,194.3 | 1.55× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 280.6 | 180.4 | 1.56× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 54,166.7 | 34,819.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 17,333.3 | 11,139.0 | 1.56× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 268.3 | 172.3 | 1.56× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 575,925.0 | 369,700.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,476.9 | 946.8 | 1.56× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,521.7 | 975.4 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,516.0 | 970.5 | 1.56× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 54,050.0 | 34,591.6 | 1.56× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 54,108.4 | 34,566.8 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 50,055.7 | 31,930.3 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 50,153.0 | 31,986.0 | 1.57× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 65,347.3 | 41,666.7 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 17,472.0 | 11,139.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 275.7 | 175.6 | 1.57× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 329.2 | 209.6 | 1.57× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 256.7 | 163.2 | 1.57× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 7,916.6 | 5,030.4 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 50,111.0 | 31,694.7 | 1.58× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 285.7 | 180.4 | 1.58× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 50,361.3 | 31,777.7 | 1.58× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,122.8 | 3,232.5 | 1.58× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 318.4 | 200.6 | 1.59× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,131.6 | 3,228.1 | 1.59× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,106.0 | 5,098.5 | 1.59× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,090.9 | 5,087.2 | 1.59× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,834.4 | 3,664.2 | 1.59× faster |
| iterable | 3 elements | 92.9 | 58.3 | 1.59× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,837.5 | 3,664.6 | 1.59× faster |
| sqrt out **Below 2.0×** | 512 elements | 425.0 | 266.7 | 1.59× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 8,007.5 | 5,022.7 | 1.59× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 7,962.1 | 4,992.5 | 1.59× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 220.7 | 138.3 | 1.60× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,062.5 | 1,292.0 | 1.60× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 53,416.7 | 33,458.3 | 1.60× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 7,958.4 | 4,984.8 | 1.60× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,003.5 | 4,385.2 | 1.60× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 53,389.0 | 33,416.6 | 1.60× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 53,291.6 | 33,333.3 | 1.60× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 8,166.6 | 5,106.0 | 1.60× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 315.4 | 197.2 | 1.60× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,016.5 | 4,385.4 | 1.60× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 8,208.4 | 5,128.8 | 1.60× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 269.2 | 168.1 | 1.60× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 53,527.7 | 33,389.0 | 1.60× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,458.3 | 6,522.7 | 1.60× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 7,977.3 | 4,973.5 | 1.60× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,641.7 | 7,878.2 | 1.60× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 268.5 | 167.2 | 1.61× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,787.9 | 5,469.7 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 50,208.3 | 31,222.3 | 1.61× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,484.8 | 6,515.2 | 1.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 17,222.4 | 10,694.3 | 1.61× faster |
| iterable | 1,024 elements | 93.6 | 58.1 | 1.61× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 8,011.4 | 4,969.6 | 1.61× faster |
| maximum | 1,024 elements | 493.7 | 306.0 | 1.61× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 | 5,130.8 | 3,179.8 | 1.61× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,606.0 | 6,571.9 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 50,264.0 | 31,138.7 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 | 5,131.6 | 3,178.4 | 1.61× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,903.8 | 1,178.7 | 1.62× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,403.8 | 5,817.5 | 1.62× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,772.7 | 5,424.2 | 1.62× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,908.5 | 1,179.6 | 1.62× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,908.5 | 1,179.5 | 1.62× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,907.2 | 1,178.7 | 1.62× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 50,375.0 | 31,125.0 | 1.62× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,908.5 | 1,179.1 | 1.62× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,909.4 | 1,179.6 | 1.62× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 50,375.0 | 31,111.0 | 1.62× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 18,933.4 | 11,683.4 | 1.62× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,910.2 | 1,177.8 | 1.62× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,909.8 | 1,177.4 | 1.62× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,908.5 | 1,176.1 | 1.62× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,647.7 | 6,560.6 | 1.62× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,911.5 | 1,177.4 | 1.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 17,347.3 | 10,680.3 | 1.62× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,913.2 | 1,177.4 | 1.62× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 18,958.2 | 11,666.6 | 1.62× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,915.4 | 1,178.3 | 1.63× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,552.1 | 6,484.4 | 1.63× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,572.9 | 6,489.6 | 1.63× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 447,183.4 | 274,466.8 | 1.63× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,476.0 | 5,814.4 | 1.63× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 299,125.0 | 183,366.6 | 1.63× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 17,416.7 | 10,666.6 | 1.63× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 749.9 | 458.0 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.1 | 458.0 | 1.64× faster |
| empty | 1,024 elements | 141.7 | 86.5 | 1.64× faster |
| minimum | 1,024 elements | 494.4 | 301.5 | 1.64× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 17,444.6 | 10,625.0 | 1.64× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,041.0 | 1.64× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 3,875.0 | 2,356.0 | 1.64× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,619.8 | 6,453.1 | 1.65× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 208,133.4 | 126,350.0 | 1.65× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 533,083.4 | 323,425.0 | 1.65× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,437.5 | 11,180.7 | 1.65× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 208,525.0 | 126,408.4 | 1.65× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,556.4 | 942.9 | 1.65× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,625.0 | 6,432.4 | 1.65× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,768.9 | 2,280.4 | 1.65× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,500.0 | 11,173.7 | 1.66× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 1,796.9 | 1,083.4 | 1.66× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 539,850.0 | 325,466.6 | 1.66× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,725.0 | 1,039.6 | 1.66× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,859.4 | 1,119.7 | 1.66× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,378.6 | 829.6 | 1.66× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,859.8 | 2,322.0 | 1.66× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,291.4 | 1,977.3 | 1.66× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 630,934.0 | 378,547.9 | 1.67× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,229.9 | 6,735.4 | 1.67× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 534,983.4 | 320,150.0 | 1.67× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 243.8 | 145.9 | 1.67× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 631,651.9 | 377,730.9 | 1.67× faster |
| Arguments: repeat counts | 8 × 3, float64 | 559.9 | 334.8 | 1.67× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 535,041.8 | 319,891.6 | 1.67× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,291.1 | 1,962.1 | 1.68× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,810.5 | 2,268.9 | 1.68× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 272,358.4 | 161,775.0 | 1.68× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,111.3 | 37,486.3 | 1.68× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,553.8 | 922.4 | 1.68× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 631,524.3 | 374,882.5 | 1.68× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 272,566.6 | 161,766.6 | 1.68× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 272,600.0 | 161,775.0 | 1.69× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 272,616.6 | 161,783.2 | 1.69× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 730,391.6 | 433,266.6 | 1.69× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 731,383.4 | 433,625.0 | 1.69× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,139.0 | 37,361.3 | 1.69× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 63,208.3 | 37,375.0 | 1.69× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 63,361.0 | 37,444.3 | 1.69× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,614.3 | 1,543.8 | 1.69× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 631,279.0 | 372,623.2 | 1.69× faster |
| empty | 3 elements | 116.5 | 68.8 | 1.69× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 244,058.4 | 143,816.6 | 1.70× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 289.9 | 170.5 | 1.70× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.6 | 416.1 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,324.1 | 777.1 | 1.70× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,631.0 | 1,544.0 | 1.70× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 293.2 | 171.9 | 1.71× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 281.4 | 164.9 | 1.71× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,511.7 | 4,396.0 | 1.71× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 275,750.0 | 161,341.8 | 1.71× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,511.0 | 4,392.5 | 1.71× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,400.4 | 3,156.6 | 1.71× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 276,075.0 | 161,316.8 | 1.71× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,486,650.0 | 868,266.6 | 1.71× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,488,416.6 | 867,708.4 | 1.72× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,784.6 | 7,445.4 | 1.72× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,230.6 | 5,955.8 | 1.72× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,775.6 | 7,436.2 | 1.72× faster |
| Arguments: empty dtype | 512 × 3, int64 | 229.2 | 133.4 | 1.72× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,475.6 | 1,435.1 | 1.73× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,465.6 | 4,899.8 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,520.1 | 5,508.5 | 1.73× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,435.0 | 4,878.3 | 1.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 458.0 | 1.73× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,238.6 | 5,920.5 | 1.73× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,451.5 | 10,659.7 | 1.73× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 12,119.9 | 7,000.0 | 1.73× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,430.5 | 10,638.8 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,521.4 | 5,495.5 | 1.73× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 12,187.5 | 7,031.3 | 1.73× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 290.2 | 167.4 | 1.73× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 12,109.4 | 6,984.4 | 1.73× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 280,050.0 | 161,358.4 | 1.74× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 280,333.2 | 161,358.4 | 1.74× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 269,058.2 | 154,750.0 | 1.74× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,580.4 | 5,507.6 | 1.74× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,261.4 | 5,897.7 | 1.74× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,707.7 | 15,915.6 | 1.74× faster |
| Array method: flatten | 1,024 elements | 339.5 | 194.9 | 1.74× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 12,218.7 | 7,010.4 | 1.74× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 10,314.4 | 5,916.6 | 1.74× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 998.4 | 572.5 | 1.74× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 10,322.0 | 5,905.3 | 1.75× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 433,175.0 | 247,558.4 | 1.75× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,608.6 | 5,491.0 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 875.0 | 500.0 | 1.75× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 403,075.0 | 229,841.8 | 1.75× faster |
| concatenate | 1,024 elements | 682.8 | 389.3 | 1.75× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.9 | 167.0 | 1.75× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 403,516.6 | 229,800.0 | 1.76× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 292.2 | 166.4 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,657.3 | 112,487.1 | 1.76× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 198,046.0 | 112,688.0 | 1.76× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,704.5 | 969.7 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,719.3 | 112,441.1 | 1.76× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 198,179.7 | 112,662.7 | 1.76× faster |
| Array method: copy | 1,024 elements | 338.5 | 191.8 | 1.76× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,755.9 | 4,944.2 | 1.77× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 391.5 | 220.3 | 1.78× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 879,058.4 | 494,658.2 | 1.78× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 390.4 | 219.5 | 1.78× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,531.1 | 3,106.7 | 1.78× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 1,674.3 | 939.4 | 1.78× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 63,861.0 | 35,819.4 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,041.9 | 584.0 | 1.78× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 64,013.7 | 35,833.3 | 1.79× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 64,028.0 | 35,819.3 | 1.79× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 64,055.7 | 35,805.7 | 1.79× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 528.9 | 295.4 | 1.79× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,344,291.6 | 747,700.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.1 | 417.0 | 1.80× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,725.1 | 7,055.2 | 1.80× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,037.9 | 5,007.5 | 1.80× faster |
| zeros | 3 elements | 124.1 | 68.7 | 1.81× faster |
| nvarray | 3 elements | 124.2 | 68.7 | 1.81× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 7,220.3 | 3,994.0 | 1.81× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,318.4 | 1,834.6 | 1.81× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 25,359.6 | 14,007.9 | 1.81× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 391.6 | 215.9 | 1.81× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 25,389.6 | 13,999.0 | 1.81× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 9,132.5 | 5,034.1 | 1.81× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 495.8 | 273.0 | 1.82× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 459.0 | 1.82× faster |
| frombuffer.writable | 3 elements | 152.0 | 83.6 | 1.82× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,079.5 | 4,984.8 | 1.82× faster |
| bitwise xor | 1,024 elements | 449.8 | 246.8 | 1.82× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 130,013.6 | 71,277.6 | 1.82× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 130,305.6 | 71,361.0 | 1.83× faster |
| sin out **Below 2.0×** | 8 elements | 266.7 | 145.9 | 1.83× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 9,155.3 | 5,007.5 | 1.83× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 41,555.3 | 22,722.0 | 1.83× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,458.3 | 22,639.0 | 1.83× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 386.6 | 211.0 | 1.83× faster |
| bitwise or | 1,024 elements | 452.2 | 246.6 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,514.5 | 1,370.3 | 1.83× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 7,256.0 | 3,952.3 | 1.84× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,545.5 | 10,643.9 | 1.84× faster |
| bitwise and | 1,024 elements | 453.6 | 246.6 | 1.84× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 7,291.7 | 3,964.3 | 1.84× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,319.4 | 1,803.6 | 1.84× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,519.5 | 1,368.6 | 1.84× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 290.7 | 157.9 | 1.84× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 19,507.5 | 10,575.7 | 1.84× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,771.5 | 3,128.7 | 1.84× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 293.9 | 159.3 | 1.84× faster |
| Array protocol: unpickle | 1,024 int64 elements | 1,998.0 | 1,082.6 | 1.85× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,486.2 | 2,971.9 | 1.85× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 293.0 | 158.6 | 1.85× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 7,166.6 | 3,875.0 | 1.85× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 395.6 | 213.9 | 1.85× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,490.0 | 2,960.0 | 1.85× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 41,597.3 | 22,416.7 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,167.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,166.9 | 1.86× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,639.0 | 22,416.7 | 1.86× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 7,339.3 | 3,940.4 | 1.86× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 30,620.8 | 16,431.2 | 1.86× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,254.2 | 3,891.7 | 1.86× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 290.8 | 155.9 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 7,256.0 | 3,880.9 | 1.87× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.2 | 156.3 | 1.87× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 394.2 | 210.7 | 1.87× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 140,533.4 | 75,041.6 | 1.87× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,963.5 | 4,782.7 | 1.87× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 294.0 | 156.8 | 1.88× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 464.0 | 247.1 | 1.88× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,625.7 | 1,396.9 | 1.88× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 140,383.2 | 74,566.6 | 1.88× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,021.2 | 4,786.8 | 1.88× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,802.7 | 5,186.5 | 1.89× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 7,267.9 | 3,845.3 | 1.89× faster |
| add | 1,024 elements | 453.5 | 239.9 | 1.89× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.1 | 375.0 | 1.89× faster |
| frombuffer.writable | 1,024 elements | 157.4 | 83.2 | 1.89× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 591.7 | 312.5 | 1.89× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,925.7 | 32,163.6 | 1.89× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 820.9 | 433.4 | 1.89× faster |
| arange: integer step float dtype | 576 elements | 491.2 | 259.2 | 1.90× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,515.2 | 7,122.9 | 1.90× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 391.9 | 206.3 | 1.90× faster |
| Arguments: full array fill | 8 × 3, float64 | 483.5 | 254.5 | 1.90× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,529.2 | 7,109.4 | 1.90× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 825.0 | 433.4 | 1.90× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,354.9 | 1,236.5 | 1.90× faster |
| divide | 1,024 elements | 481.0 | 252.5 | 1.91× faster |
| true divide | 1,024 elements | 481.1 | 252.3 | 1.91× faster |
| arcsinh | 3 elements | 257.4 | 134.8 | 1.91× faster |
| arange: bool | 1 elements | 197.6 | 103.3 | 1.91× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,633.8 | 1,377.2 | 1.91× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 46,000.0 | 24,014.0 | 1.92× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 7,363.1 | 3,839.3 | 1.92× faster |
| right shift | 1,024 elements | 488.4 | 254.6 | 1.92× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 630.0 | 327.7 | 1.92× faster |
| subtract | 1,024 elements | 452.1 | 234.9 | 1.93× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,774.5 | 51,297.4 | 1.93× faster |
| operator.xor | 1,024 elements | 468.8 | 242.4 | 1.93× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 574,850.0 | 297,091.6 | 1.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 469.3 | 241.9 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 743.7 | 382.5 | 1.94× faster |
| size | 3 elements | 144.9 | 74.4 | 1.95× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 471.6 | 241.8 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 839.5 | 430.4 | 1.95× faster |
| arange: bool | 2 elements | 202.0 | 103.3 | 1.95× faster |
| size | 1,024 elements | 144.8 | 74.1 | 1.96× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,727.4 | 1,395.0 | 1.96× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,079.2 | 5,154.2 | 1.96× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,614.8 | 1,334.8 | 1.96× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,533.3 | 12,011.5 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,104.5 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,125.0 | 1.96× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 406.0 | 206.8 | 1.96× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,120.2 | 5,153.5 | 1.96× faster |
| left shift | 1,024 elements | 460.9 | 234.6 | 1.96× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 380.8 | 193.7 | 1.97× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 767.8 | 389.3 | 1.97× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,609.6 | 1,321.6 | 1.97× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,507.4 | 2,788.5 | 1.98× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 770.2 | 389.1 | 1.98× faster |
| operator.right shift | 1,024 elements | 501.4 | 252.9 | 1.98× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,744.9 | 4,911.5 | 1.98× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,150.2 | 8,122.9 | 1.99× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,281.0 | 2,152.5 | 1.99× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,283.8 | 2,152.7 | 1.99× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,619.8 | 4,833.4 | 1.99× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 2,940.5 | 1,476.2 | 1.99× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,719.6 | 1,363.6 | 1.99× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,598.0 | 1,301.9 | 2.00× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,495.0 | 2,753.0 | 2.00× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,719.1 | 1,362.0 | 2.00× faster |
| arcsin | 3 elements | 246.0 | 123.2 | 2.00× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,416.7 | 27,250.0 | 2.00× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 55,069.3 | 27,555.7 | 2.00× faster |
| sqrt out **Below 2.0×** | 8 elements | 241.7 | 120.9 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.6 | 158.3 | 2.00× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 417.0 | 2.00× faster |
| ndim | 1,024 elements | 121.5 | 60.7 | 2.00× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,680.7 | 27,319.3 | 2.00× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,775.7 | 1,385.4 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,718.4 | 1,356.3 | 2.00× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,687.5 | 4,833.2 | 2.00× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 312,116.8 | 155,625.0 | 2.01× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,627.2 | 1,309.9 | 2.01× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,729.0 | 1,360.5 | 2.01× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,760.4 | 4,864.6 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 731.4 | 364.4 | 2.01× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 55,402.6 | 27,583.3 | 2.01× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,145.9 | 18,968.8 | 2.01× faster |
| Output reuse: cos | 8 × 3, float64 | 265.6 | 132.1 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,729.3 | 1,356.8 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,427.1 | 2,200.0 | 2.01× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,083.2 | 18,916.6 | 2.01× faster |
| ndim | 3 elements | 121.9 | 60.5 | 2.01× faster |
| Output reuse: sign | 512 × 3, float64 | 987.2 | 490.1 | 2.01× faster |
| Output reuse: divide | 15 × 9, float64, column-major input and output | 320.6 | 159.2 | 2.01× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 359.5 | 178.4 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 724.9 | 359.7 | 2.02× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,509.7 | 2,732.4 | 2.02× faster |
| Output reuse: tan | 8 × 3, float64 | 276.0 | 136.9 | 2.02× faster |
| Arguments: empty like shape | 8 × 3, float64 | 263.7 | 130.7 | 2.02× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 2,936.5 | 1,454.3 | 2.02× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 317.6 | 157.3 | 2.02× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,825.7 | 4,367.4 | 2.02× faster |
| log2 | 3 elements | 244.4 | 120.6 | 2.03× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 312,000.0 | 153,933.4 | 2.03× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 280,183.4 | 137,883.4 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,588.5 | 780.9 | 2.03× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,821.4 | 1,386.9 | 2.03× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,561.6 | 767.6 | 2.03× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,368.8 | 1,164.1 | 2.03× faster |
| log1p | 3 elements | 246.3 | 120.9 | 2.04× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 843.1 | 414.0 | 2.04× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,833.3 | 1,390.9 | 2.04× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,954.5 | 4,394.0 | 2.04× faster |
| Output reuse: degrees | 8 × 3, float64 | 223.2 | 109.5 | 2.04× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,984.8 | 4,405.3 | 2.04× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,590.6 | 3,231.0 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 847.5 | 415.4 | 2.04× faster |
| integer abs | 1,024 elements, int64 | 403.4 | 197.7 | 2.04× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,905.4 | 4,363.6 | 2.04× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 234.3 | 114.8 | 2.04× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 312,891.8 | 153,041.8 | 2.04× faster |
| operator.left shift | 1,024 elements | 476.8 | 233.0 | 2.05× faster |
| integer negative | 1,024 elements, int64 | 403.2 | 197.0 | 2.05× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,333.6 | 1,138.4 | 2.05× faster |
| frombuffer | 1,024 elements | 165.3 | 80.6 | 2.05× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 315,208.4 | 153,641.6 | 2.05× faster |
| divmod | 1,024 elements | 5,246.1 | 2,556.3 | 2.05× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 322.1 | 156.8 | 2.05× faster |
| frombuffer | 3 elements | 166.0 | 80.7 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 854.7 | 415.4 | 2.06× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,229.5 | 2,541.0 | 2.06× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,433.0 | 1,179.6 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,577.5 | 763.7 | 2.07× faster |
| arange | 1,024 elements | 425.9 | 206.1 | 2.07× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 364.1 | 176.0 | 2.07× faster |
| Output reuse: multiply | 512 × 3, float64 | 548.5 | 265.2 | 2.07× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,000.0 | 1,450.4 | 2.07× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,000.0 | 1,450.4 | 2.07× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,208.6 | 2.07× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,588.5 | 3,181.3 | 2.07× faster |
| Output reuse: subtract | 512 × 3, float64 | 548.5 | 264.7 | 2.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 754.4 | 363.9 | 2.07× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 10,494.8 | 5,062.5 | 2.07× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 318.1 | 153.4 | 2.07× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 287.7 | 138.6 | 2.08× faster |
| Array method: flatten | 3 elements | 175.3 | 84.4 | 2.08× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 152,818.4 | 73,540.3 | 2.08× faster |
| absolute | 1,024 elements | 405.2 | 194.9 | 2.08× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 488.7 | 234.9 | 2.08× faster |
| nanmin | 1,024 elements, finite/NaN | 1,638.6 | 787.0 | 2.08× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,721.2 | 24,839.0 | 2.08× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,370.5 | 1,138.2 | 2.08× faster |
| arctan | 3 elements | 246.6 | 118.3 | 2.08× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,095.2 | 1,485.5 | 2.08× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 285.2 | 136.9 | 2.08× faster |
| sinh | 3 elements | 244.9 | 117.5 | 2.08× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,830.4 | 877.4 | 2.09× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 322.5 | 154.6 | 2.09× faster |
| Array method: copy | 3 elements | 171.5 | 82.1 | 2.09× faster |
| expm1 | 3 elements | 244.9 | 117.3 | 2.09× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,806.0 | 6,130.6 | 2.09× faster |
| multiply | 1,024 elements | 451.8 | 216.2 | 2.09× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 321.1 | 153.6 | 2.09× faster |
| invert | 1,024 elements | 401.1 | 191.9 | 2.09× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,832.7 | 876.2 | 2.09× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,037.7 | 1,452.4 | 2.09× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 316.3 | 151.1 | 2.09× faster |
| bitwise not | 1,024 elements | 404.0 | 193.0 | 2.09× faster |
| bitwise invert | 1,024 elements | 400.4 | 191.2 | 2.09× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 316.7 | 151.2 | 2.09× faster |
| log | 3 elements | 244.1 | 116.5 | 2.10× faster |
| nanmax | 1,024 elements, finite/NaN | 1,650.5 | 787.1 | 2.10× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,825.8 | 3,731.0 | 2.10× faster |
| negative | 1,024 elements | 400.4 | 190.9 | 2.10× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 323.0 | 154.0 | 2.10× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| integer add | 1,024 elements, int64 | 447.7 | 213.3 | 2.10× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,808.5 | 24,674.4 | 2.10× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,371.3 | 1,128.3 | 2.10× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 891.8 | 424.2 | 2.10× faster |
| square | 1,024 elements | 410.3 | 195.0 | 2.10× faster |
| log10 | 3 elements | 244.8 | 116.2 | 2.11× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 192,141.6 | 91,191.8 | 2.11× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 1,823.0 | 864.6 | 2.11× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 152,154.8 | 72,118.5 | 2.11× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 354.1 | 167.8 | 2.11× faster |
| abs | 1,024 elements | 405.8 | 192.2 | 2.11× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 319.6 | 151.1 | 2.11× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 323.4 | 152.9 | 2.12× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 10,677.1 | 5,046.9 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 571.0 | 269.9 | 2.12× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 300.0 | 141.8 | 2.12× faster |
| Output reuse: add | 15 × 9, float64, column-major input and output | 325.5 | 153.8 | 2.12× faster |
| empty like | 3 elements | 186.1 | 87.9 | 2.12× faster |
| exp | 3 elements | 242.7 | 114.6 | 2.12× faster |
| reshape | 1,024 elements | 413.4 | 195.1 | 2.12× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 94,083.3 | 44,361.3 | 2.12× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 94,041.7 | 44,333.3 | 2.12× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 9,029.6 | 4,256.5 | 2.12× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 192,091.8 | 90,525.0 | 2.12× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,166.7 | 22,222.0 | 2.12× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 47,208.3 | 22,236.0 | 2.12× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,744.2 | 1,762.5 | 2.12× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 333.1 | 2.13× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.5 | 333.1 | 2.13× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 192,983.4 | 90,666.6 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 723.0 | 339.5 | 2.13× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 96,819.3 | 45,458.4 | 2.13× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 114,014.0 | 53,514.0 | 2.13× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 114,014.0 | 53,500.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 551.0 | 258.5 | 2.13× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 330.5 | 154.9 | 2.13× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,551.8 | 1,664.2 | 2.13× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 50,875.0 | 23,833.4 | 2.13× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 97,028.0 | 45,430.3 | 2.14× faster |
| arctan2 | 3 elements | 264.0 | 123.4 | 2.14× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 96,569.3 | 45,125.0 | 2.14× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 192,775.0 | 90,075.0 | 2.14× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,495.6 | 1,165.9 | 2.14× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 625.0 | 292.0 | 2.14× faster |
| Output reuse: radians | 8 × 3, float64 | 223.6 | 104.4 | 2.14× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,666.7 | 21,777.7 | 2.14× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,031.8 | 1,414.7 | 2.14× faster |
| Arguments: bincount minlength | 8 elements | 308.5 | 144.0 | 2.14× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 9,130.2 | 4,259.0 | 2.14× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 50,833.3 | 23,708.3 | 2.14× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,312.5 | 1,078.1 | 2.14× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 17,194.7 | 8,013.7 | 2.15× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 98,777.7 | 46,027.6 | 2.15× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 50,847.0 | 23,680.7 | 2.15× faster |
| Array protocol: unpickle | 3 int64 elements | 1,833.8 | 853.8 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 779.9 | 363.0 | 2.15× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,680.4 | 11,010.0 | 2.15× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,129.8 | 1,918.9 | 2.15× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 334.3 | 155.2 | 2.15× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 581.2 | 269.9 | 2.15× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,916.7 | 21,778.0 | 2.15× faster |
| Arguments: interp boundaries | 512 elements | 1,860.4 | 862.5 | 2.16× faster |
| integer positive | 1,024 elements, int64 | 403.6 | 187.1 | 2.16× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,527.6 | 22,028.0 | 2.16× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,359.0 | 1,093.0 | 2.16× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,173.1 | 1,932.5 | 2.16× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,722.0 | 21,625.0 | 2.16× faster |
| floor | 1,024 elements | 401.2 | 185.6 | 2.16× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 152,537.4 | 70,585.8 | 2.16× faster |
| Arguments: empty like shape | 512 × 3, float64 | 306.3 | 141.7 | 2.16× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 358.7 | 165.9 | 2.16× faster |
| Output reuse: floor divide | 8 × 3, float64 | 475.2 | 219.5 | 2.17× faster |
| Output reuse: subtract | 15 × 9, float64, column-major input and output | 324.4 | 149.8 | 2.17× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 17,236.0 | 7,958.3 | 2.17× faster |
| in-place power | 3 elements | 270.5 | 124.9 | 2.17× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,212.2 | 7,022.7 | 2.17× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,625.0 | 750.1 | 2.17× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,479.4 | 1,144.3 | 2.17× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 15,200.7 | 7,011.4 | 2.17× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,152.7 | 1,915.1 | 2.17× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,083.4 | 6,954.5 | 2.17× faster |
| integer subtract | 1,024 elements, int64 | 453.6 | 209.1 | 2.17× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,324.7 | 1,071.2 | 2.17× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 380,639.0 | 175,388.7 | 2.17× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,321.2 | 1,069.5 | 2.17× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 15,079.6 | 6,946.9 | 2.17× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,250.0 | 1,036.5 | 2.17× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,246.5 | 1,034.7 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,333.5 | 2.17× faster |
| Output reuse: sum | 512 × 3, float64 | 4,140.9 | 1,907.0 | 2.17× faster |
| where(condition): 1d | 8 elements | 262.5 | 120.8 | 2.17× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,843.2 | 69,876.7 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 688.0 | 316.6 | 2.17× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 323.1 | 148.6 | 2.17× faster |
| integer multiply | 1,024 elements, int64 | 724.6 | 333.2 | 2.17× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,246.5 | 1,033.0 | 2.17× faster |
| trunc | 1,024 elements | 418.6 | 192.5 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 921.1 | 423.5 | 2.17× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,872.4 | 69,818.4 | 2.18× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,378.0 | 45,195.3 | 2.18× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,121.0 | 1,432.6 | 2.18× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,277.8 | 1,045.2 | 2.18× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,379.4 | 2,467.5 | 2.18× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 675.1 | 309.6 | 2.18× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 380,666.7 | 174,541.7 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,375.0 | 2.18× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,484.4 | 7,094.8 | 2.18× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 777,097.3 | 355,889.0 | 2.18× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 106,930.7 | 48,958.3 | 2.18× faster |
| ceil | 1,024 elements | 407.0 | 186.3 | 2.18× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 329.1 | 150.6 | 2.18× faster |
| Column-major output: add | 15 × 9, int64, transposed | 355.9 | 162.9 | 2.18× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 191,208.3 | 87,486.0 | 2.19× faster |
| integer operator.power | 3 elements, int64 | 265.0 | 121.2 | 2.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 350.5 | 160.3 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 504.0 | 230.4 | 2.19× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,087.5 | 954.1 | 2.19× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,087.5 | 954.1 | 2.19× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 357.2 | 163.2 | 2.19× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 773,458.3 | 353,416.7 | 2.19× faster |
| integer absolute | 1,024 elements, int64 | 422.0 | 192.6 | 2.19× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 249,182.0 | 113,728.3 | 2.19× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 357.0 | 162.8 | 2.19× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,470.2 | 1,126.6 | 2.19× faster |
| Output reuse: sin | 8 × 3, float64 | 264.3 | 120.5 | 2.19× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 357.7 | 163.0 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 150.0 | 2.19× faster |
| Column-major output: add | 16 × 8, int64, transposed | 359.3 | 163.6 | 2.20× faster |
| Column-major output: add | 15 × 9, float64, transposed | 360.2 | 164.1 | 2.20× faster |
| isinf | 1,024 elements | 391.9 | 178.3 | 2.20× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 249,643.1 | 113,602.0 | 2.20× faster |
| concatenate | 3 elements | 384.1 | 174.7 | 2.20× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 275.0 | 125.0 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 204.9 | 93.0 | 2.20× faster |
| isnan | 1,024 elements | 392.3 | 178.0 | 2.20× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,349.0 | 1,066.0 | 2.20× faster |
| Array method: astype | 3 elements | 213.0 | 96.6 | 2.20× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 114,055.7 | 51,750.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 596.7 | 270.7 | 2.20× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 322,823.1 | 146,421.0 | 2.20× faster |
| Arguments: tile reps | 512 × 3, float64 | 13,858.3 | 6,285.4 | 2.20× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,111.1 | 1,410.7 | 2.21× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 114,139.0 | 51,750.0 | 2.21× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 822,250.0 | 372,775.0 | 2.21× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,510.4 | 68,602.2 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 960.0 | 434.6 | 2.21× faster |
| integer operator.negative | 1,024 elements, int64 | 416.6 | 188.2 | 2.21× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 358.2 | 161.8 | 2.21× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 333.7 | 150.5 | 2.22× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,920.6 | 1,317.1 | 2.22× faster |
| Output reuse: multiply | 15 × 9, float64, column-major input and output | 331.8 | 149.6 | 2.22× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 359.1 | 161.9 | 2.22× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 98,208.4 | 44,222.0 | 2.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 317.3 | 142.7 | 2.22× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,620.9 | 1,178.3 | 2.22× faster |
| Arguments: unravel index order | 8 coordinates, F order | 640.4 | 287.9 | 2.22× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,063.8 | 6,318.3 | 2.23× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 799.6 | 359.2 | 2.23× faster |
| integer minimum | 1,024 elements, int64 | 504.5 | 226.6 | 2.23× faster |
| integer less equal | 1,024 elements, int64 | 427.3 | 191.9 | 2.23× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 108,472.3 | 48,722.3 | 2.23× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 285.8 | 128.3 | 2.23× faster |
| integer equal | 1,024 elements, int64 | 427.9 | 192.1 | 2.23× faster |
| integer less | 1,024 elements, int64 | 427.4 | 191.9 | 2.23× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,845.1 | 1,725.9 | 2.23× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 347.6 | 155.9 | 2.23× faster |
| Column-major output: add | 16 × 8, float64, transposed | 364.6 | 163.5 | 2.23× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,475.6 | 1,109.3 | 2.23× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 359.0 | 160.8 | 2.23× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 330.1 | 147.8 | 2.23× faster |
| integer greater equal | 1,024 elements, int64 | 430.7 | 192.8 | 2.23× faster |
| random.rand | 1,024 elements | 3,770.5 | 1,687.9 | 2.23× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 97,847.0 | 43,791.7 | 2.23× faster |
| arccos | 3 elements | 234.3 | 104.9 | 2.23× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,152.7 | 21,097.0 | 2.24× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,357.9 | 4,185.8 | 2.24× faster |
| Arguments: full dtype | 512 × 3, int64 | 829.2 | 370.8 | 2.24× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 47,180.6 | 21,097.0 | 2.24× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 194,972.3 | 87,166.7 | 2.24× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,734.6 | 1,669.4 | 2.24× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 94,013.6 | 42,014.0 | 2.24× faster |
| integer operator.add | 1,024 elements, int64 | 464.7 | 207.6 | 2.24× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,194.4 | 1,874.1 | 2.24× faster |
| fmin | 1,024 elements | 517.4 | 231.1 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,093.4 | 1,381.5 | 2.24× faster |
| integer floor divide | 1,024 elements, int64 | 1,578.9 | 704.9 | 2.24× faster |
| atleast 1d | 3 elements | 162.0 | 72.3 | 2.24× faster |
| rint | 1,024 elements | 407.3 | 181.8 | 2.24× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,825.4 | 67,738.0 | 2.24× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 100,722.3 | 44,930.7 | 2.24× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,244.1 | 1,892.7 | 2.24× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 94,125.0 | 41,972.3 | 2.24× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 360.9 | 160.9 | 2.24× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.1 | 329.9 | 2.24× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,919.4 | 1,301.5 | 2.24× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 587.9 | 262.0 | 2.24× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,589.6 | 1,600.0 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 711.4 | 317.1 | 2.24× faster |
| integer maximum | 1,024 elements, int64 | 507.6 | 226.2 | 2.24× faster |
| integer greater | 1,024 elements, int64 | 431.0 | 192.0 | 2.25× faster |
| integer operator.positive | 1,024 elements, int64 | 412.1 | 183.5 | 2.25× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,432.3 | 4,645.9 | 2.25× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,611.9 | 6,949.8 | 2.25× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 109,805.3 | 48,819.7 | 2.25× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,427.1 | 4,635.4 | 2.25× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 152,393.4 | 67,746.6 | 2.25× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 362.7 | 161.1 | 2.25× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 99,277.7 | 44,097.0 | 2.25× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,034.6 | 1,791.7 | 2.25× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,714.3 | 1,649.0 | 2.25× faster |
| Column-major output: square | 15 × 9, float64, transposed | 328.0 | 145.6 | 2.25× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 382.8 | 169.9 | 2.25× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 361.5 | 160.4 | 2.25× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 362.5 | 160.8 | 2.25× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 362.4 | 160.6 | 2.26× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,723.4 | 1,650.1 | 2.26× faster |
| atleast 1d | 1,024 elements | 162.2 | 71.9 | 2.26× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 361.6 | 160.2 | 2.26× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 325.4 | 144.1 | 2.26× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 357.5 | 158.2 | 2.26× faster |
| cos | 3 elements | 233.4 | 103.2 | 2.26× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 357.9 | 158.2 | 2.26× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 359.2 | 158.7 | 2.26× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,523.5 | 109,338.1 | 2.26× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 706.0 | 311.9 | 2.26× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 364.5 | 160.9 | 2.26× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 358.6 | 158.3 | 2.27× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,040.5 | 1,783.6 | 2.27× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 365.4 | 161.3 | 2.27× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 357.9 | 157.9 | 2.27× faster |
| unravel index | 3 elements | 469.5 | 207.1 | 2.27× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 399.7 | 176.3 | 2.27× faster |
| fmax | 1,024 elements | 518.3 | 228.4 | 2.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 686.8 | 302.6 | 2.27× faster |
| sin | 3 elements | 232.4 | 102.4 | 2.27× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,996.5 | 109,176.9 | 2.27× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 358.2 | 157.6 | 2.27× faster |
| tan | 3 elements | 233.4 | 102.6 | 2.28× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 107,041.7 | 47,014.0 | 2.28× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.0 | 375.0 | 2.28× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 366.4 | 160.7 | 2.28× faster |
| integer operator.subtract | 1,024 elements, int64 | 467.9 | 205.3 | 2.28× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 368.8 | 161.7 | 2.28× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 769,111.0 | 337,097.3 | 2.28× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 595.4 | 260.9 | 2.28× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 191.7 | 2.28× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,083.3 | 1,788.2 | 2.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,064.0 | 1,778.9 | 2.28× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,516.2 | 124,088.7 | 2.28× faster |
| integer not equal | 1,024 elements, int64 | 438.6 | 192.0 | 2.28× faster |
| Column-major output: less | 15 × 9, float64, transposed | 367.1 | 160.6 | 2.29× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 8,545.4 | 3,738.6 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 672.9 | 294.3 | 2.29× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 345.2 | 150.9 | 2.29× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,493.0 | 123,931.9 | 2.29× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 367.2 | 160.4 | 2.29× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 380,555.7 | 166,250.0 | 2.29× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 368.5 | 160.9 | 2.29× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 369.3 | 161.2 | 2.29× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 768,972.4 | 335,666.7 | 2.29× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 381.4 | 166.3 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 693.8 | 302.4 | 2.29× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,156.7 | 2,683.1 | 2.29× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 380,639.0 | 165,861.3 | 2.29× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 393.3 | 171.4 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 730.8 | 318.4 | 2.30× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 191,152.7 | 83,263.7 | 2.30× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 108,680.7 | 47,250.0 | 2.30× faster |
| Column-major output: less | 16 × 8, float64, transposed | 365.4 | 158.9 | 2.30× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 329.8 | 143.3 | 2.30× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 8,628.8 | 3,750.0 | 2.30× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 366.4 | 159.2 | 2.30× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 8,625.0 | 3,746.2 | 2.30× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,212.9 | 1,829.8 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 727.2 | 315.8 | 2.30× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 368.5 | 159.9 | 2.30× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,983.7 | 2,162.0 | 2.31× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,711.4 | 1,608.5 | 2.31× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 230,729.4 | 99,997.2 | 2.31× faster |
| shape | 1,024 elements | 136.8 | 59.3 | 2.31× faster |
| shape | 3 elements | 137.4 | 59.5 | 2.31× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,651.9 | 2,013.6 | 2.31× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,849.8 | 1,666.4 | 2.31× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 15,268.9 | 6,606.1 | 2.31× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 365.1 | 157.9 | 2.31× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 366.1 | 158.3 | 2.31× faster |
| arange: float stop | 576 elements | 493.9 | 213.5 | 2.31× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,507.9 | 65,508.4 | 2.31× faster |
| isfinite | 3 elements | 244.1 | 105.5 | 2.31× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 546.8 | 236.4 | 2.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,121.5 | 1,781.6 | 2.31× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 331.7 | 143.3 | 2.31× faster |
| Output reuse: signbit | 512 × 3, float64 | 325.4 | 140.6 | 2.31× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 11,526.1 | 4,979.3 | 2.31× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,723.5 | 1,176.6 | 2.31× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 108,528.0 | 46,875.0 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 743.2 | 321.0 | 2.32× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,100.7 | 1,770.8 | 2.32× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 231,691.9 | 100,052.4 | 2.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 971.7 | 419.6 | 2.32× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 15,159.1 | 6,545.5 | 2.32× faster |
| isfinite | 1,024 elements | 379.9 | 164.0 | 2.32× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,855.3 | 1,663.9 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 530.3 | 228.9 | 2.32× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 366.0 | 157.9 | 2.32× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 15,181.8 | 6,549.2 | 2.32× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 367.6 | 158.5 | 2.32× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,633.7 | 1,998.2 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 413.5 | 178.3 | 2.32× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,101.6 | 40,565.6 | 2.32× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,996.8 | 40,505.4 | 2.32× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 152,095.7 | 65,532.2 | 2.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,779.5 | 103,718.6 | 2.32× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,014.3 | 40,494.0 | 2.32× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 11,536.5 | 4,968.8 | 2.32× faster |
| Arguments: array dtype | 512 × 3, int64 | 81,012.5 | 34,883.3 | 2.32× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,185.3 | 103,815.8 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 680.7 | 293.0 | 2.32× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 612.0 | 263.3 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 611.7 | 263.2 | 2.32× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,093.4 | 40,481.5 | 2.32× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 15,295.5 | 6,575.8 | 2.33× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,466.9 | 2,779.6 | 2.33× faster |
| integer mod | 3 elements, int64 | 254.7 | 109.5 | 2.33× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 967,933.4 | 415,800.0 | 2.33× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 388.0 | 166.6 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 945.8 | 405.8 | 2.33× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 946.8 | 406.1 | 2.33× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 328.6 | 140.9 | 2.33× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,482.1 | 2,779.8 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 1,250.1 | 2.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 369.2 | 158.2 | 2.33× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,945,458.2 | 833,216.6 | 2.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 242,006.1 | 103,613.4 | 2.34× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 628.3 | 268.9 | 2.34× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,298.0 | 555.5 | 2.34× faster |
| Column-major output: square | 16 × 8, float64, transposed | 333.2 | 142.6 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 312.2 | 2.34× faster |
| integer operator.less | 1,024 elements, int64 | 444.0 | 190.0 | 2.34× faster |
| Array method: max | 1,024 elements | 472.6 | 202.2 | 2.34× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,990.9 | 2,134.9 | 2.34× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 242,411.4 | 103,686.7 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,791.0 | 4,187.6 | 2.34× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 375.2 | 160.4 | 2.34× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 194,833.3 | 83,291.7 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,750.0 | 4,167.1 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 726.9 | 310.5 | 2.34× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,625.0 | 4,536.5 | 2.34× faster |
| integer operator.equal | 1,024 elements, int64 | 445.4 | 190.2 | 2.34× faster |
| Output reuse: isinf | 512 × 3, float64 | 369.7 | 157.8 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 727.5 | 310.5 | 2.34× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 328.0 | 140.0 | 2.34× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 516,240.4 | 220,322.6 | 2.34× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,447.4 | 617.7 | 2.34× faster |
| integer operator.less equal | 1,024 elements, int64 | 445.6 | 190.1 | 2.34× faster |
| integer remainder | 3 elements, int64 | 254.6 | 108.6 | 2.34× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 243,249.9 | 103,752.1 | 2.34× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 394.8 | 168.3 | 2.35× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 243,272.0 | 103,705.1 | 2.35× faster |
| integer operator.greater equal | 1,024 elements, int64 | 447.0 | 190.5 | 2.35× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 626.6 | 267.1 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 784.8 | 334.5 | 2.35× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 7,095.3 | 3,023.7 | 2.35× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,506.5 | 2,772.5 | 2.35× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 243,679.4 | 103,817.1 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,396.0 | 4,000.0 | 2.35× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 49,986.3 | 21,236.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,416.4 | 4,000.0 | 2.35× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 335.0 | 142.2 | 2.36× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,628.5 | 4,935.4 | 2.36× faster |
| Array method: min | 1,024 elements | 473.6 | 201.0 | 2.36× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 11,571.5 | 4,909.5 | 2.36× faster |
| Output reuse: divmod | 8 × 3, float64 | 767.0 | 325.4 | 2.36× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 11,608.7 | 4,924.5 | 2.36× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,649.3 | 1,972.3 | 2.36× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 319.8 | 135.6 | 2.36× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,661.5 | 4,520.8 | 2.36× faster |
| Output reuse: less | 99 × 331, float64, column-major input and output | 11,583.9 | 4,910.6 | 2.36× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,628.9 | 4,929.5 | 2.36× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 11,584.8 | 4,910.1 | 2.36× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,592.0 | 1,946.2 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 929.2 | 393.8 | 2.36× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 245,047.0 | 103,822.6 | 2.36× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 50,097.3 | 21,222.3 | 2.36× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 11,617.6 | 4,916.5 | 2.36× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 372.9 | 157.8 | 2.36× faster |
| fromiter | 3 elements | 355.9 | 150.6 | 2.36× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 11,590.0 | 4,904.5 | 2.36× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,333.2 | 1,833.6 | 2.36× faster |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 11,631.8 | 4,919.6 | 2.36× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 405.5 | 171.5 | 2.37× faster |
| integer operator.greater | 1,024 elements, int64 | 449.3 | 189.9 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,250.1 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 700.2 | 295.9 | 2.37× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 11,588.4 | 4,896.1 | 2.37× faster |
| count nonzero | 16,384 values, packed bool | 755.8 | 319.3 | 2.37× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,636.4 | 4,913.5 | 2.37× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,637.8 | 4,913.8 | 2.37× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 11,587.4 | 4,890.6 | 2.37× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 619.8 | 261.6 | 2.37× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 11,597.3 | 4,894.0 | 2.37× faster |
| fmin.different | 1,024 elements | 498.0 | 210.1 | 2.37× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 11,613.2 | 4,896.6 | 2.37× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,626.5 | 4,902.0 | 2.37× faster |
| integer operator.absolute | 1,024 elements, int64 | 428.4 | 180.6 | 2.37× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,575.6 | 2,771.5 | 2.37× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,632.3 | 4,902.1 | 2.37× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 517,051.7 | 217,628.2 | 2.38× faster |
| signbit | 3 elements | 236.7 | 99.6 | 2.38× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 11,586.9 | 4,875.5 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 720.4 | 303.1 | 2.38× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 517,325.8 | 217,606.0 | 2.38× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 7,119.1 | 2,994.0 | 2.38× faster |
| Arguments: bincount weights | 8 elements | 338.9 | 142.5 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 566.7 | 238.3 | 2.38× faster |
| integer divmod | 1,024 elements, int64 | 2,225.9 | 935.5 | 2.38× faster |
| operator.divmod | 1,024 elements | 2,257.5 | 947.3 | 2.38× faster |
| squared length | 16,384 values, packed bool | 756.6 | 317.4 | 2.38× faster |
| integer floor divide | 3 elements, int64 | 252.0 | 105.7 | 2.38× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 516,274.6 | 216,480.9 | 2.38× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,590.3 | 1,923.6 | 2.39× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,018.3 | 2,102.0 | 2.39× faster |
| Arguments: fromiter count | 8 Python integers | 422.1 | 176.8 | 2.39× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 334.8 | 140.2 | 2.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,467.9 | 1,451.9 | 2.39× faster |
| array | 3 elements | 221.5 | 92.7 | 2.39× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,011.0 | 2,096.6 | 2.39× faster |
| copy | 1,024 elements | 443.5 | 185.5 | 2.39× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,420.5 | 3,102.3 | 2.39× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 11,755.6 | 4,911.9 | 2.39× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,862.1 | 1,613.5 | 2.39× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 336.9 | 140.7 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 479.8 | 200.4 | 2.39× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 11,770.7 | 4,915.5 | 2.39× faster |
| operator.floordiv | 1,024 elements | 1,625.7 | 678.9 | 2.39× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 11,771.2 | 4,913.9 | 2.40× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,324.6 | 1,387.5 | 2.40× faster |
| signbit | 1,024 elements | 360.7 | 150.5 | 2.40× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,454.5 | 3,109.8 | 2.40× faster |
| Arguments: interp period | 512 elements | 9,435.4 | 3,935.4 | 2.40× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 11,796.9 | 4,917.6 | 2.40× faster |
| isnan | 3 elements | 244.2 | 101.8 | 2.40× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,322.7 | 1,384.8 | 2.40× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.9 | 190.0 | 2.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 9,402.2 | 3,915.7 | 2.40× faster |
| Column-major output: less | 99 × 331, float64, transposed | 11,786.5 | 4,908.4 | 2.40× faster |
| pow | 3 elements | 269.7 | 112.3 | 2.40× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,798.7 | 6,576.4 | 2.40× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,664.7 | 1,941.7 | 2.40× faster |
| interp.periodic | 1,024 elements | 22,218.9 | 9,246.4 | 2.40× faster |
| power | 3 elements | 269.9 | 112.3 | 2.40× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 11,775.5 | 4,897.7 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 745.0 | 309.7 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 488.6 | 203.1 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,189.7 | 909.6 | 2.41× faster |
| normalize | 1,024 elements | 1,455.7 | 604.1 | 2.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,464.1 | 1,437.2 | 2.41× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 15,744.9 | 6,522.4 | 2.41× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,935.0 | 801.6 | 2.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,465.4 | 1,435.2 | 2.41× faster |
| Output reuse: remainder | 8 × 3, float64 | 475.5 | 196.9 | 2.42× faster |
| copysign | 3 elements | 269.3 | 111.5 | 2.42× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,476.9 | 1,438.5 | 2.42× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,374.6 | 568.3 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 724.0 | 299.2 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 786.9 | 325.0 | 2.42× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,801.0 | 21,391.4 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 787.1 | 325.0 | 2.42× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 3,548.7 | 1,465.4 | 2.42× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,300.0 | 1,775.2 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 602.5 | 248.7 | 2.42× faster |
| isinf | 3 elements | 245.3 | 101.2 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 241.9 | 99.8 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.0 | 238.0 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 734.0 | 302.7 | 2.42× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,363.3 | 562.0 | 2.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 3,450.0 | 1,421.8 | 2.43× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 21,893.0 | 9,022.2 | 2.43× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 303,770.3 | 125,064.2 | 2.43× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 402.4 | 165.6 | 2.43× faster |
| Arguments: eye dtype | 512 × 3, int64 | 931.3 | 383.3 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 359.0 | 147.8 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 358.7 | 147.6 | 2.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 3,455.1 | 1,421.8 | 2.43× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,708.7 | 1,526.1 | 2.43× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 399.0 | 164.2 | 2.43× faster |
| reshape | 3 elements | 424.8 | 174.8 | 2.43× faster |
| arange: fractional step | 576 elements | 531.1 | 218.4 | 2.43× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,613.5 | 1,896.1 | 2.43× faster |
| arange: descending float | 576 elements | 531.4 | 218.3 | 2.43× faster |
| degrees | 3 elements | 226.6 | 93.1 | 2.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,337.1 | 3,011.4 | 2.44× faster |
| empty like | 1,024 elements | 212.7 | 87.3 | 2.44× faster |
| rad2deg | 3 elements | 226.8 | 93.1 | 2.44× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,757.5 | 720.4 | 2.44× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,742.7 | 2,763.1 | 2.44× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 15,924.2 | 6,523.8 | 2.44× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 3,473.1 | 1,422.4 | 2.44× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 3,448.7 | 1,411.5 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,584.0 | 1,875.0 | 2.44× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 916.9 | 375.0 | 2.45× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,759.0 | 2,763.7 | 2.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,705.1 | 1,514.9 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 503.9 | 205.8 | 2.45× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,930.9 | 95,561.1 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.2 | 237.6 | 2.45× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,872.8 | 21,570.5 | 2.45× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,547.4 | 1,446.8 | 2.45× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,356.1 | 3,000.0 | 2.45× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,552.6 | 1,448.7 | 2.45× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 306,760.6 | 125,079.0 | 2.45× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 3,463.5 | 1,412.2 | 2.45× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,369.8 | 1,781.3 | 2.45× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,126.6 | 9,018.6 | 2.45× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,722.0 | 1,516.7 | 2.45× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,544.2 | 1,444.2 | 2.45× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 363,772.3 | 148,180.2 | 2.45× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 362,757.8 | 147,760.4 | 2.46× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,083.3 | 1,663.2 | 2.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,566.0 | 1,451.3 | 2.46× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,916.8 | 95,578.9 | 2.46× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 307,564.1 | 125,053.4 | 2.46× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 307,602.5 | 125,056.8 | 2.46× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 3,470.5 | 1,410.9 | 2.46× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,135.4 | 2,086.8 | 2.46× faster |
| radians | 3 elements | 227.1 | 92.3 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 684.4 | 278.0 | 2.46× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,381.9 | 1,779.5 | 2.46× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 441.6 | 2.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,728.4 | 1,513.3 | 2.46× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,791.0 | 2,756.0 | 2.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,539.8 | 1,436.5 | 2.46× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,772.5 | 718.7 | 2.47× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,566.7 | 1,446.2 | 2.47× faster |
| deg2rad | 3 elements | 227.5 | 92.2 | 2.47× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,609.9 | 1,868.7 | 2.47× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,060.6 | 6,499.7 | 2.47× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,291.1 | 2,947.1 | 2.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.5 | 408.3 | 2.47× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.3 | 320.2 | 2.47× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,573.1 | 1,443.0 | 2.48× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,125.1 | 6,509.8 | 2.48× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,086.8 | 1,649.3 | 2.48× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 950.0 | 383.3 | 2.48× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,592.9 | 1,449.4 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,042.3 | 1,227.2 | 2.48× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 363,774.9 | 146,737.9 | 2.48× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 701.9 | 283.0 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 356.1 | 143.6 | 2.48× faster |
| arange: integer step float dtype | 10,000 elements | 3,547.6 | 1,428.1 | 2.48× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,694.2 | 13,559.0 | 2.49× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 363,205.0 | 146,126.6 | 2.49× faster |
| transpose | 16 × 64 | 243.4 | 97.9 | 2.49× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,860.3 | 5,171.9 | 2.49× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.2 | 270.7 | 2.49× faster |
| transpose | 1 × 3 | 243.5 | 97.9 | 2.49× faster |
| Arguments: full like array fill | 8 × 3, float64 | 575.6 | 231.4 | 2.49× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,440.8 | 578.9 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 689.3 | 276.7 | 2.49× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.3 | 271.0 | 2.49× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 6,869.4 | 2,756.0 | 2.49× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 5,220.5 | 2,093.8 | 2.49× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,994.6 | 2,404.2 | 2.49× faster |
| hypot | 3 elements | 252.2 | 101.1 | 2.50× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,445.8 | 579.2 | 2.50× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,360.9 | 6,153.1 | 2.50× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,098.7 | 839.9 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,995.1 | 796.9 | 2.50× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,630.1 | 1,449.4 | 2.50× faster |
| minimum | 3 elements | 256.8 | 102.5 | 2.51× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 254.8 | 101.7 | 2.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,573.7 | 1,423.7 | 2.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,568.0 | 1,421.2 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.0 | 1,875.0 | 2.51× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,814.4 | 722.4 | 2.51× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 6,052.7 | 2,407.7 | 2.51× faster |
| around.decimals | 1,024 elements | 2,006.1 | 798.0 | 2.51× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 798.5 | 317.5 | 2.51× faster |
| copysign | 1,024 elements | 714.1 | 284.0 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 528.5 | 210.1 | 2.52× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,617.8 | 1,833.7 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 797.7 | 316.7 | 2.52× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,890.0 | 6,705.7 | 2.52× faster |
| operator.divmod | 3 elements | 625.1 | 247.7 | 2.52× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 395.0 | 156.5 | 2.52× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 9,240.1 | 3,658.8 | 2.53× faster |
| integer absolute | 3 elements, int64 | 228.4 | 90.4 | 2.53× faster |
| maximum | 3 elements | 256.9 | 101.7 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 711.6 | 281.6 | 2.53× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 619.5 | 245.1 | 2.53× faster |
| integer divmod | 3 elements, int64 | 597.0 | 236.2 | 2.53× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 9,578.6 | 3,788.7 | 2.53× faster |
| square | 3 elements | 242.1 | 95.7 | 2.53× faster |
| 2D vector component-wise division | pre-existing rows | 262.3 | 103.7 | 2.53× faster |
| integer abs | 3 elements, int64 | 228.4 | 90.2 | 2.53× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,639.5 | 1,831.4 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.2 | 265.3 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 521.8 | 205.8 | 2.53× faster |
| bitwise invert | 3 elements | 229.9 | 90.6 | 2.54× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 106,889.0 | 42,111.0 | 2.54× faster |
| invert | 3 elements | 230.2 | 90.7 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 742.8 | 292.5 | 2.54× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,815.2 | 714.7 | 2.54× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 225,275.6 | 88,681.3 | 2.54× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 107,833.3 | 42,444.4 | 2.54× faster |
| bitwise not | 3 elements | 230.7 | 90.8 | 2.54× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 224,856.8 | 88,445.5 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.2 | 228.5 | 2.54× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,824.2 | 717.1 | 2.54× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 9,250.0 | 3,634.9 | 2.54× faster |
| squared distance | 1,024 elements | 975.1 | 383.2 | 2.54× faster |
| round.decimals | 1,024 elements | 1,998.6 | 785.3 | 2.55× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,917.0 | 3,895.5 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 707.8 | 277.8 | 2.55× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,097.9 | 823.4 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 624.8 | 245.2 | 2.55× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,665.3 | 6,147.8 | 2.55× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,828.5 | 717.5 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 534.2 | 209.6 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,124.9 | 833.0 | 2.55× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 592.0 | 231.9 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 695.6 | 272.3 | 2.55× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.0 | 3,750.0 | 2.56× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,768.8 | 692.1 | 2.56× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 584.1 | 228.5 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,396.1 | 4,458.0 | 2.56× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 598.3 | 234.0 | 2.56× faster |
| Array protocol: pickle | 3 int64 elements | 2,795.4 | 1,093.2 | 2.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 23,442.8 | 9,161.4 | 2.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 9,697.1 | 3,789.4 | 2.56× faster |
| squared length | 128 values, packed bool | 157.6 | 61.6 | 2.56× faster |
| Arguments: full like dtype | 512 × 3, int64 | 970.8 | 379.1 | 2.56× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,042.5 | 6,654.4 | 2.56× faster |
| unravel index | 1,024 elements | 1,874.8 | 732.0 | 2.56× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,048.2 | 6,653.9 | 2.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 23,369.8 | 9,119.9 | 2.56× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,773.3 | 691.7 | 2.56× faster |
| logical and | 3 elements | 258.5 | 100.8 | 2.56× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,942.3 | 88,854.4 | 2.57× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,750.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,005.1 | 780.9 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 593.1 | 231.0 | 2.57× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 9,335.3 | 3,634.9 | 2.57× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,068.8 | 88,801.4 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 705.7 | 274.7 | 2.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 9,299.6 | 3,619.0 | 2.57× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,450.3 | 88,512.7 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,458.5 | 4,458.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 587.9 | 228.7 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 713.5 | 277.3 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 595.5 | 231.4 | 2.57× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 8,058.3 | 3,131.7 | 2.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,216.2 | 3,581.3 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 517.9 | 201.2 | 2.57× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 303,909.3 | 118,052.0 | 2.57× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,981.2 | 88,550.3 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 710.3 | 275.9 | 2.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 23,307.2 | 9,052.1 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 518.9 | 201.5 | 2.58× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,629.1 | 88,380.4 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.3 | 264.5 | 2.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,166.6 | 26,458.3 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 581.2 | 225.6 | 2.58× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 68,069.7 | 26,416.7 | 2.58× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 397,821.2 | 154,315.5 | 2.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,663.5 | 1,419.9 | 2.58× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,975.9 | 88,720.2 | 2.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,644.2 | 1,411.5 | 2.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,640.4 | 1,409.6 | 2.58× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 580.0 | 224.5 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.0 | 225.3 | 2.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,656.4 | 1,414.1 | 2.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 68,111.3 | 26,333.3 | 2.59× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.1 | 3,833.0 | 2.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 23,557.3 | 9,104.1 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 711.8 | 275.1 | 2.59× faster |
| integer negative | 3 elements, int64 | 228.2 | 88.2 | 2.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 23,359.4 | 9,026.0 | 2.59× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 68,263.7 | 26,375.0 | 2.59× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,055.7 | 26,291.7 | 2.59× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 68,319.3 | 26,388.7 | 2.59× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 8,068.5 | 3,114.6 | 2.59× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,801.2 | 695.2 | 2.59× faster |
| arange: fractional step | 10,000 elements | 3,600.1 | 1,389.5 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 705.6 | 272.3 | 2.59× faster |
| sign | 3 elements | 233.1 | 90.0 | 2.59× faster |
| arange: descending float | 10,000 elements | 3,602.7 | 1,390.0 | 2.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,657.7 | 1,409.6 | 2.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 68,222.3 | 26,291.7 | 2.59× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 9,190.5 | 3,541.7 | 2.59× faster |
| count nonzero | 3 elements | 169.0 | 65.1 | 2.60× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,311.5 | 3,587.3 | 2.60× faster |
| sign | 1,024 elements | 975.9 | 375.9 | 2.60× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 23,390.6 | 9,010.4 | 2.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,319.4 | 3,589.3 | 2.60× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,125.0 | 26,236.0 | 2.60× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,299.6 | 3,581.3 | 2.60× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 302,824.7 | 116,616.0 | 2.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,347.4 | 26,319.6 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,110.5 | 812.5 | 2.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 23,552.1 | 9,062.5 | 2.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 9,303.6 | 3,579.3 | 2.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 68,375.0 | 26,305.7 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.3 | 219.4 | 2.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 681.3 | 262.0 | 2.60× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 344.6 | 132.5 | 2.60× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 23,854.3 | 9,171.9 | 2.60× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,208.3 | 26,222.3 | 2.60× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 97,689,680.7 | 37,555,652.7 | 2.60× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 23,359.4 | 8,979.1 | 2.60× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 304,109.6 | 116,881.7 | 2.60× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 68,208.4 | 26,208.3 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 585.4 | 224.9 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 577.1 | 221.7 | 2.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 681.6 | 261.7 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.1 | 220.4 | 2.60× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,843.7 | 1,091.6 | 2.60× faster |
| atleast 2d | 1,024 elements | 311.3 | 119.5 | 2.61× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 9,299.6 | 3,569.5 | 2.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 68,319.3 | 26,222.3 | 2.61× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,331.3 | 3,581.3 | 2.61× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 599.3 | 229.8 | 2.61× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 68,277.7 | 26,180.3 | 2.61× faster |
| atleast 2d | 3 elements | 312.7 | 119.9 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 759.4 | 291.2 | 2.61× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 302,790.3 | 116,092.2 | 2.61× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 479.2 | 2.61× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 9,111.1 | 3,492.0 | 2.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,277.7 | 26,166.7 | 2.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 23,322.9 | 8,937.5 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 696.8 | 266.9 | 2.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 68,194.3 | 26,111.3 | 2.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 68,458.3 | 26,208.3 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 219.7 | 2.61× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 68,361.0 | 26,152.7 | 2.61× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 23,531.3 | 9,000.0 | 2.61× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 68,236.3 | 26,097.0 | 2.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 9,224.2 | 3,527.8 | 2.61× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 9,136.9 | 3,494.0 | 2.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 68,402.7 | 26,153.0 | 2.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 68,264.0 | 26,097.3 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,236.0 | 26,083.3 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 9,275.8 | 3,545.6 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 23,437.5 | 8,958.4 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,937.4 | 3,416.0 | 2.62× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,393,383.2 | 532,533.4 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 23,718.7 | 9,062.5 | 2.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 9,125.0 | 3,486.1 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 23,312.5 | 8,906.3 | 2.62× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 9,327.4 | 3,561.5 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,458.1 | 4,375.0 | 2.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,425.0 | 5,889.6 | 2.62× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,391,958.4 | 531,450.0 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 23,354.3 | 8,916.6 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,744.2 | 1,429.5 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,458.3 | 26,125.0 | 2.62× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,822.4 | 695.2 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 695.5 | 265.3 | 2.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 68,277.7 | 26,041.7 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 23,312.5 | 8,890.6 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 9,271.8 | 3,535.7 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 9,412.7 | 3,589.3 | 2.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,103.2 | 3,470.2 | 2.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 23,364.5 | 8,901.0 | 2.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 68,250.0 | 26,000.0 | 2.63× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,133.1 | 6,906.0 | 2.63× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 10,357.3 | 3,944.1 | 2.63× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 9,228.1 | 3,513.9 | 2.63× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,175,116.8 | 828,133.4 | 2.63× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,832.7 | 1,078.3 | 2.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 23,468.8 | 8,932.4 | 2.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 24,140.6 | 9,187.5 | 2.63× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 790.5 | 300.8 | 2.63× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 253.7 | 96.6 | 2.63× faster |
| linalg.norm | 1,024 elements | 815.1 | 310.2 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 687.2 | 261.4 | 2.63× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,489.5 | 5,891.7 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 688.3 | 261.7 | 2.63× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,178,050.0 | 827,958.4 | 2.63× faster |
| bincount | 3 elements | 243.6 | 92.6 | 2.63× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 667,633.2 | 253,744.4 | 2.63× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,117.0 | 3,464.3 | 2.63× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,250.0 | 25,930.3 | 2.63× faster |
| isscalar | 3 elements | 472.6 | 179.5 | 2.63× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 23,343.7 | 8,864.6 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.0 | 219.1 | 2.63× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 68,333.3 | 25,944.3 | 2.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,677.1 | 5,952.1 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,000.1 | 3,416.4 | 2.63× faster |
| Output reuse: sqrt | 8 × 3, float64 | 202.4 | 76.8 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,542.0 | 4,375.0 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 916.0 | 2.64× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 253.9 | 96.1 | 2.64× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,592.1 | 981.7 | 2.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 23,447.9 | 8,880.2 | 2.64× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,078.5 | 408.3 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 578.8 | 219.1 | 2.64× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 23,328.1 | 8,828.1 | 2.64× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,647.3 | 623.1 | 2.64× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 281,483.7 | 106,477.2 | 2.64× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,420.6 | 3,563.5 | 2.64× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 281,446.1 | 106,445.1 | 2.64× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,216.9 | 1,972.4 | 2.64× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.4 | 219.4 | 2.65× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 802.8 | 303.3 | 2.65× faster |
| isscalar | 1,024 elements | 471.4 | 178.0 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.8 | 234.1 | 2.65× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 579.4 | 218.7 | 2.65× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,606.7 | 983.9 | 2.65× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 707.2 | 266.9 | 2.65× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 23,447.9 | 8,843.8 | 2.65× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.2 | 689.1 | 2.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.3 | 234.2 | 2.65× faster |
| result type | 3 elements | 134.3 | 50.6 | 2.65× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,250.0 | 25,722.4 | 2.65× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,039.6 | 391.7 | 2.65× faster |
| vstack | 1,024 elements | 1,482.5 | 558.5 | 2.65× faster |
| rint | 3 elements | 238.3 | 89.8 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 573.8 | 216.1 | 2.65× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 586.8 | 221.0 | 2.65× faster |
| result type | 1,024 elements | 134.4 | 50.6 | 2.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,631.2 | 614.3 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 592.4 | 223.0 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 574.6 | 216.2 | 2.66× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.1 | 86.6 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 736.5 | 277.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 589.5 | 221.5 | 2.66× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 392.7 | 147.5 | 2.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,770.5 | 4,417.0 | 2.66× faster |
| integer maximum | 3 elements, int64 | 249.4 | 93.6 | 2.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,770.5 | 4,416.5 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,666.1 | 3,250.0 | 2.67× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,377.5 | 2,391.7 | 2.67× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,104.0 | 106,512.3 | 2.67× faster |
| in-place power | 1,024 elements | 667.1 | 249.9 | 2.67× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,139.1 | 106,451.0 | 2.67× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 23,151.0 | 8,671.9 | 2.67× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,529.8 | 3,569.4 | 2.67× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,447.9 | 1,665.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.3 | 234.7 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 588.2 | 220.1 | 2.67× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,431.6 | 7,266.7 | 2.67× faster |
| integer minimum | 3 elements, int64 | 249.6 | 93.3 | 2.67× faster |
| searchsorted | 1,024 elements | 8,121.9 | 3,035.5 | 2.68× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 5,175.4 | 1,934.0 | 2.68× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 23,197.9 | 8,666.6 | 2.68× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 245.9 | 91.9 | 2.68× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,501,465.2 | 10,273,562.5 | 2.68× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 650.9 | 242.9 | 2.68× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,634.9 | 3,595.2 | 2.68× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 23,187.5 | 8,651.1 | 2.68× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 584.3 | 217.9 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,604.5 | 3,209.0 | 2.68× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,446.2 | 1,658.0 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.5 | 235.7 | 2.68× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 9,388.9 | 3,498.0 | 2.68× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 723.0 | 269.2 | 2.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 23,359.4 | 8,698.0 | 2.69× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,439.1 | 6,116.8 | 2.69× faster |
| integer remainder | 1,024 elements, int64 | 1,831.7 | 681.4 | 2.69× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 9,454.4 | 3,515.9 | 2.69× faster |
| Output reuse: mean | 512 × 3, float64 | 5,132.8 | 1,908.7 | 2.69× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,881.7 | 4,416.5 | 2.69× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,882.2 | 4,415.4 | 2.69× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 23,750.0 | 8,822.9 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 747.9 | 277.8 | 2.69× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,870.6 | 694.4 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,791.5 | 4,374.9 | 2.70× faster |
| diag | 32 elements | 900.5 | 334.1 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 625.0 | 231.8 | 2.70× faster |
| integer mod | 1,024 elements, int64 | 1,831.5 | 679.1 | 2.70× faster |
| arange | 3 elements | 258.7 | 95.9 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.6 | 232.4 | 2.70× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,210.1 | 1,928.8 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 722.8 | 267.6 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 750.6 | 277.2 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.3 | 231.6 | 2.71× faster |
| sqrt | 3 elements | 224.0 | 82.7 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 707.7 | 261.1 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,749.9 | 4,334.0 | 2.71× faster |
| 3D vector absolute value | pre-existing rows | 232.9 | 85.9 | 2.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 631.5 | 232.7 | 2.71× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 1,885.4 | 694.6 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.0 | 210.0 | 2.71× faster |
| absolute | 3 elements | 233.0 | 85.8 | 2.72× faster |
| Output reuse: square | 8 × 3, float64 | 208.0 | 76.6 | 2.72× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.6 | 143.7 | 2.72× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,183.8 | 34,654.0 | 2.72× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,102.3 | 34,616.1 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 596.0 | 219.2 | 2.72× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,578.1 | 13,453.3 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.6 | 233.4 | 2.72× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,610.0 | 13,457.3 | 2.72× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,028.0 | 1,112.8 | 2.72× faster |
| 2D vector absolute value | pre-existing rows | 233.2 | 85.6 | 2.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,958.5 | 718.8 | 2.72× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,627.2 | 1,329.8 | 2.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 593.7 | 217.6 | 2.73× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,812.0 | 3,228.4 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 746.3 | 273.1 | 2.73× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 596.2 | 218.1 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.6 | 231.8 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.8 | 232.1 | 2.73× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,828.2 | 668.2 | 2.74× faster |
| Arguments: diag offset | 512 × 3, float64 | 604.1 | 220.8 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 631.5 | 230.8 | 2.74× faster |
| column stack | 3 elements | 1,064.6 | 388.7 | 2.74× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,844.7 | 2,863.6 | 2.74× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,776.5 | 2,837.2 | 2.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,632.5 | 595.5 | 2.74× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,855.6 | 8,331.9 | 2.74× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 707.1 | 257.7 | 2.74× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 631.5 | 230.1 | 2.74× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 551.6 | 200.8 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.8 | 231.1 | 2.75× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,785.1 | 649.9 | 2.75× faster |
| abs | 3 elements | 233.6 | 85.0 | 2.75× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,789.5 | 649.9 | 2.75× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,581.1 | 937.1 | 2.75× faster |
| fabs | 3 elements | 241.9 | 87.8 | 2.75× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,676.2 | 971.5 | 2.75× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,841.9 | 8,290.2 | 2.76× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,912.9 | 2,871.2 | 2.76× faster |
| Arguments: diag offset | 8 × 3, float64 | 578.9 | 210.0 | 2.76× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,874.8 | 1,404.5 | 2.76× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,577.5 | 934.2 | 2.76× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,781.2 | 2,093.8 | 2.76× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 588.9 | 213.2 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.1 | 209.6 | 2.76× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,659.4 | 962.0 | 2.76× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,687.9 | 972.2 | 2.76× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 166.0 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,012.9 | 727.9 | 2.77× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,962.1 | 2,878.8 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.3 | 208.7 | 2.77× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,545.8 | 558.3 | 2.77× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 640.0 | 231.1 | 2.77× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,663.0 | 961.3 | 2.77× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 463,783.4 | 167,358.4 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 588.9 | 212.4 | 2.77× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 603.5 | 217.6 | 2.77× faster |
| Arguments: sort axis | 8 × 3, float64 | 769.3 | 277.1 | 2.78× faster |
| Arguments: reshape copy | 8 × 3, float64 | 674.0 | 242.5 | 2.78× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 608.3 | 218.9 | 2.78× faster |
| trunc | 3 elements | 246.5 | 88.6 | 2.78× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 464,241.6 | 166,783.2 | 2.78× faster |
| Arguments: eye dtype | 8 × 3, int64 | 695.8 | 249.8 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,383.5 | 1,213.5 | 2.79× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,040.5 | 730.8 | 2.79× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 616.7 | 220.9 | 2.79× faster |
| negative | 3 elements | 232.2 | 83.2 | 2.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 237.4 | 85.0 | 2.79× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 612.0 | 219.1 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 265.3 | 95.0 | 2.79× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 660.4 | 236.3 | 2.80× faster |
| operator.floordiv | 3 elements | 269.2 | 96.2 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,965.7 | 702.3 | 2.80× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.6 | 2.80× faster |
| Output reuse: floor | 8 × 3, float64 | 209.2 | 74.6 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 208.0 | 2.80× faster |
| flip | 3 elements | 271.1 | 96.7 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,489.4 | 887.4 | 2.81× faster |
| nonzero | 3 elements | 342.0 | 121.9 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,491.5 | 887.7 | 2.81× faster |
| Output reuse: right shift | 512 × 3, int64 | 593.5 | 211.5 | 2.81× faster |
| flip | 1,024 elements | 271.7 | 96.8 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,490.6 | 886.7 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,494.8 | 888.2 | 2.81× faster |
| 3D vector component-wise division | pre-existing rows | 263.5 | 93.8 | 2.81× faster |
| Output reuse: concatenate | 8 × 3, float64 | 528.1 | 187.9 | 2.81× faster |
| fmin | 3 elements | 277.4 | 98.6 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,493.2 | 886.4 | 2.81× faster |
| ix | 1,024 elements | 1,290.4 | 458.3 | 2.82× faster |
| Arguments: tobytes order | 512 × 3, float64 | 891.7 | 316.6 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 586.7 | 208.3 | 2.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.3 | 222.7 | 2.82× faster |
| Output reuse: negative | 8 × 3, float64 | 210.3 | 74.6 | 2.82× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 586.6 | 208.0 | 2.82× faster |
| Output reuse: abs | 8 × 3, float64 | 210.4 | 74.6 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 594.7 | 210.5 | 2.82× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,738.1 | 1,322.9 | 2.83× faster |
| Output reuse: rint | 8 × 3, float64 | 202.6 | 71.7 | 2.83× faster |
| integer pow | 1,024 elements, int64 | 1,813.6 | 641.4 | 2.83× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,198.8 | 81,045.9 | 2.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,375.0 | 3,667.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 626.3 | 221.4 | 2.83× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 868.4 | 306.9 | 2.83× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,048.1 | 80,914.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 583.3 | 206.1 | 2.83× faster |
| integer power | 1,024 elements, int64 | 1,814.2 | 640.7 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 588.2 | 207.7 | 2.83× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 249.9 | 2.83× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,329.2 | 6,818.3 | 2.83× faster |
| in-place multiply | 1,024 elements | 709.0 | 250.0 | 2.84× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 592.9 | 209.1 | 2.84× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,330.2 | 6,812.3 | 2.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,392.6 | 1,195.5 | 2.84× faster |
| Output reuse: ceil | 8 × 3, float64 | 209.9 | 74.0 | 2.84× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 595.8 | 209.5 | 2.84× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,747.1 | 1,316.0 | 2.85× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 703.3 | 246.9 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 734.4 | 257.7 | 2.85× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 701.5 | 246.1 | 2.85× faster |
| diagonal | 1 × 3 | 404.3 | 141.7 | 2.85× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 590.6 | 206.9 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 712.9 | 249.7 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 735.4 | 257.3 | 2.86× faster |
| diagonal | 32 × 32 | 407.0 | 142.3 | 2.86× faster |
| around.decimals | 3 elements | 1,443.5 | 504.7 | 2.86× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,156.5 | 403.1 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 708.7 | 246.7 | 2.87× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 690.9 | 240.6 | 2.87× faster |
| positive | 3 elements | 231.2 | 80.5 | 2.87× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,608.6 | 2,996.8 | 2.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,416.0 | 3,624.9 | 2.87× faster |
| squeeze | 1 × 3 | 199.2 | 69.3 | 2.88× faster |
| logical not | 3 elements | 232.6 | 80.8 | 2.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,738.6 | 951.2 | 2.88× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,053.7 | 3,491.3 | 2.88× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,058.4 | 3,492.2 | 2.88× faster |
| fmax | 3 elements | 276.7 | 96.0 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,083.0 | 3,500.0 | 2.88× faster |
| integer positive | 3 elements, int64 | 230.8 | 80.1 | 2.88× faster |
| Arguments: interp boundaries | 8 elements | 915.7 | 317.8 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,333.0 | 4,625.1 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 757.8 | 262.7 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,772.3 | 960.9 | 2.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 718.8 | 249.0 | 2.89× faster |
| Array method: astype | 1,024 elements | 654.4 | 226.6 | 2.89× faster |
| Output reuse: positive | 8 × 3, float64 | 214.3 | 74.2 | 2.89× faster |
| column stack | 1,024 elements | 1,848.9 | 639.6 | 2.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 689.5 | 238.4 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,375.0 | 4,624.9 | 2.89× faster |
| bool | scalar 3 | 164.5 | 56.9 | 2.89× faster |
| Array method: sum | 1,024 elements | 574.8 | 198.7 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,291.5 | 792.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,290.9 | 791.0 | 2.90× faster |
| Output reuse: maximum | 512 × 3, float64 | 919.6 | 317.1 | 2.90× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,036.6 | 357.4 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,996.1 | 687.8 | 2.90× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 436.5 | 150.4 | 2.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 723.8 | 249.0 | 2.91× faster |
| Output reuse: minimum | 512 × 3, float64 | 919.3 | 316.1 | 2.91× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,040.5 | 357.7 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,434.2 | 1,179.8 | 2.91× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 688.1 | 236.3 | 2.91× faster |
| round.decimals | 3 elements | 1,462.1 | 502.0 | 2.91× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,875.6 | 1,330.5 | 2.91× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 240.6 | 82.6 | 2.91× faster |
| bool | scalar 1,024 | 164.2 | 56.4 | 2.91× faster |
| broadcast arrays | 1,024 elements | 747.7 | 256.6 | 2.91× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,771.2 | 607.5 | 2.92× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 948.0 | 325.0 | 2.92× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 361,266.6 | 123,841.6 | 2.92× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,552.5 | 2,930.1 | 2.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,370.8 | 1,154.6 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,020.5 | 4,458.0 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 714.5 | 244.6 | 2.92× faster |
| broadcast arrays | 3 elements | 755.6 | 258.4 | 2.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,125.5 | 3,458.0 | 2.93× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,997.7 | 1,705.8 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,596.7 | 885.7 | 2.93× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,890.9 | 3,714.6 | 2.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,294.6 | 782.6 | 2.93× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,782.2 | 607.5 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,595.7 | 884.1 | 2.94× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,573.0 | 2,918.5 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,598.6 | 884.4 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.6 | 884.8 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.3 | 884.6 | 2.94× faster |
| diag | 3 elements | 650.7 | 221.4 | 2.94× faster |
| true divide | 3 elements | 245.7 | 83.6 | 2.94× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,626.4 | 2,932.8 | 2.94× faster |
| floor | 3 elements | 230.0 | 78.2 | 2.94× faster |
| logical xor | 3 elements | 254.4 | 86.4 | 2.94× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 742.8 | 252.3 | 2.94× faster |
| logical and: int64 / float scalar | 576 elements | 1,016.7 | 345.2 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.2 | 233.1 | 2.95× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,625.7 | 890.4 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| Output reuse: clip | 512 × 3, float64 | 2,161.4 | 732.3 | 2.95× faster |
| logical and: int64 / float scalar first | 576 elements | 1,019.7 | 345.1 | 2.95× faster |
| Output reuse: vecdot | 8 × 3, float64 | 539.0 | 182.4 | 2.95× faster |
| integer operator.negative | 3 elements, int64 | 239.7 | 81.1 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,062.5 | 4,417.0 | 2.96× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,107.8 | 712.6 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.7 | 229.0 | 2.96× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.7 | 228.8 | 2.96× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,803.5 | 5,671.9 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,046.6 | 2,715.2 | 2.96× faster |
| ix | 3 elements | 1,298.9 | 438.2 | 2.96× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,803.8 | 5,668.2 | 2.96× faster |
| integer operator.invert | 3 elements, int64 | 239.7 | 80.8 | 2.97× faster |
| random.uniform | 1,024 elements | 5,116.6 | 1,724.3 | 2.97× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,648.4 | 891.8 | 2.97× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 765.3 | 257.5 | 2.97× faster |
| fliplr | 3 elements | 236.0 | 79.4 | 2.97× faster |
| fliplr | 1,024 elements | 236.0 | 79.4 | 2.97× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,381,325.0 | 464,275.0 | 2.98× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,381,541.6 | 464,291.6 | 2.98× faster |
| logical or | 3 elements | 256.6 | 86.2 | 2.98× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,670.3 | 896.9 | 2.98× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,666.7 | 895.5 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,279.6 | 765.3 | 2.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,937.6 | 3,000.0 | 2.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,386.4 | 1,136.4 | 2.98× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,235,950.0 | 414,725.0 | 2.98× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,235,941.6 | 414,683.4 | 2.98× faster |
| divide | 3 elements | 248.5 | 83.3 | 2.98× faster |
| dot | 1,024 elements | 505.8 | 169.7 | 2.98× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,013.1 | 1,680.6 | 2.98× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 626.6 | 209.9 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.5 | 230.3 | 2.99× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,958.0 | 3,000.0 | 2.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,842.4 | 951.2 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 688.6 | 230.3 | 2.99× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,779,750.0 | 929,441.6 | 2.99× faster |
| multiply | 3 elements | 253.3 | 84.7 | 2.99× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,781,908.4 | 929,500.0 | 2.99× faster |
| subtract | 3 elements | 253.2 | 84.5 | 2.99× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.9 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 694.0 | 231.4 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,834.0 | 3.00× faster |
| add | 3 elements | 255.6 | 85.2 | 3.00× faster |
| in-place true divide | 1,024 elements | 750.1 | 250.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.1 | 749.9 | 3.00× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,292.7 | 1,097.1 | 3.00× faster |
| matmul | 1,024 elements | 661.1 | 220.2 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 727.9 | 242.3 | 3.00× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 617.0 | 205.4 | 3.00× faster |
| in-place subtract | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| ceil | 3 elements | 229.2 | 76.2 | 3.01× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 608.2 | 202.1 | 3.01× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 499.9 | 166.0 | 3.01× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,658.3 | 3,206.0 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 688.6 | 228.5 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 694.7 | 230.5 | 3.01× faster |
| determinant | 32 × 32 | 4,824.4 | 1,599.3 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 701.2 | 232.4 | 3.02× faster |
| linalg.det | 32 × 32 | 4,826.8 | 1,599.5 | 3.02× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 460.6 | 152.5 | 3.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,202.3 | 728.8 | 3.02× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 5,010.2 | 1,656.4 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 240.3 | 79.4 | 3.03× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 460.9 | 152.3 | 3.03× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 698.4 | 230.8 | 3.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,270.5 | 750.1 | 3.03× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,583.5 | 2,834.0 | 3.03× faster |
| Output reuse: logical not | 8 × 3, float64 | 214.6 | 70.5 | 3.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 792.0 | 3.05× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 731.8 | 239.8 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 792.0 | 3.05× faster |
| Arguments: ones like shape | 512 × 3, float64 | 966.7 | 316.7 | 3.05× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,010.7 | 1,638.7 | 3.06× faster |
| arange: float dtype | 576 elements | 480.2 | 157.0 | 3.06× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,867.2 | 4,859.3 | 3.06× faster |
| Output reuse: sign | 8 × 3, float64 | 217.1 | 70.9 | 3.06× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,347.3 | 1,420.4 | 3.06× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,204.3 | 719.1 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,204.8 | 718.9 | 3.07× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,955.8 | 963.5 | 3.07× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 42,805.3 | 13,930.7 | 3.07× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 701.5 | 228.2 | 3.07× faster |
| Arguments: searchsorted right | 512 elements | 673.0 | 218.8 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,842.1 | 922.5 | 3.08× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,417.5 | 1,107.8 | 3.08× faster |
| integer power | 3 elements, int64 | 251.6 | 81.5 | 3.09× faster |
| floor divide | 3 elements | 265.1 | 85.9 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,848.6 | 922.5 | 3.09× faster |
| integer pow | 3 elements, int64 | 251.7 | 81.5 | 3.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,625.1 | 2,792.0 | 3.09× faster |
| hypot | 1,024 elements | 2,273.0 | 735.7 | 3.09× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,541.0 | 1,792.0 | 3.09× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,108.2 | 681.8 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,084.0 | 4,229.5 | 3.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 46,783.7 | 15,101.3 | 3.10× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 46,775.6 | 15,091.7 | 3.10× faster |
| in-place bitwise or | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 792.0 | 3.10× faster |
| in-place add | 1,024 elements | 645.5 | 207.9 | 3.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.9 | 792.0 | 3.10× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 22,074.5 | 7,107.5 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,396.0 | 4,312.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 791.0 | 3.11× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,772.0 | 569.9 | 3.11× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,267.5 | 1,050.4 | 3.11× faster |
| diff | 1,024 elements | 1,355.3 | 435.4 | 3.11× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,646.9 | 849.4 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 720.5 | 230.8 | 3.12× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 782.8 | 250.6 | 3.12× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,763.9 | 564.5 | 3.12× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,189.8 | 7,097.4 | 3.13× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,653.5 | 848.7 | 3.13× faster |
| integer add | 3 elements, int64 | 251.4 | 80.4 | 3.13× faster |
| Arguments: ones dtype | 512 × 3, int64 | 835.4 | 266.6 | 3.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 226.6 | 72.2 | 3.14× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,073.4 | 2,252.1 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,354.5 | 4,250.0 | 3.14× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,627.9 | 834.1 | 3.15× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 4,181.7 | 1,326.5 | 3.15× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,819.3 | 6,916.7 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,146.0 | 4,167.0 | 3.15× faster |
| Output reuse: amax | 512 × 3, float64 | 6,576.5 | 2,083.9 | 3.16× faster |
| distance | 1,024 elements | 1,294.7 | 410.2 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 756.3 | 239.6 | 3.16× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,624.3 | 831.1 | 3.16× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,546.9 | 806.3 | 3.16× faster |
| integer less | 3 elements, int64 | 252.4 | 79.9 | 3.16× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,546.9 | 805.7 | 3.16× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 308.4 | 3.16× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 791.5 | 250.0 | 3.17× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,927.1 | 1,871.7 | 3.17× faster |
| random.rand | 3 elements | 357.4 | 112.8 | 3.17× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 792.0 | 249.9 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,812.5 | 4,041.5 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,112.5 | 1,926.9 | 3.17× faster |
| eye | 32 × 32 | 984.5 | 310.2 | 3.17× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.8 | 297.9 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,548.3 | 802.7 | 3.17× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,444.4 | 1,398.1 | 3.18× faster |
| 2D vector unary plus | pre-existing rows | 241.6 | 76.0 | 3.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,553.2 | 803.1 | 3.18× faster |
| integer operator.positive | 3 elements, int64 | 241.9 | 76.1 | 3.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 734.2 | 230.8 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,000.0 | 4,083.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,000.0 | 4,083.0 | 3.18× faster |
| 3D vector unary plus | pre-existing rows | 243.4 | 76.4 | 3.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,479.5 | 3,604.5 | 3.18× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,412.5 | 2,327.0 | 3.19× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 280,058.4 | 87,883.2 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,750.0 | 4,000.0 | 3.19× faster |
| integer less equal | 3 elements, int64 | 253.5 | 79.5 | 3.19× faster |
| integer greater | 3 elements, int64 | 254.2 | 79.7 | 3.19× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,767.8 | 554.4 | 3.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,520.5 | 1,417.0 | 3.19× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,815.9 | 569.2 | 3.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,437.5 | 3,583.0 | 3.19× faster |
| integer not equal | 3 elements, int64 | 253.1 | 79.3 | 3.19× faster |
| inner | 1,024 elements | 615.3 | 192.6 | 3.19× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 985.4 | 308.3 | 3.20× faster |
| integer equal | 3 elements, int64 | 253.2 | 79.2 | 3.20× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,196.2 | 1,312.5 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,317.7 | 724.6 | 3.20× faster |
| integer greater equal | 3 elements, int64 | 254.5 | 79.5 | 3.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.5 | 3,541.5 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| frombuffer.offset | 3 elements | 331.6 | 103.5 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 330.6 | 103.2 | 3.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,802.1 | 562.5 | 3.20× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 42,805.3 | 13,361.3 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 732.1 | 228.5 | 3.20× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,815.7 | 566.7 | 3.20× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 849,458.4 | 264,758.4 | 3.21× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 10,873.6 | 3,387.7 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,542.0 | 792.0 | 3.21× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,856.3 | 3,382.1 | 3.21× faster |
| sort | 3 elements, non-monotonic | 529.7 | 165.0 | 3.21× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 850,416.6 | 264,900.0 | 3.21× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 173,025.0 | 53,841.6 | 3.21× faster |
| bitwise xor | 3 elements | 252.5 | 78.5 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,008.8 | 2,800.8 | 3.22× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,774.1 | 551.2 | 3.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,562.5 | 1,417.0 | 3.22× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,704.1 | 529.1 | 3.22× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,802.5 | 870.0 | 3.22× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 749.9 | 3.22× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,074.6 | 33,537.9 | 3.22× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,158.2 | 33,563.1 | 3.22× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,286.5 | 1,329.9 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 917.0 | 3.23× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,284.7 | 1,328.1 | 3.23× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,645.0 | 7,637.9 | 3.23× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 24,654.2 | 7,640.0 | 3.23× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,554.0 | 791.0 | 3.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,437.5 | 3,542.0 | 3.23× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,305.6 | 1,333.3 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 916.1 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.5 | 916.0 | 3.23× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 609.8 | 188.8 | 3.23× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,293.4 | 1,328.1 | 3.23× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,937.5 | 3,381.8 | 3.23× faster |
| less | 3 elements | 258.4 | 79.9 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,066.7 | 2,802.6 | 3.24× faster |
| Arguments: unique equal nan | 512 elements | 7,535.4 | 2,329.1 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,050.3 | 33,396.5 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,935.8 | 33,357.3 | 3.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,678.9 | 827.8 | 3.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,456.3 | 1,066.7 | 3.24× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,715,441.8 | 529,125.0 | 3.24× faster |
| copy | 3 elements | 281.4 | 86.8 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,684.4 | 827.1 | 3.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,686.2 | 827.3 | 3.25× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,725.0 | 531.2 | 3.25× faster |
| greater | 3 elements | 259.6 | 79.9 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,691.1 | 827.8 | 3.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 356.3 | 109.6 | 3.25× faster |
| positive | 1,024 elements | 627.1 | 192.9 | 3.25× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,720,283.4 | 529,050.0 | 3.25× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 21,344.2 | 6,559.4 | 3.25× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,508.3 | 2,000.0 | 3.25× faster |
| array | 1,024 elements | 20,040.6 | 6,155.8 | 3.26× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,328.8 | 6,550.7 | 3.26× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 602.0 | 184.8 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 13,842.5 | 4,247.7 | 3.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,691.4 | 825.8 | 3.26× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 11,033.5 | 3,384.3 | 3.26× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 307,925.0 | 94,400.0 | 3.26× faster |
| greater equal | 3 elements | 259.8 | 79.6 | 3.26× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,381.9 | 6,553.2 | 3.26× faster |
| equal | 3 elements | 259.1 | 79.4 | 3.26× faster |
| squared length | 1,024 elements | 518.5 | 158.8 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 739.7 | 226.6 | 3.27× faster |
| not equal | 3 elements | 259.0 | 79.3 | 3.27× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,100.7 | 1,255.2 | 3.27× faster |
| less equal | 3 elements | 258.9 | 79.2 | 3.27× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,825.0 | 558.4 | 3.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 388.3 | 118.8 | 3.27× faster |
| cumprod | 1,024 elements | 4,473.0 | 1,368.3 | 3.27× faster |
| bitwise or | 3 elements | 256.6 | 78.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 917.0 | 3.27× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 307,733.4 | 94,050.0 | 3.27× faster |
| integer multiply | 3 elements, int64 | 255.5 | 78.0 | 3.28× faster |
| bitwise and | 3 elements | 258.2 | 78.8 | 3.28× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,805.7 | 6,652.7 | 3.28× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,904.0 | 1,800.6 | 3.28× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 21,517.2 | 6,562.1 | 3.28× faster |
| Arguments: argsort axis | 8 × 3, float64 | 917.7 | 279.7 | 3.28× faster |
| logical and | 1,024 elements | 1,049.6 | 319.8 | 3.28× faster |
| stack | 1,024 elements | 1,567.8 | 477.5 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,722.2 | 828.1 | 3.29× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,206.6 | 1,279.5 | 3.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 588.9 | 179.0 | 3.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,791.9 | 3,584.1 | 3.29× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,107.7 | 1,248.2 | 3.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,723.6 | 827.5 | 3.29× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,368.2 | 3,451.3 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,694.7 | 817.9 | 3.29× faster |
| Arguments: full dtype | 8 × 3, int64 | 610.1 | 185.0 | 3.30× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,569.0 | 475.4 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,167.0 | 958.5 | 3.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,708.0 | 3,542.1 | 3.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,167.0 | 958.0 | 3.31× faster |
| 3D vector negation | pre-existing rows | 246.0 | 74.3 | 3.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,729.5 | 3,541.5 | 3.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,168.3 | 654.0 | 3.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,749.9 | 3,542.1 | 3.32× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 384.4 | 115.9 | 3.32× faster |
| vecdot | 1,024 elements | 620.1 | 186.9 | 3.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,834.0 | 1,755.0 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,843.6 | 2,659.3 | 3.33× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,467.2 | 81,020.4 | 3.33× faster |
| right shift | 3 elements | 253.4 | 76.1 | 3.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,471.8 | 80,923.1 | 3.33× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 16,507.6 | 4,954.5 | 3.33× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,863.6 | 2,658.7 | 3.33× faster |
| fmin.different | 3 elements | 258.7 | 77.6 | 3.33× faster |
| 2D vector negation | pre-existing rows | 245.9 | 73.7 | 3.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,832.1 | 1,748.1 | 3.34× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,240.7 | 971.3 | 3.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 395.7 | 118.5 | 3.34× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,104.1 | 330.4 | 3.34× faster |
| Output reuse: invert | 8 × 3, int64 | 204.8 | 61.3 | 3.34× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 957.2 | 286.3 | 3.34× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 16,507.6 | 4,935.6 | 3.34× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,085.3 | 10,190.8 | 3.34× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,891.6 | 2,656.1 | 3.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,893.9 | 2,656.3 | 3.35× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,451.4 | 1,328.6 | 3.35× faster |
| remainder | 3 elements | 265.6 | 79.3 | 3.35× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 173,583.4 | 51,791.6 | 3.35× faster |
| Output reuse: round | 512 × 3, float64 | 751.5 | 224.2 | 3.35× faster |
| 3D vector subtraction | pre-existing rows | 268.1 | 79.9 | 3.35× faster |
| Output reuse: fmin | 8 × 3, float64 | 356.5 | 106.1 | 3.36× faster |
| rollaxis | 16 × 64 | 396.8 | 118.1 | 3.36× faster |
| count nonzero | 1,024 elements | 514.4 | 153.1 | 3.36× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 16,666.6 | 4,958.4 | 3.36× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 361,500.3 | 107,537.5 | 3.36× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 16,670.5 | 4,958.3 | 3.36× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 16,647.7 | 4,950.7 | 3.36× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 361,479.0 | 107,419.0 | 3.37× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,825.4 | 1,731.0 | 3.37× faster |
| mod | 3 elements | 265.9 | 79.0 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,379.6 | 409.9 | 3.37× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,761.9 | 523.4 | 3.37× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 16,666.7 | 4,950.7 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,380.6 | 410.0 | 3.37× faster |
| integer subtract | 3 elements, int64 | 258.3 | 76.5 | 3.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,401.6 | 1,600.3 | 3.38× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 57,483.2 | 17,016.6 | 3.38× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,220.6 | 8,646.3 | 3.38× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,513.9 | 447.9 | 3.38× faster |
| Output reuse: divide | 8 × 3, float64 | 344.7 | 102.0 | 3.38× faster |
| operator.matmul | 1,024 elements | 663.7 | 196.4 | 3.38× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,251.0 | 8,647.3 | 3.38× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,515.6 | 447.9 | 3.38× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,075.3 | 2,090.8 | 3.38× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,846.3 | 1,725.3 | 3.39× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 562.7 | 166.0 | 3.39× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,045.9 | 308.3 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 958.0 | 3.39× faster |
| Output reuse: signbit | 8 × 3, float64 | 204.3 | 60.2 | 3.39× faster |
| left shift | 3 elements | 256.5 | 75.6 | 3.39× faster |
| vstack | 3 elements | 1,157.0 | 340.6 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 701.0 | 206.4 | 3.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,949.9 | 572.9 | 3.40× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 7,360.5 | 2,162.5 | 3.40× faster |
| hstack | 1,024 elements | 1,162.8 | 341.5 | 3.40× faster |
| 2D vector subtraction | pre-existing rows | 267.0 | 78.3 | 3.41× faster |
| Array method: max | 3 elements | 378.9 | 111.1 | 3.41× faster |
| 3D vector component-wise multiplication | pre-existing rows | 272.9 | 79.9 | 3.41× faster |
| flatnonzero | 3 elements | 588.5 | 172.1 | 3.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 747.4 | 218.4 | 3.42× faster |
| eye | 2 × 2 | 677.2 | 197.9 | 3.42× faster |
| Output reuse: isnan | 8 × 3, float64 | 211.0 | 61.7 | 3.42× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,767.1 | 516.1 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.43× faster |
| logical not | 1,024 elements | 628.8 | 183.5 | 3.43× faster |
| Output reuse: positive | 512 × 3, float64 | 746.9 | 217.7 | 3.43× faster |
| Output reuse: isinf | 8 × 3, float64 | 211.1 | 61.5 | 3.44× faster |
| rollaxis | 1 × 3 | 397.3 | 115.6 | 3.44× faster |
| integer operator.less | 3 elements, int64 | 268.2 | 78.0 | 3.44× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,446.8 | 420.9 | 3.44× faster |
| not equal | 1,024 elements | 660.7 | 192.2 | 3.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 585.3 | 170.3 | 3.44× faster |
| less equal | 1,024 elements | 661.1 | 192.3 | 3.44× faster |
| intp | scalar 3 | 189.9 | 55.2 | 3.44× faster |
| Arguments: bincount minlength | 512 elements | 975.0 | 283.3 | 3.44× faster |
| less | 1,024 elements | 661.2 | 191.9 | 3.45× faster |
| greater equal | 1,024 elements | 664.6 | 192.9 | 3.45× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 314,016.8 | 91,125.0 | 3.45× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 1,250.0 | 3.45× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 315,075.0 | 91,325.0 | 3.45× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,276.5 | 1,818.2 | 3.45× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,340.3 | 3,284.7 | 3.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,177.2 | 919.6 | 3.46× faster |
| greater | 1,024 elements | 664.5 | 192.3 | 3.46× faster |
| integer operator.less equal | 3 elements, int64 | 269.1 | 77.8 | 3.46× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,773.7 | 512.9 | 3.46× faster |
| Array method: min | 3 elements | 380.1 | 109.9 | 3.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,180.8 | 919.6 | 3.46× faster |
| integer operator.equal | 3 elements, int64 | 267.9 | 77.4 | 3.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,125.0 | 3,792.0 | 3.46× faster |
| 3D vector addition | pre-existing rows | 274.0 | 79.1 | 3.46× faster |
| integer operator.not equal | 3 elements, int64 | 268.1 | 77.4 | 3.46× faster |
| equal | 1,024 elements | 664.8 | 191.9 | 3.46× faster |
| int64 | scalar 1,024 | 192.8 | 55.6 | 3.47× faster |
| full | 1,024 elements | 650.6 | 187.6 | 3.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,233.4 | 643.7 | 3.47× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,110.5 | 1,473.0 | 3.47× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,629.0 | 1,045.7 | 3.47× faster |
| int64 | scalar 3 | 192.7 | 55.5 | 3.47× faster |
| Output reuse: isfinite | 8 × 3, float64 | 211.6 | 60.9 | 3.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,166.5 | 3,792.0 | 3.47× faster |
| intp | scalar 1,024 | 192.2 | 55.3 | 3.47× faster |
| integer operator.greater equal | 3 elements, int64 | 269.0 | 77.4 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,083.0 | 1,750.1 | 3.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,960.9 | 564.1 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,768.1 | 2,809.6 | 3.48× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 20,150.0 | 5,791.8 | 3.48× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,533.3 | 2,163.7 | 3.48× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.4 | 77.9 | 3.48× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,564.6 | 735.7 | 3.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,691.9 | 2,492.1 | 3.49× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 16,450.7 | 4,715.9 | 3.49× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 28,020.9 | 8,031.2 | 3.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,479.1 | 39,113.2 | 3.49× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,797.1 | 515.0 | 3.49× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 16,420.5 | 4,704.5 | 3.49× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,361.8 | 38,999.6 | 3.50× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 875.0 | 250.1 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 249.9 | 3.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,177.1 | 620.8 | 3.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,957.4 | 557.8 | 3.51× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,573.5 | 1,018.1 | 3.51× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,901.0 | 7,947.9 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,146.0 | 1,750.1 | 3.51× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,716.8 | 488.6 | 3.51× faster |
| Array method: prod | 3 elements | 455.4 | 129.5 | 3.52× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,937.5 | 7,937.5 | 3.52× faster |
| integer operator.greater | 3 elements, int64 | 271.3 | 77.1 | 3.52× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,811.7 | 514.6 | 3.52× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 28,005.1 | 7,953.1 | 3.52× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,810.0 | 513.8 | 3.52× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,284.8 | 932.3 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,166.5 | 1,750.0 | 3.52× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,812.5 | 514.2 | 3.53× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,815.0 | 514.6 | 3.53× faster |
| Output reuse: subtract | 8 × 3, float64 | 351.5 | 99.6 | 3.53× faster |
| 2D vector addition | pre-existing rows | 272.3 | 77.1 | 3.53× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,261.4 | 1,772.7 | 3.53× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,815.0 | 513.8 | 3.53× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,976.6 | 842.4 | 3.53× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,401.7 | 1,528.1 | 3.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 575.5 | 162.8 | 3.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,833.5 | 3,625.1 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,525.6 | 712.9 | 3.54× faster |
| Output reuse: multiply | 8 × 3, float64 | 351.5 | 99.2 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.1 | 916.9 | 3.54× faster |
| arange: float stop | 10,000 elements | 3,554.9 | 1,002.2 | 3.55× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,173.0 | 612.5 | 3.55× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,029.3 | 1,135.4 | 3.55× faster |
| integer operator.add | 3 elements, int64 | 269.1 | 75.7 | 3.55× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,767.5 | 496.6 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,084.0 | 1,709.0 | 3.56× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,940.9 | 826.0 | 3.56× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,650.6 | 743.4 | 3.57× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,654.2 | 744.2 | 3.57× faster |
| Array protocol: iter | 3 int64 elements | 427.5 | 119.8 | 3.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,971.8 | 832.7 | 3.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,492.4 | 697.3 | 3.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,952.3 | 825.8 | 3.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,954.1 | 826.3 | 3.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,954.8 | 826.5 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,952.5 | 825.9 | 3.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,812.5 | 3,583.0 | 3.58× faster |
| diff | 3 elements | 1,160.5 | 324.5 | 3.58× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,761.7 | 492.5 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,812.5 | 1,624.9 | 3.58× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,903.3 | 26,238.3 | 3.58× faster |
| Array method: prod | 1,024 elements | 1,772.2 | 495.1 | 3.58× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,049.3 | 26,274.8 | 3.58× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,331.6 | 1,210.1 | 3.58× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,947.6 | 26,245.2 | 3.58× faster |
| where | 1,024 elements | 1,046.3 | 292.2 | 3.58× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,987.4 | 26,240.0 | 3.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,958.8 | 826.0 | 3.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.9 | 250.0 | 3.58× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,158.9 | 26,252.7 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,582.2 | 719.9 | 3.59× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,359.4 | 1,215.2 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.1 | 720.4 | 3.59× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.1 | 209.0 | 3.59× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,028.2 | 26,189.4 | 3.59× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,364.6 | 1,215.2 | 3.59× faster |
| operator.right shift | 3 elements | 268.1 | 74.6 | 3.59× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,811.9 | 1,338.1 | 3.60× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,512.5 | 420.4 | 3.60× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,882.3 | 4,411.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 598.0 | 166.0 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,161.3 | 599.9 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,708.5 | 1,584.0 | 3.60× faster |
| trace | 32 × 32 | 692.8 | 192.2 | 3.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 750.1 | 208.0 | 3.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,968.3 | 545.9 | 3.61× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,905.0 | 4,411.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,458.0 | 1,791.0 | 3.61× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,020.0 | 837.2 | 3.61× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,366.3 | 1,210.1 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 542.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 598.6 | 165.7 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 542.0 | 3.61× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,520.5 | 1,250.1 | 3.62× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 27,661.4 | 7,640.6 | 3.62× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,508.7 | 416.7 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,812.6 | 1,604.4 | 3.62× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 61,775.0 | 17,025.0 | 3.63× faster |
| Output reuse: add | 8 × 3, float64 | 351.3 | 96.8 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,750.0 | 1,583.5 | 3.63× faster |
| integer operator.multiply | 3 elements, int64 | 270.5 | 74.5 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,583.0 | 3.63× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,506.7 | 414.6 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,429.9 | 942.9 | 3.64× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,503.5 | 413.2 | 3.64× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,506.7 | 413.8 | 3.64× faster |
| logical xor | 1,024 elements | 962.9 | 264.4 | 3.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,885.4 | 6,550.0 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,438.5 | 942.7 | 3.65× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,158.9 | 591.1 | 3.65× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,511.3 | 413.7 | 3.65× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,644.9 | 997.4 | 3.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 588.1 | 160.8 | 3.66× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,159.8 | 590.5 | 3.66× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.9 | 258.4 | 3.66× faster |
| Arguments: index tuple | 8 × 3, float64 | 926.5 | 253.0 | 3.66× faster |
| operator.xor | 3 elements | 272.7 | 74.4 | 3.66× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.1 | 249.9 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 500.0 | 3.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,910.4 | 6,518.8 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 27,651.1 | 7,536.5 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,354.5 | 1,458.0 | 3.67× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 3,858.3 | 1,049.0 | 3.68× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 3,868.1 | 1,050.4 | 3.68× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.9 | 304.2 | 3.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,833.0 | 1,583.0 | 3.68× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 770.6 | 209.1 | 3.69× faster |
| full like | 1,024 elements | 758.1 | 205.6 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,687.5 | 1,542.0 | 3.69× faster |
| operator.left shift | 3 elements | 273.0 | 74.0 | 3.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,356.8 | 1,179.0 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,605.5 | 2,322.6 | 3.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,621.3 | 2,322.6 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,499.9 | 1,750.1 | 3.71× faster |
| integer operator.bitwise and | 3 elements, int64 | 276.3 | 74.4 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,437.5 | 1,729.5 | 3.72× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 21,558.4 | 5,791.6 | 3.72× faster |
| identity | 32 × 32 | 1,222.0 | 327.6 | 3.73× faster |
| Output reuse: trunc | 8 × 3, float64 | 209.2 | 56.0 | 3.73× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,696.7 | 990.4 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,333.0 | 625.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.0 | 1,562.5 | 3.73× faster |
| integer operator.bitwise or | 3 elements, int64 | 276.8 | 74.1 | 3.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 792.0 | 3.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 792.0 | 3.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,523.6 | 2,816.1 | 3.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,439.5 | 6,537.5 | 3.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,709.0 | 724.0 | 3.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,184.2 | 583.7 | 3.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 812.5 | 3.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,710.0 | 723.8 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,459.0 | 1,458.0 | 3.74× faster |
| Array method: any | 3 elements | 719.1 | 192.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,557.8 | 949.5 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.4 | 693.7 | 3.75× faster |
| ones | 1,024 elements | 698.2 | 186.2 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| count nonzero | 128 values, packed bool | 155.5 | 41.5 | 3.75× faster |
| integer operator.subtract | 3 elements, int64 | 273.0 | 72.7 | 3.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,516.7 | 6,516.7 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,437.5 | 1,708.0 | 3.77× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,866.7 | 1,556.6 | 3.77× faster |
| in-place mod | 1,024 elements | 2,041.5 | 541.0 | 3.77× faster |
| array equiv | 3 elements | 927.5 | 245.7 | 3.77× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,622.8 | 694.4 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,208.0 | 584.0 | 3.78× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,493.8 | 395.0 | 3.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 650.1 | 171.9 | 3.78× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,959.0 | 3,953.5 | 3.78× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 442.9 | 117.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 583.0 | 3.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 583.0 | 3.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,233.4 | 589.6 | 3.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.9 | 884.3 | 3.79× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,470.9 | 1,443.8 | 3.79× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.9 | 216.6 | 3.79× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 979.1 | 258.3 | 3.79× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,495.8 | 394.6 | 3.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 500.0 | 3.79× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,891.9 | 7,356.8 | 3.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,352.1 | 884.1 | 3.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,356.8 | 884.9 | 3.79× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,487.5 | 1,445.9 | 3.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,356.9 | 884.4 | 3.80× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.5 | 3.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,356.4 | 883.5 | 3.80× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,629.4 | 691.5 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,751.1 | 723.0 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 336,642.5 | 88,414.8 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,396.0 | 1,417.0 | 3.81× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 563,167.2 | 147,886.7 | 3.81× faster |
| Arguments: identity dtype | 8 × 8, int64 | 984.6 | 258.5 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,093.7 | 6,572.9 | 3.82× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,786.2 | 3,348.5 | 3.82× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 685.1 | 179.4 | 3.82× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,307.8 | 88,305.3 | 3.82× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,488.3 | 389.6 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,417.0 | 1,416.0 | 3.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,341.0 | 872.7 | 3.83× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 793.9 | 207.3 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| Output reuse: copysign | 8 × 3, float64 | 349.3 | 91.1 | 3.83× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 958.0 | 249.9 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,500.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 593,391.6 | 154,766.6 | 3.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,334.8 | 869.3 | 3.84× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 659.0 | 171.7 | 3.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,336.6 | 868.8 | 3.84× faster |
| logical or | 1,024 elements | 1,048.1 | 272.6 | 3.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,042.0 | 791.0 | 3.85× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 325.0 | 3.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,208.4 | 6,547.9 | 3.85× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 207,475.0 | 53,858.4 | 3.85× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,500.8 | 389.2 | 3.86× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,291.3 | 334.8 | 3.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,741.7 | 1,229.2 | 3.86× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,296.9 | 854.2 | 3.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,665.2 | 949.4 | 3.86× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 207,908.4 | 53,850.0 | 3.86× faster |
| Arguments: take clip | 8 × 3, float64 | 706.0 | 182.8 | 3.86× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,376.5 | 356.3 | 3.86× faster |
| array equiv | 1,024 elements | 1,386.3 | 358.7 | 3.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,340.5 | 864.4 | 3.86× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,466.4 | 379.4 | 3.87× faster |
| integer true divide | 3 elements, int64 | 523.3 | 135.3 | 3.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,653.3 | 2,491.9 | 3.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,342.3 | 862.6 | 3.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,654.5 | 2,491.2 | 3.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,387.5 | 6,550.0 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,145.4 | 1,583.0 | 3.88× faster |
| Output reuse: minimum | 8 × 3, float64 | 358.8 | 92.3 | 3.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,879.4 | 740.4 | 3.89× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,302.9 | 335.0 | 3.89× faster |
| integer divide | 3 elements, int64 | 527.1 | 135.5 | 3.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,842.1 | 729.2 | 3.90× faster |
| arange: float dtype | 10,000 elements | 3,549.2 | 908.4 | 3.91× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,612.0 | 3,483.4 | 3.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,531.2 | 6,531.2 | 3.91× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 7,577.2 | 1,938.1 | 3.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 452.5 | 115.7 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 753.6 | 192.3 | 3.92× faster |
| isclose | 128 × 128, strided int64, broadcast column | 53,993.0 | 13,771.4 | 3.92× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 752.9 | 191.9 | 3.92× faster |
| Output reuse: maximum | 8 × 3, float64 | 359.5 | 91.6 | 3.93× faster |
| Array method: all | 1,024 elements | 1,061.6 | 270.4 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,770.6 | 959.0 | 3.93× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 502.5 | 127.8 | 3.93× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 618.0 | 157.0 | 3.94× faster |
| array equal | 3 elements | 790.8 | 200.8 | 3.94× faster |
| interp.unordered | 3 elements | 518.7 | 131.7 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 513.3 | 130.3 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,459.0 | 3.94× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,236.5 | 567.2 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,084.0 | 1,542.0 | 3.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.1 | 792.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.1 | 792.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.1 | 792.0 | 3.95× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.9 | 130.5 | 3.95× faster |
| trace | 1 × 3 | 686.5 | 173.9 | 3.95× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,641.6 | 668.7 | 3.95× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,520.8 | 62,658.3 | 3.95× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,638.5 | 414.7 | 3.95× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,942.6 | 7,072.9 | 3.95× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 670.2 | 169.6 | 3.95× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 28,099.0 | 7,109.4 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.5 | 875.0 | 3.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,060.2 | 62,476.5 | 3.95× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 652.3 | 164.9 | 3.96× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,942.7 | 7,057.3 | 3.96× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,782.1 | 450.0 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,104.5 | 1,541.5 | 3.96× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,029.9 | 3,037.6 | 3.96× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 28,114.6 | 7,093.7 | 3.96× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.1 | 168.6 | 3.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,080.1 | 1,027.3 | 3.97× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,395.9 | 9,916.8 | 3.97× faster |
| Output reuse: prod | 512 × 3, float64 | 3,756.7 | 945.6 | 3.97× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,660.1 | 1,173.0 | 3.97× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,479.5 | 875.0 | 3.98× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,780.0 | 447.5 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.9 | 143.9 | 3.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,077.0 | 1,023.3 | 3.98× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 249,982.9 | 62,733.5 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 524.8 | 131.7 | 3.99× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,317.6 | 9,864.5 | 3.99× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 249,667.9 | 62,568.2 | 3.99× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,102.4 | 1,027.3 | 3.99× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 581.4 | 145.5 | 4.00× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,308.0 | 327.3 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 519.6 | 130.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.1 | 542.0 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 518.9 | 129.8 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,166.5 | 1,542.0 | 4.00× faster |
| repeat | 1,024 elements | 1,259.5 | 314.9 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 582.0 | 145.5 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 124.9 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 124.9 | 4.00× faster |
| 2D vector addition | indexed row, tuple as left operand | 520.1 | 129.9 | 4.00× faster |
| Arguments: index range | 512 × 3, float64 | 16,912.5 | 4,220.8 | 4.01× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,352.1 | 1,583.8 | 4.01× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,666.6 | 9,880.2 | 4.01× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,580.4 | 642.5 | 4.02× faster |
| ravel multi index | 3 elements | 613.0 | 152.6 | 4.02× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,833.3 | 456.2 | 4.02× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 582.2 | 144.9 | 4.02× faster |
| 2D vector addition | indexed row, tuple as right operand | 520.2 | 129.4 | 4.02× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 661.5 | 164.6 | 4.02× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 588.7 | 146.2 | 4.03× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 10,806.5 | 2,682.9 | 4.03× faster |
| array equal | 1,024 elements | 1,252.0 | 310.6 | 4.03× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,579.1 | 391.6 | 4.03× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 25,986.0 | 6,430.7 | 4.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,666.0 | 1,154.5 | 4.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,692.4 | 665.0 | 4.05× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,795.0 | 443.3 | 4.05× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,579.7 | 636.7 | 4.05× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,803.3 | 445.0 | 4.05× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 443.3 | 109.4 | 4.05× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,748.1 | 1,416.9 | 4.06× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,805.4 | 445.0 | 4.06× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 444.2 | 109.2 | 4.07× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 5,112.6 | 1,256.6 | 4.07× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,071.4 | 2,474.1 | 4.07× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 542.0 | 4.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 589.0 | 144.5 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 64,479.7 | 15,816.5 | 4.08× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,529.2 | 375.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 541.4 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 541.4 | 4.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.5 | 163.4 | 4.08× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 90,305.7 | 22,139.0 | 4.08× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,152.8 | 1,263.2 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 535.7 | 131.2 | 4.08× faster |
| Output reuse: copysign | 512 × 3, float64 | 943.0 | 230.8 | 4.09× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,550.4 | 624.3 | 4.09× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 23,263.7 | 5,694.3 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,914.4 | 713.2 | 4.09× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,750.0 | 917.0 | 4.09× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 163.1 | 4.09× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,815.4 | 443.7 | 4.09× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,295.1 | 1,538.2 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 458.1 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.0 | 1,333.0 | 4.09× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 359,625.0 | 87,819.7 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,375.0 | 1,312.5 | 4.10× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 90,333.4 | 22,027.7 | 4.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 709.1 | 172.5 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 508.5 | 123.6 | 4.11× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,028.6 | 736.0 | 4.12× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,027.3 | 735.5 | 4.12× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,621.6 | 11,081.2 | 4.12× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,621.0 | 879.0 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 712.7 | 172.9 | 4.12× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,281.9 | 1,036.6 | 4.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,312.8 | 2,494.1 | 4.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,326.3 | 2,495.1 | 4.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 541.0 | 130.7 | 4.14× faster |
| round | 1,024 elements | 772.4 | 186.5 | 4.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,632.3 | 877.0 | 4.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 681.6 | 164.4 | 4.15× faster |
| 3D vector addition | indexed row, tuple as left operand | 542.3 | 130.8 | 4.15× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 433.8 | 104.5 | 4.15× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 26,014.0 | 6,236.3 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 683.8 | 163.9 | 4.17× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 48,389.0 | 11,597.3 | 4.17× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 537.9 | 128.8 | 4.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 182.3 | 43.6 | 4.18× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,319.6 | 1,032.6 | 4.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 543.0 | 129.7 | 4.19× faster |
| Arguments: take wrap | 8 × 3, float64 | 723.0 | 172.7 | 4.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,624.7 | 865.7 | 4.19× faster |
| Arguments: full like dtype | 8 × 3, int64 | 751.0 | 179.4 | 4.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,629.1 | 866.5 | 4.19× faster |
| cumsum | 1,024 elements | 4,482.0 | 1,069.4 | 4.19× faster |
| 3D vector addition | indexed row, tuple as right operand | 543.1 | 129.4 | 4.20× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 617.2 | 147.0 | 4.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,668.0 | 872.7 | 4.20× faster |
| meshgrid | two 32-element vectors | 6,441.8 | 1,532.2 | 4.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,670.7 | 872.4 | 4.21× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 810.9 | 192.7 | 4.21× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,983.5 | 471.4 | 4.21× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,775.4 | 420.8 | 4.22× faster |
| squared length | 128 values, stepped bool | 205.4 | 48.6 | 4.22× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,578.2 | 373.6 | 4.22× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,308.9 | 546.4 | 4.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,329.9 | 550.9 | 4.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,167.0 | 1,458.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,835.4 | 4,684.3 | 4.23× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,559.9 | 604.5 | 4.23× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 23,236.0 | 5,486.0 | 4.24× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,783.8 | 420.8 | 4.24× faster |
| around | 1,024 elements | 805.8 | 189.8 | 4.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,075.7 | 724.1 | 4.25× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 533.0 | 125.3 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 205.1 | 48.2 | 4.26× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 479.5 | 4.26× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 202.8 | 47.5 | 4.27× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 180.7 | 42.3 | 4.27× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,384.5 | 323.7 | 4.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 206.1 | 48.2 | 4.28× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,133.6 | 265.0 | 4.28× faster |
| interp | 3 elements | 519.6 | 121.2 | 4.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,059.1 | 713.2 | 4.29× faster |
| Output reuse: argmax | 8 × 3, float64 | 568.6 | 132.4 | 4.30× faster |
| argmax | 1,024 elements | 1,301.0 | 302.8 | 4.30× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,529.2 | 588.5 | 4.30× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 12,033.2 | 2,798.4 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 204.4 | 47.5 | 4.30× faster |
| identity | 2 × 2 | 916.1 | 212.8 | 4.30× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 359,569.7 | 83,486.0 | 4.31× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,067.8 | 21,838.4 | 4.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 692.2 | 160.6 | 4.31× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,581.9 | 598.7 | 4.31× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,955.6 | 684.5 | 4.32× faster |
| Output reuse: argmin | 8 × 3, float64 | 569.2 | 131.8 | 4.32× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,938.1 | 21,748.2 | 4.32× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,695.3 | 624.0 | 4.32× faster |
| integer operator.true divide | 3 elements, int64 | 542.3 | 125.4 | 4.32× faster |
| Array protocol: iter | 1,024 int64 elements | 20,107.5 | 4,647.8 | 4.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,592.3 | 598.8 | 4.33× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 48,347.4 | 11,166.7 | 4.33× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,161.0 | 21,747.7 | 4.33× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,570.9 | 362.5 | 4.33× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 27,974.0 | 6,448.0 | 4.34× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,067.2 | 21,670.7 | 4.34× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 698.2 | 160.8 | 4.34× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 27,958.4 | 6,437.5 | 4.34× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 27,942.7 | 6,421.9 | 4.35× faster |
| floor divide | 1,024 elements | 5,136.5 | 1,180.1 | 4.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,341.3 | 766.9 | 4.36× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,468.0 | 795.5 | 4.36× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 27,937.5 | 6,401.0 | 4.36× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,932.5 | 1,587.2 | 4.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,936.2 | 900.4 | 4.37× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,786.9 | 1,321.9 | 4.38× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 179,902.7 | 41,083.4 | 4.38× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 325.8 | 74.4 | 4.38× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,794.2 | 1,320.0 | 4.39× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,592.3 | 590.3 | 4.39× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,589.4 | 589.5 | 4.39× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,273.8 | 11,663.0 | 4.40× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,781.7 | 1,314.8 | 4.40× faster |
| Arguments: searchsorted right | 8 elements | 627.7 | 142.7 | 4.40× faster |
| indices | 32 × 32 | 2,081.6 | 473.2 | 4.40× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 763.4 | 173.5 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,390.0 | 2,132.5 | 4.40× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,924,916.6 | 436,941.8 | 4.41× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,520.7 | 1,933.6 | 4.41× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,847,183.4 | 873,025.0 | 4.41× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,781.2 | 404.2 | 4.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,209.0 | 500.0 | 4.42× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,786.2 | 404.2 | 4.42× faster |
| Output reuse: var | 512 × 3, float64 | 12,781.7 | 2,892.0 | 4.42× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 676.6 | 153.0 | 4.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,932.5 | 889.2 | 4.42× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,802.1 | 1,311.0 | 4.43× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,376.6 | 310.9 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.5 | 583.0 | 4.43× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,643.7 | 370.8 | 4.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,933.6 | 886.6 | 4.44× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 179,889.0 | 40,541.6 | 4.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 679.2 | 153.0 | 4.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,941.9 | 887.0 | 4.44× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,325.8 | 748.3 | 4.44× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,937.3 | 885.7 | 4.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,939.5 | 886.1 | 4.45× faster |
| Arguments: full like shape | 8 × 3, float64 | 802.2 | 180.1 | 4.45× faster |
| Array method: mean | 1,024 elements | 1,397.4 | 313.3 | 4.46× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,762.3 | 843.1 | 4.46× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,605.3 | 807.6 | 4.46× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,461.4 | 1,670.7 | 4.47× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 12,034.7 | 2,694.3 | 4.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,350.4 | 748.0 | 4.48× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,538.5 | 8,822.8 | 4.48× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,370.8 | 305.8 | 4.48× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,715.2 | 605.0 | 4.49× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,371.7 | 305.0 | 4.50× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,793.3 | 398.8 | 4.50× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,869.4 | 860.3 | 4.50× faster |
| Output reuse: std | 512 × 3, float64 | 13,264.6 | 2,948.6 | 4.50× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,627.1 | 361.7 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 631.2 | 140.3 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 631.2 | 140.3 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 672,666.6 | 149,383.4 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 628.3 | 139.5 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 332.9 | 4.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,655.1 | 588.9 | 4.51× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 64,131.9 | 14,218.8 | 4.51× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,795.4 | 397.9 | 4.51× faster |
| divmod | 3 elements | 608.8 | 134.8 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 634.0 | 140.3 | 4.52× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,352,000.0 | 299,166.8 | 4.52× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,792.1 | 396.2 | 4.52× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 32,777.7 | 7,247.1 | 4.52× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,045.2 | 894.2 | 4.52× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,890.3 | 859.3 | 4.53× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,805.4 | 398.3 | 4.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,703.1 | 596.2 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 628.3 | 138.5 | 4.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,668.8 | 588.2 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,645.5 | 583.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,270.5 | 500.0 | 4.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,542.1 | 1,000.0 | 4.54× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,566.7 | 785.3 | 4.54× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 840.2 | 184.9 | 4.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,640.3 | 580.7 | 4.55× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,812.5 | 398.3 | 4.55× faster |
| Arguments: ones like shape | 8 × 3, float64 | 792.5 | 174.0 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 632.3 | 138.7 | 4.56× faster |
| Output reuse: not equal | 512 × 3, float64 | 920.7 | 201.9 | 4.56× faster |
| ptp | 1,024 elements | 1,520.7 | 333.2 | 4.56× faster |
| 2D vector addition | existing row, tuple as right operand | 447.6 | 98.0 | 4.57× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,305.3 | 1,161.7 | 4.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 446.4 | 97.7 | 4.57× faster |
| Arguments: index range | 8 × 3, float64 | 1,251.9 | 274.0 | 4.57× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 27,241.6 | 5,958.4 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,666.0 | 583.0 | 4.57× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 27,291.8 | 5,966.8 | 4.57× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,782.1 | 389.6 | 4.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,716.5 | 593.4 | 4.58× faster |
| 2D vector subtraction | existing row, tuple as right operand | 443.0 | 96.6 | 4.58× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,274.3 | 1,368.1 | 4.59× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 9,109.4 | 1,984.4 | 4.59× faster |
| Output reuse: amin | 512 × 3, float64 | 6,578.9 | 1,432.7 | 4.59× faster |
| where | 3 elements | 515.8 | 112.3 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 621.6 | 135.1 | 4.60× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 958.0 | 208.0 | 4.60× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 9,114.6 | 1,979.1 | 4.61× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 770.6 | 166.9 | 4.62× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 5,291.9 | 1,145.9 | 4.62× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 12,027.8 | 2,604.2 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 541.0 | 4.62× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,355.2 | 1,158.1 | 4.62× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,102.0 | 2,831.2 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 625.7 | 135.1 | 4.63× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,901.5 | 5,375.2 | 4.63× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,000.0 | 1,079.1 | 4.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 520.6 | 4.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 520.5 | 4.64× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,294.3 | 709.3 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 627.8 | 135.1 | 4.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,201.3 | 473.6 | 4.65× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 201,450.7 | 43,337.0 | 4.65× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 742.5 | 159.5 | 4.66× faster |
| Arguments: var correction | 512 × 3, float64 | 13,125.0 | 2,818.8 | 4.66× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,772.9 | 380.4 | 4.66× faster |
| moveaxis | 16 × 64 | 1,562.0 | 335.1 | 4.66× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,916.5 | 625.0 | 4.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,667.1 | 1,000.0 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.5 | 500.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 312.5 | 4.67× faster |
| moveaxis | 1 × 3 | 1,563.7 | 334.9 | 4.67× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,992.6 | 640.7 | 4.67× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 636.5 | 136.2 | 4.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 445.6 | 95.3 | 4.67× faster |
| vecdot | 3 elements | 474.2 | 101.4 | 4.68× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,750.0 | 2,083.0 | 4.68× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,797.9 | 1,452.1 | 4.68× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,925.8 | 411.2 | 4.68× faster |
| 3D vector subtraction | existing row, tuple as right operand | 466.8 | 99.6 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,542.0 | 541.9 | 4.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.4 | 545.8 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,541.0 | 541.6 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,562.5 | 332.9 | 4.69× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,102.1 | 2,787.5 | 4.70× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,311.4 | 278.8 | 4.70× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,777.5 | 377.5 | 4.71× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,054.7 | 2,133.3 | 4.71× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 434.2 | 92.1 | 4.71× faster |
| bincount | 1,024 elements | 1,557.0 | 330.2 | 4.72× faster |
| 2D vector addition | existing row, tuple as left operand | 449.4 | 95.3 | 4.72× faster |
| Arguments: ones dtype | 8 × 3, int64 | 618.0 | 131.0 | 4.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,401.4 | 721.0 | 4.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,521.0 | 958.0 | 4.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,521.0 | 958.0 | 4.72× faster |
| Arguments: fromiter count | 512 Python integers | 6,116.7 | 1,295.8 | 4.72× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,833.0 | 2,083.0 | 4.72× faster |
| prod | 1,024 elements | 2,163.2 | 458.2 | 4.72× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,319.1 | 490.7 | 4.73× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,491.7 | 2,854.1 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| full | 3 elements | 488.7 | 103.3 | 4.73× faster |
| broadcast shapes | 3 elements | 760.8 | 160.8 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,562.5 | 541.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,562.5 | 541.0 | 4.74× faster |
| Arguments: std correction | 512 × 3, float64 | 13,554.1 | 2,858.3 | 4.74× faster |
| ones like | 1,024 elements | 880.7 | 185.7 | 4.74× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,735.6 | 5,004.2 | 4.74× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 470.0 | 99.1 | 4.74× faster |
| broadcast shapes | 1,024 elements | 761.5 | 160.5 | 4.74× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,819.6 | 4,597.4 | 4.75× faster |
| 3D vector addition | existing row, tuple as right operand | 471.1 | 99.3 | 4.75× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,479.0 | 522.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.5 | 583.0 | 4.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,505.9 | 737.3 | 4.75× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.5 | 4.76× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,969.1 | 834.1 | 4.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,388.7 | 502.0 | 4.76× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,260.4 | 475.0 | 4.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 448.2 | 94.2 | 4.76× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,733.4 | 2,881.3 | 4.77× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 202,475.7 | 42,474.0 | 4.77× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,972.2 | 2,930.7 | 4.77× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.5 | 541.5 | 4.77× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 4,316.1 | 904.3 | 4.77× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 730.3 | 152.8 | 4.78× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 731.8 | 153.0 | 4.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 104.5 | 4.79× faster |
| in-place floor divide | 3 elements | 500.0 | 104.5 | 4.79× faster |
| in-place bitwise or | 3 elements | 500.0 | 104.5 | 4.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.1 | 583.0 | 4.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 583.0 | 4.79× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,192.3 | 875.2 | 4.79× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 437.2 | 91.3 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,604.0 | 542.0 | 4.80× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 10,595.9 | 2,204.1 | 4.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.5 | 666.0 | 4.82× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,982.3 | 618.7 | 4.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,625.1 | 958.5 | 4.83× faster |
| Arguments: isclose atol | 512 × 3, float64 | 10,654.2 | 2,206.3 | 4.83× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 458.6 | 94.8 | 4.84× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,783.9 | 8,634.8 | 4.84× faster |
| mean: empty rows | 10,000 elements | 6,249.3 | 1,291.0 | 4.84× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,975.3 | 821.1 | 4.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 292.1 | 4.85× faster |
| all | 1,024 elements | 1,460.4 | 300.7 | 4.86× faster |
| matmul | 3 elements | 518.2 | 106.6 | 4.86× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,870.8 | 1,002.1 | 4.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,458.0 | 917.0 | 4.86× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,959.1 | 814.3 | 4.86× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,233.0 | 870.5 | 4.86× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,369.2 | 281.3 | 4.87× faster |
| Output reuse: greater | 512 × 3, float64 | 912.8 | 187.5 | 4.87× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,977.1 | 816.9 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 312,099.6 | 63,995.9 | 4.88× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,783.4 | 775.7 | 4.88× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,314.7 | 269.4 | 4.88× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 28,275.0 | 5,791.6 | 4.88× faster |
| 3D vector subtraction | existing row, tuple as left operand | 470.0 | 96.3 | 4.88× faster |
| full like | 3 elements | 599.4 | 122.7 | 4.88× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,791.6 | 8,145.9 | 4.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 915.0 | 187.2 | 4.89× faster |
| Output reuse: equal | 512 × 3, float64 | 915.3 | 187.1 | 4.89× faster |
| zeros like | 1,024 elements | 799.8 | 163.5 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 461.5 | 94.3 | 4.90× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,375.0 | 280.8 | 4.90× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,982.9 | 609.1 | 4.90× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,013.1 | 411.0 | 4.90× faster |
| zeros like: dtype=float | 512 elements | 816.7 | 166.7 | 4.90× faster |
| Array method: sum | 3 elements | 383.8 | 78.3 | 4.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 913.4 | 186.4 | 4.90× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,830.6 | 2,616.7 | 4.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,706.2 | 347.9 | 4.90× faster |
| Output reuse: less | 512 × 3, float64 | 914.3 | 186.2 | 4.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,499.9 | 916.5 | 4.91× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,833.3 | 4,444.3 | 4.91× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,986.0 | 607.3 | 4.92× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,195.9 | 1,056.3 | 4.92× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 1,667.0 | 4.92× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,198.8 | 1,055.6 | 4.93× faster |
| Output reuse: hypot | 8 × 3, float64 | 393.6 | 79.9 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 472.8 | 96.0 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 583.5 | 4.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,538.9 | 717.8 | 4.93× faster |
| 3D vector addition | existing row, tuple as left operand | 473.1 | 96.0 | 4.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.1 | 583.0 | 4.93× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,187.9 | 1,051.2 | 4.94× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,182.0 | 1,049.7 | 4.94× faster |
| fromiter | 1,024 elements | 11,802.3 | 2,384.8 | 4.95× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,120.1 | 3,857.7 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,895.5 | 584.0 | 4.96× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 172,607.4 | 34,813.5 | 4.96× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,372.7 | 679.9 | 4.96× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,266.3 | 255.2 | 4.96× faster |
| Arguments: bincount weights | 512 elements | 1,643.7 | 331.3 | 4.96× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 689,680.6 | 138,934.8 | 4.96× faster |
| stack | 3 elements | 1,218.4 | 244.7 | 4.98× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,546.8 | 1,916.0 | 4.98× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,819.3 | 8,583.3 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 291.5 | 5.00× faster |
| remainder | 1,024 elements | 5,222.9 | 1,042.9 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 290.9 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 290.9 | 5.01× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,819.3 | 8,541.7 | 5.01× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,921.1 | 579.9 | 5.04× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,109.4 | 2,998.5 | 5.04× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 582.6 | 115.5 | 5.04× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.5 | 541.0 | 5.05× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,327.3 | 6,003.6 | 5.05× faster |
| mod | 1,024 elements | 5,269.7 | 1,043.1 | 5.05× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,646.8 | 325.6 | 5.06× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,211,516.6 | 436,641.6 | 5.06× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 174,352.1 | 34,373.5 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 291.5 | 5.08× faster |
| zeros like: dtype=int | 512 elements | 825.0 | 162.5 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,439,466.6 | 872,900.0 | 5.09× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,319.8 | 652.5 | 5.09× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,218.9 | 3,762.3 | 5.11× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 29,666.6 | 5,791.8 | 5.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,312.2 | 646.5 | 5.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 676.8 | 132.0 | 5.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 675.9 | 131.8 | 5.13× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,302.3 | 644.0 | 5.13× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 435,241.8 | 84,866.6 | 5.13× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,137.5 | 416.7 | 5.13× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,207.9 | 625.0 | 5.13× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,315.6 | 645.5 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,148.4 | 1,002.2 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,311.7 | 644.5 | 5.14× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 1,645.5 | 5.14× faster |
| repeat | 3 elements | 569.5 | 110.7 | 5.14× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,160.1 | 1,002.9 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 291.4 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.5 | 542.0 | 5.15× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,317.7 | 644.0 | 5.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 3,777.8 | 733.1 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.16× faster |
| Output reuse: stack | 8 × 3, float64 | 1,475.6 | 285.9 | 5.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,520.5 | 875.0 | 5.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,166.0 | 418.8 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,171.1 | 996.3 | 5.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,177.6 | 995.6 | 5.20× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,530.0 | 3,175.4 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,817.4 | 540.8 | 5.21× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,272.7 | 1,200.8 | 5.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 291.0 | 5.22× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,821.7 | 539.7 | 5.23× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,357.3 | 14,219.6 | 5.23× faster |
| 2D vector cross product | pre-existing rows | 303.6 | 58.0 | 5.23× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,685.4 | 5,662.5 | 5.24× faster |
| sum | 1,024 elements | 1,044.9 | 199.0 | 5.25× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 321.0 | 61.1 | 5.25× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 888,558.2 | 168,966.6 | 5.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,681.0 | 888.7 | 5.27× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.5 | 292.1 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 458.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.1 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| integer divide | 1,024 elements, int64 | 1,567.4 | 296.8 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.9 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 583.0 | 5.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,541.5 | 291.0 | 5.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 290.9 | 5.30× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,204.4 | 227.4 | 5.30× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,486.5 | 469.4 | 5.30× faster |
| integer true divide | 1,024 elements, int64 | 1,569.3 | 296.1 | 5.30× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 41,680.3 | 7,861.3 | 5.30× faster |
| integer operator.matmul | 3 elements, int64 | 495.3 | 93.4 | 5.30× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,488.5 | 7,247.9 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 270.5 | 5.31× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,415.1 | 642.3 | 5.32× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,804.7 | 903.3 | 5.32× faster |
| flatnonzero | 1,024 elements | 2,628.2 | 493.6 | 5.32× faster |
| clip | 1,024 elements | 1,883.3 | 353.5 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 499.9 | 5.33× faster |
| Output reuse: greater | 8 × 3, float64 | 362.9 | 67.9 | 5.34× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,259.3 | 608.5 | 5.36× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,793.9 | 708.3 | 5.36× faster |
| Output reuse: greater equal | 8 × 3, float64 | 363.5 | 67.8 | 5.36× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,980.0 | 368.9 | 5.37× faster |
| nonzero | 1,024 elements | 2,377.7 | 443.0 | 5.37× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,588.8 | 295.9 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,792.0 | 5.37× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,258.3 | 5,631.3 | 5.37× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,406.7 | 634.0 | 5.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,687.5 | 500.0 | 5.37× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,593.9 | 296.5 | 5.38× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,594.0 | 296.5 | 5.38× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,596.6 | 296.8 | 5.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,375.7 | 627.4 | 5.38× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,874.9 | 1,833.0 | 5.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 541.4 | 5.39× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 270.5 | 5.39× faster |
| Arguments: split axis | 512 × 3, float64 | 3,560.4 | 660.4 | 5.39× faster |
| Output reuse: less equal | 8 × 3, float64 | 362.3 | 67.2 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 270.5 | 5.39× faster |
| Arguments: split axis | 8 × 3, float64 | 3,489.3 | 645.0 | 5.41× faster |
| Output reuse: less | 8 × 3, float64 | 363.0 | 67.1 | 5.41× faster |
| Output reuse: equal | 8 × 3, float64 | 364.9 | 67.4 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.1 | 500.0 | 5.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.5 | 500.0 | 5.42× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,361.0 | 2,097.2 | 5.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,343.4 | 247.9 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 41,277.7 | 7,611.4 | 5.42× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,825.0 | 520.9 | 5.42× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,305.6 | 1,715.0 | 5.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 291.5 | 5.43× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,368.0 | 2,090.3 | 5.44× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,675.0 | 6,006.3 | 5.44× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 290.9 | 5.44× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 41,264.0 | 7,583.3 | 5.44× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,155.8 | 21,891.9 | 5.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 661.1 | 121.4 | 5.44× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 436.2 | 80.1 | 5.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,230.3 | 775.2 | 5.46× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 542.0 | 5.46× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 542.0 | 5.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.5 | 542.0 | 5.46× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 458.5 | 84.0 | 5.46× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 437.5 | 80.1 | 5.46× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,062.1 | 21,782.4 | 5.47× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 554.6 | 101.5 | 5.47× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 437.8 | 80.1 | 5.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 270.5 | 5.47× faster |
| random.randint | 1,024 elements | 8,421.8 | 1,537.5 | 5.48× faster |
| Output reuse: not equal | 8 × 3, float64 | 368.9 | 67.3 | 5.48× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,554.2 | 283.3 | 5.49× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,387.6 | 980.1 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 249.9 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.1 | 249.9 | 5.50× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,798.3 | 326.7 | 5.51× faster |
| broadcast to | 3 elements | 1,409.7 | 256.0 | 5.51× faster |
| broadcast to | 1,024 elements | 1,409.8 | 255.9 | 5.51× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,806.7 | 327.9 | 5.51× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 129.2 | 5.51× faster |
| meshgrid | two 3-element vectors | 5,867.9 | 1,064.1 | 5.51× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,633.2 | 839.5 | 5.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,264.2 | 772.5 | 5.52× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,387.0 | 975.3 | 5.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,379.9 | 611.7 | 5.53× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,799.6 | 325.4 | 5.53× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,477.0 | 266.9 | 5.53× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,803.3 | 325.8 | 5.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 32,935.4 | 5,950.0 | 5.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 541.9 | 5.54× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,791.7 | 504.1 | 5.54× faster |
| Arguments: allclose atol | 512 × 3, float64 | 11,806.2 | 2,131.3 | 5.54× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,473.4 | 265.5 | 5.55× faster |
| amin | 1,024 elements | 913.9 | 164.7 | 5.55× faster |
| amax | 1,024 elements | 916.2 | 165.0 | 5.55× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 11,791.6 | 2,120.8 | 5.56× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,874.6 | 696.5 | 5.56× faster |
| ravel multi index | 1,024 elements | 3,622.7 | 650.9 | 5.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 291.5 | 5.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 583.0 | 5.57× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,320.6 | 236.9 | 5.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,881.6 | 696.1 | 5.58× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,631.0 | 650.8 | 5.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,588.1 | 284.6 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 250.1 | 5.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 250.1 | 5.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 249.9 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.6 | 249.9 | 5.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,624.9 | 291.0 | 5.58× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 989.1 | 177.1 | 5.59× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,627.0 | 648.8 | 5.59× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,641.1 | 830.2 | 5.59× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,684.8 | 837.8 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,333.5 | 417.0 | 5.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 990.1 | 176.8 | 5.60× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,973.1 | 708.6 | 5.61× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 222,493.5 | 39,639.1 | 5.61× faster |
| interp.unordered | 1,024 elements | 52,983.0 | 9,438.9 | 5.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,405.4 | 962.6 | 5.62× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,258.4 | 402.1 | 5.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 270.5 | 5.62× faster |
| argwhere | 1,024 elements | 3,772.2 | 669.8 | 5.63× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,582.9 | 458.0 | 5.64× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,342.3 | 237.9 | 5.64× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,206.2 | 26,967.8 | 5.64× faster |
| zeros like: dtype=bool | 512 elements | 754.1 | 133.3 | 5.66× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 9,196.4 | 1,625.0 | 5.66× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 222,407.2 | 39,290.4 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.1 | 250.1 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.1 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 250.1 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.5 | 250.1 | 5.66× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,622.1 | 1,168.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.9 | 250.1 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.9 | 250.1 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.1 | 5.67× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,794.6 | 316.7 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 249.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 249.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 249.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 249.9 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 249.9 | 5.67× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,797.9 | 317.1 | 5.67× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,981.0 | 701.2 | 5.68× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 287,600.0 | 50,633.2 | 5.68× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,288.2 | 578.1 | 5.69× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,628.6 | 1,165.2 | 5.69× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 198,922.8 | 34,935.0 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 125.0 | 5.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.9 | 270.5 | 5.70× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 270.5 | 5.70× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,231.2 | 566.7 | 5.70× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 84.1 | 5.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,358.7 | 587.9 | 5.71× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,712.0 | 35,025.7 | 5.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,624.9 | 458.0 | 5.73× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 125.0 | 5.73× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,909.1 | 506.7 | 5.74× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,278.4 | 570.5 | 5.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 250.1 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.0 | 249.9 | 5.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 249.9 | 5.75× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,031.6 | 700.5 | 5.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 332.9 | 5.76× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,395.9 | 416.0 | 5.76× faster |
| tile | 1,024 elements | 1,874.5 | 325.1 | 5.77× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,977.4 | 342.9 | 5.77× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 9,309.5 | 1,613.1 | 5.77× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,206.2 | 554.7 | 5.78× faster |
| Array method: any | 1,024 elements | 1,116.5 | 192.9 | 5.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 500.0 | 5.79× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 201,180.9 | 34,736.7 | 5.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 1,834.0 | 5.79× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,725.9 | 815.3 | 5.80× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,648.4 | 1,146.9 | 5.80× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,670.3 | 1,150.6 | 5.80× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 328.8 | 56.6 | 5.80× faster |
| operator.matmul | 3 elements | 511.0 | 87.9 | 5.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 458.0 | 5.82× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 328.1 | 56.3 | 5.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.1 | 250.1 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 500.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 249.9 | 5.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 249.9 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.1 | 249.9 | 5.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 375.0 | 5.83× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,310.6 | 224.6 | 5.83× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 27,869.9 | 4,776.0 | 5.84× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.6 | 249.9 | 5.84× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,453.9 | 39,999.2 | 5.84× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,243.6 | 39,950.2 | 5.84× faster |
| array split | 1,024 elements | 3,514.8 | 601.5 | 5.84× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,706.3 | 633.3 | 5.85× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 27,906.3 | 4,765.6 | 5.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,189.3 | 202.6 | 5.87× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 173,738.3 | 29,577.5 | 5.87× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,253.7 | 1,064.4 | 5.88× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,643.7 | 279.2 | 5.89× faster |
| rad2deg | 1,024 elements | 1,266.6 | 215.0 | 5.89× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,340.0 | 227.2 | 5.90× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,925.0 | 495.9 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,334.0 | 395.5 | 5.90× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,316.2 | 222.9 | 5.90× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,385.0 | 912.0 | 5.90× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 57,747.2 | 9,777.6 | 5.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.1 | 458.0 | 5.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 500.0 | 5.92× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,587.3 | 39,461.9 | 5.92× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,825.0 | 308.3 | 5.92× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,620.9 | 780.4 | 5.92× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,759.8 | 465.9 | 5.92× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,453.0 | 245.2 | 5.93× faster |
| degrees | 1,024 elements | 1,269.9 | 214.0 | 5.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,219.9 | 205.6 | 5.93× faster |
| in-place subtract | 3 elements | 500.0 | 84.1 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.1 | 5.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 941.7 | 158.3 | 5.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 416.4 | 69.9 | 5.96× faster |
| in-place add | 3 elements | 500.0 | 83.9 | 5.96× faster |
| in-place multiply | 3 elements | 500.0 | 83.9 | 5.96× faster |
| in-place bitwise and | 3 elements | 500.0 | 83.9 | 5.96× faster |
| split | 1,024 elements | 3,897.5 | 653.9 | 5.96× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 432.2 | 72.4 | 5.97× faster |
| Arguments: flip axis | 512 × 3, float64 | 920.9 | 154.2 | 5.97× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 431.3 | 72.1 | 5.98× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,323.2 | 221.0 | 5.99× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 705.2 | 117.7 | 5.99× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,999.9 | 666.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| take | 3 elements | 586.8 | 97.8 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 437.5 | 72.9 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 333.0 | 6.01× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 438.1 | 72.9 | 6.01× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,124.4 | 686.0 | 6.01× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 416.7 | 69.3 | 6.02× faster |
| expand dims | 3 elements | 918.0 | 152.4 | 6.02× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 417.6 | 69.3 | 6.03× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,256.3 | 1,203.1 | 6.03× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,062.5 | 1,170.8 | 6.03× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 179,903.0 | 29,805.7 | 6.04× faster |
| expand dims | 1,024 elements | 915.3 | 151.6 | 6.04× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,093,250.0 | 677,666.6 | 6.04× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,142.8 | 38,649.4 | 6.06× faster |
| deg2rad | 1,024 elements | 1,269.9 | 209.6 | 6.06× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,685.6 | 2,256.9 | 6.06× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,662.9 | 767.5 | 6.08× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,032,725.0 | 334,391.6 | 6.08× faster |
| Output reuse: stack | 512 × 3, float64 | 6,070.1 | 998.4 | 6.08× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 250.0 | 6.08× faster |
| inner | 3 elements | 470.1 | 77.2 | 6.09× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,979.0 | 817.5 | 6.09× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 442.3 | 72.6 | 6.09× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 436.5 | 71.6 | 6.10× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,339.1 | 547.1 | 6.10× faster |
| argsort | 3 elements, non-monotonic | 730.1 | 119.6 | 6.11× faster |
| isneginf | 1,024 elements | 1,163.9 | 190.5 | 6.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,208.2 | 197.8 | 6.11× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 356,716.8 | 58,350.0 | 6.11× faster |
| searchsorted | 3 elements | 593.9 | 97.1 | 6.12× faster |
| radians | 1,024 elements | 1,266.2 | 207.0 | 6.12× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 764.8 | 124.8 | 6.13× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,720.0 | 443.6 | 6.13× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,827.5 | 624.3 | 6.13× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,679.0 | 599.5 | 6.14× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,676.0 | 598.9 | 6.14× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 358,233.2 | 58,341.8 | 6.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.4 | 437.5 | 6.14× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,383.3 | 387.5 | 6.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 250.1 | 6.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 250.1 | 6.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 249.9 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.9 | 250.1 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 250.1 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 250.1 | 6.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 250.1 | 6.17× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 200,500.6 | 32,505.3 | 6.17× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 359,875.0 | 58,333.4 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 249.9 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 249.9 | 6.17× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,654.5 | 268.0 | 6.17× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,783.4 | 612.5 | 6.18× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,307.8 | 211.6 | 6.18× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 209.0 | 6.18× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,039.9 | 976.6 | 6.18× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,762.5 | 608.3 | 6.19× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 360,816.6 | 58,325.0 | 6.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,040.4 | 976.2 | 6.19× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,342.9 | 539.9 | 6.19× faster |
| array split | 3 elements | 3,037.3 | 490.4 | 6.19× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,583.5 | 417.0 | 6.20× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,633.1 | 585.7 | 6.20× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,659.0 | 267.3 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 359,389.0 | 57,861.0 | 6.21× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,744.7 | 763.4 | 6.21× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,079.8 | 11,586.9 | 6.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 893.1 | 143.6 | 6.22× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,941.0 | 10,920.2 | 6.22× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,286.5 | 527.8 | 6.23× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,338.2 | 696.5 | 6.23× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,034.4 | 4,659.4 | 6.23× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,379.2 | 381.6 | 6.24× faster |
| Array method: mean | 3 elements | 1,204.8 | 192.8 | 6.25× faster |
| split | 3 elements | 3,392.7 | 542.7 | 6.25× faster |
| Arguments: flip axis | 8 × 3, float64 | 918.0 | 146.7 | 6.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,916.0 | 625.0 | 6.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,154.2 | 343.8 | 6.27× faster |
| hstack | 3 elements | 819.1 | 130.6 | 6.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,221.5 | 194.3 | 6.29× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 23,236.0 | 3,694.3 | 6.29× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 48,375.0 | 7,680.7 | 6.30× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,323.5 | 5,602.1 | 6.31× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 48,347.4 | 7,666.7 | 6.31× faster |
| argmin | 3 elements | 613.5 | 97.3 | 6.31× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,981.8 | 314.2 | 6.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,312.5 | 208.0 | 6.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 250.1 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,582.9 | 249.9 | 6.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 321.6 | 50.8 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 249.9 | 6.33× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 90,347.0 | 14,264.0 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,584.0 | 250.1 | 6.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,584.0 | 250.1 | 6.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,441.8 | 701.1 | 6.34× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,437.0 | 700.2 | 6.34× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 90,333.3 | 14,250.0 | 6.34× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,023.0 | 1,579.2 | 6.35× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,641.7 | 258.4 | 6.35× faster |
| argmax | 3 elements | 615.8 | 96.9 | 6.36× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,654.1 | 574.6 | 6.36× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,050.0 | 479.1 | 6.37× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 26,000.0 | 4,083.3 | 6.37× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,709.1 | 425.2 | 6.37× faster |
| Output reuse: right shift | 8 × 3, int64 | 417.6 | 65.5 | 6.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.1 | 209.0 | 6.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 209.0 | 6.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 209.0 | 6.38× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 23,236.3 | 3,639.0 | 6.39× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,610.4 | 408.6 | 6.39× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,468.1 | 699.4 | 6.39× faster |
| Output reuse: left shift | 8 × 3, int64 | 418.6 | 65.5 | 6.39× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,640.8 | 569.7 | 6.39× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,630.1 | 567.9 | 6.39× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,399.2 | 1,000.5 | 6.40× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,890.6 | 20,450.1 | 6.40× faster |
| around | 3 elements | 632.4 | 98.7 | 6.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.1 | 208.0 | 6.41× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,966.2 | 774.6 | 6.41× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 338,847.5 | 52,841.6 | 6.41× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 26,027.7 | 4,055.6 | 6.42× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,747.0 | 20,354.9 | 6.42× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,068.9 | 166.4 | 6.43× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 360,278.0 | 56,000.0 | 6.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.9 | 459.0 | 6.45× faster |
| mean: empty rows | 576 elements | 3,417.3 | 529.4 | 6.46× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,480.6 | 693.8 | 6.46× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 850.6 | 131.5 | 6.47× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 23,479.1 | 3,630.1 | 6.47× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 852.2 | 131.5 | 6.48× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,329.3 | 821.3 | 6.49× faster |
| in-place true divide | 3 elements | 542.0 | 83.5 | 6.49× faster |
| diagflat | 32 elements | 2,527.3 | 389.1 | 6.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.0 | 333.1 | 6.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,654.2 | 254.2 | 6.51× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,354.5 | 208.0 | 6.51× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 194,923.6 | 29,936.6 | 6.51× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,895.5 | 290.9 | 6.52× faster |
| linspace: dtype=int64 | 512 samples | 3,750.0 | 575.0 | 6.52× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,592.8 | 701.0 | 6.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 23,479.1 | 3,583.4 | 6.55× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,514.8 | 994.2 | 6.55× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,457.5 | 985.2 | 6.55× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,524.8 | 994.3 | 6.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 868.7 | 132.2 | 6.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 869.8 | 132.0 | 6.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.5 | 6.59× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 208.5 | 6.59× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,141.8 | 778.5 | 6.60× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,152.1 | 780.0 | 6.61× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,376.8 | 29,507.8 | 6.62× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,864.6 | 1,183.3 | 6.65× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 261,067.8 | 39,267.7 | 6.65× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,856.9 | 730.2 | 6.65× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,174.7 | 777.8 | 6.65× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 179,833.3 | 27,027.7 | 6.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,937.0 | 591.5 | 6.66× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 261,368.9 | 39,195.2 | 6.67× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,384.3 | 957.2 | 6.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,985.8 | 746.9 | 6.68× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,188.6 | 777.0 | 6.68× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 198,036.6 | 29,639.8 | 6.68× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,626.5 | 1,289.2 | 6.69× faster |
| 3D vector dot product | pre-existing rows | 363.8 | 54.3 | 6.70× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,150.0 | 320.9 | 6.70× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 5,501.6 | 820.8 | 6.70× faster |
| dot | 3 elements | 364.1 | 54.3 | 6.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 229.5 | 6.72× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,566.9 | 977.0 | 6.72× faster |
| Output reuse: radians | 512 × 3, float64 | 1,714.7 | 254.8 | 6.73× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,581.7 | 977.6 | 6.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,462.8 | 513.9 | 6.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,106.2 | 312.5 | 6.74× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 200,584.9 | 29,727.9 | 6.75× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,162.9 | 1,060.6 | 6.75× faster |
| ones | 3 elements | 538.9 | 79.8 | 6.76× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,558.1 | 230.5 | 6.76× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,558.5 | 230.5 | 6.76× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,545,808.4 | 672,116.6 | 6.76× faster |
| 2D vector dot product | pre-existing rows | 363.4 | 53.6 | 6.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.1 | 6.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,464.7 | 511.1 | 6.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,520.5 | 666.0 | 6.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 3,737.3 | 550.3 | 6.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,009.9 | 737.6 | 6.79× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,826.4 | 855.9 | 6.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,541.0 | 666.9 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.0 | 6.81× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 68,153.0 | 10,000.0 | 6.82× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,104.2 | 601.9 | 6.82× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,529.2 | 370.8 | 6.82× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,219.4 | 178.7 | 6.82× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 813.0 | 119.1 | 6.82× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,627.0 | 531.2 | 6.83× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,140.2 | 1,045.5 | 6.83× faster |
| mean | 1,024 elements | 1,581.7 | 231.6 | 6.83× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,212.5 | 322.9 | 6.85× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 239,534.6 | 34,962.5 | 6.85× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 68,319.7 | 9,944.3 | 6.87× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 239,666.4 | 34,878.7 | 6.87× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,212.5 | 758.4 | 6.87× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,091.1 | 158.7 | 6.87× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 75,231.0 | 10,924.2 | 6.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.5 | 375.0 | 6.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 838.1 | 121.4 | 6.90× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 201,052.0 | 29,091.9 | 6.91× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 500.0 | 6.92× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,747.5 | 5,600.2 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,020.5 | 292.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,021.0 | 292.0 | 6.92× faster |
| Output reuse: round | 8 × 3, float64 | 567.6 | 81.8 | 6.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,604.5 | 375.0 | 6.95× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 848,725.0 | 122,150.0 | 6.95× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 7,509.2 | 1,078.7 | 6.96× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,278.6 | 758.2 | 6.96× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 848,700.0 | 121,891.6 | 6.96× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,125.4 | 21,842.8 | 6.96× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,714.6 | 245.8 | 6.97× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 202,148.6 | 28,982.1 | 6.97× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 7,534.4 | 1,079.4 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 209.0 | 6.98× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 283,291.8 | 40,550.0 | 6.99× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,379.8 | 340.6 | 6.99× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,660.8 | 237.7 | 6.99× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,097.9 | 300.0 | 6.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 417.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 417.0 | 7.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,917.0 | 416.1 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 12,041.7 | 1,715.3 | 7.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,999.9 | 854.0 | 7.03× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,544.3 | 646.2 | 7.03× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,147.7 | 1,015.2 | 7.04× faster |
| round | 3 elements | 588.0 | 83.4 | 7.05× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 12,048.5 | 1,708.3 | 7.05× faster |
| ones like | 3 elements | 714.9 | 101.4 | 7.05× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,713,666.6 | 242,516.6 | 7.07× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,909.2 | 693.4 | 7.08× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 197,727.0 | 27,918.9 | 7.08× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 7,652.3 | 1,080.4 | 7.08× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,719,741.6 | 242,625.0 | 7.09× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 358,816.8 | 50,550.0 | 7.10× faster |
| Arguments: unique options | 512 elements | 20,233.3 | 2,850.0 | 7.10× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,683.3 | 237.1 | 7.10× faster |
| Arguments: take clip | 512 × 3, float64 | 4,458.3 | 627.1 | 7.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,424.6 | 480.8 | 7.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,459.0 | 625.0 | 7.13× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,084,866.6 | 151,791.6 | 7.15× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,084,891.8 | 151,700.0 | 7.15× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,660.1 | 511.1 | 7.16× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,079.6 | 988.6 | 7.16× faster |
| Output reuse: sum | 8 × 3, float64 | 1,107.8 | 154.7 | 7.16× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 212,443.0 | 29,612.2 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| squared length | 3 elements | 380.7 | 53.0 | 7.18× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,288.2 | 875.0 | 7.19× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,822.2 | 809.8 | 7.19× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,179,975.0 | 303,058.4 | 7.19× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 7,776.7 | 1,080.6 | 7.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 625.0 | 7.20× faster |
| fabs | 1,024 elements | 1,293.4 | 179.5 | 7.21× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,183,050.0 | 302,816.6 | 7.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,657.7 | 507.1 | 7.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 207.9 | 7.21× faster |
| 3D vector squared length | pre-existing rows | 383.1 | 53.0 | 7.23× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 9,119.9 | 1,260.4 | 7.24× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,420,866.8 | 334,200.0 | 7.24× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,704.8 | 235.2 | 7.25× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,489.5 | 756.3 | 7.26× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,514.0 | 4,065.8 | 7.26× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 217,174.6 | 29,895.0 | 7.26× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,759.6 | 5,054.8 | 7.27× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,547.1 | 4,061.9 | 7.27× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,758.1 | 5,046.7 | 7.28× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,194.8 | 712.7 | 7.29× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,214.7 | 715.4 | 7.29× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,034.1 | 553.1 | 7.29× faster |
| 2D vector squared length | pre-existing rows | 382.6 | 52.3 | 7.31× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,724.4 | 235.4 | 7.32× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,295.2 | 857.7 | 7.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,461.1 | 471.4 | 7.34× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,037.9 | 958.3 | 7.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 399.4 | 54.4 | 7.35× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 364.6 | 49.5 | 7.37× faster |
| unique: return index | 8 elements | 2,641.7 | 358.3 | 7.37× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 9,109.4 | 1,229.1 | 7.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 208.0 | 7.41× faster |
| linspace: dtype=bool | 512 samples | 3,397.9 | 458.4 | 7.41× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 401.7 | 54.0 | 7.43× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,350.2 | 2,599.6 | 7.44× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,378.1 | 2,600.8 | 7.45× faster |
| unique: return index | 512 elements | 13,700.0 | 1,835.5 | 7.46× faster |
| outer | 1,024 elements | 7,788.4 | 1,040.6 | 7.48× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,861.0 | 515.8 | 7.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 417.0 | 7.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 249.9 | 7.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,162.7 | 154.9 | 7.51× faster |
| cumsum | 3 elements | 857.0 | 114.2 | 7.51× faster |
| argmin | 1,024 elements | 1,301.0 | 172.8 | 7.53× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,837.3 | 2,102.9 | 7.53× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,152.1 | 285.5 | 7.54× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,890.2 | 2,104.6 | 7.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,039.6 | 666.7 | 7.56× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,733.4 | 361.3 | 7.57× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,404.7 | 581.8 | 7.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,042.1 | 665.1 | 7.58× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,702.1 | 224.4 | 7.59× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,500.2 | 43,560.6 | 7.59× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,496.7 | 987.1 | 7.59× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,145.7 | 150.8 | 7.60× faster |
| outer | 3 elements | 1,087.0 | 143.0 | 7.60× faster |
| allclose | 1,024 elements | 10,850.0 | 1,426.4 | 7.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,167.0 | 416.0 | 7.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,472.7 | 456.1 | 7.61× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,217.7 | 43,486.1 | 7.62× faster |
| Arguments: interp period | 8 elements | 5,343.0 | 701.1 | 7.62× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,039.6 | 1,579.2 | 7.62× faster |
| vector norm: ord=1, axis=0 | 8 elements | 954.1 | 125.0 | 7.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| Output reuse: all | 512 × 3, float64 | 4,706.3 | 613.6 | 7.67× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 171,578.7 | 22,362.9 | 7.67× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,311.1 | 561.0 | 7.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 563.8 | 73.3 | 7.69× faster |
| linspace: dtype=int64 | 8 samples | 2,983.4 | 387.5 | 7.70× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,617.7 | 339.9 | 7.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 541.0 | 7.70× faster |
| Array protocol: contains | 1,024 int64 elements | 1,157.7 | 149.8 | 7.73× faster |
| Output reuse: prod | 8 × 3, float64 | 1,069.6 | 138.3 | 7.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 458.0 | 7.73× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,846.4 | 626.7 | 7.73× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,237.8 | 675.5 | 7.75× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 199,540.3 | 25,666.5 | 7.77× faster |
| isposinf | 1,024 elements | 1,495.0 | 192.3 | 7.77× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,104.5 | 655.0 | 7.79× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,871.5 | 881.6 | 7.79× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,503.6 | 4,288.0 | 7.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.5 | 250.1 | 7.83× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,107.3 | 141.4 | 7.83× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,366.9 | 810.6 | 7.85× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,138.9 | 654.2 | 7.85× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 166.5 | 7.88× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,851.8 | 488.3 | 7.89× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,634.4 | 460.5 | 7.89× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,477.8 | 187.1 | 7.90× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,363.4 | 552.2 | 7.90× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,708.5 | 1,479.5 | 7.91× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 307,916.8 | 38,875.0 | 7.92× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 307,775.0 | 38,816.6 | 7.93× faster |
| coplanar: integer points | 10,000 elements | 90,677.1 | 11,434.7 | 7.93× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,111.6 | 140.1 | 7.93× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 166.9 | 7.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,628.1 | 453.4 | 8.00× faster |
| take | 1,024 elements | 2,899.0 | 362.3 | 8.00× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 203,150.9 | 25,387.6 | 8.00× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 578,162.8 | 72,140.0 | 8.01× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,950.0 | 2,612.5 | 8.02× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 268,729.8 | 33,469.5 | 8.03× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,641.8 | 453.1 | 8.04× faster |
| Output reuse: amin | 8 × 3, float64 | 1,163.2 | 144.4 | 8.06× faster |
| squared distance | 3 elements | 618.9 | 76.8 | 8.06× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,101.6 | 260.6 | 8.06× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,631.0 | 450.2 | 8.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,219.9 | 644.5 | 8.10× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,739.3 | 337.8 | 8.11× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 270,917.9 | 33,407.5 | 8.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,354.5 | 167.0 | 8.11× faster |
| 3D vector squared distance | pre-existing rows | 621.5 | 76.6 | 8.12× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,716.8 | 211.1 | 8.13× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,676.4 | 451.3 | 8.15× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,642.2 | 201.6 | 8.15× faster |
| random.uniform | 3 elements | 1,088.5 | 133.5 | 8.15× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,792.8 | 20,093.2 | 8.15× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,682.7 | 451.5 | 8.16× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,791.8 | 219.2 | 8.18× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,411.5 | 1,151.0 | 8.18× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,227.1 | 150.0 | 8.18× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,431.2 | 295.8 | 8.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.0 | 375.0 | 8.22× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,813.4 | 220.2 | 8.24× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 166.9 | 8.24× faster |
| isneginf | 3 elements | 808.3 | 98.1 | 8.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 333.1 | 8.26× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,677.8 | 19,809.0 | 8.26× faster |
| var | 1,024 elements | 5,181.0 | 625.9 | 8.28× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,275.6 | 47,862.7 | 8.28× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,857.9 | 465.5 | 8.29× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,182.4 | 47,786.4 | 8.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.5 | 417.0 | 8.29× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,454.2 | 295.9 | 8.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,815.2 | 580.4 | 8.30× faster |
| diagflat | 3 elements | 2,224.1 | 267.9 | 8.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,815.8 | 459.3 | 8.31× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 292,924.2 | 35,198.3 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.5 | 500.0 | 8.33× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,660.5 | 439.3 | 8.33× faster |
| std | 1,024 elements | 5,451.4 | 653.8 | 8.34× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,865.7 | 463.5 | 8.34× faster |
| 2D vector squared distance | pre-existing rows | 619.9 | 74.2 | 8.35× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,359.4 | 1,119.9 | 8.36× faster |
| cumprod | 3 elements | 801.4 | 95.6 | 8.38× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,475.7 | 532.4 | 8.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.1 | 208.0 | 8.41× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,441.6 | 645.9 | 8.42× faster |
| indices | 2 × 2 | 1,520.3 | 179.2 | 8.49× faster |
| linspace: retstep=True | 512 samples | 2,829.2 | 333.3 | 8.49× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,795.9 | 329.2 | 8.49× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,125.0 | 250.1 | 8.50× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,325.3 | 508.0 | 8.51× faster |
| cross | 1,024 × 3 | 15,104.4 | 1,770.9 | 8.53× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,562.5 | 1,354.5 | 8.54× faster |
| Arguments: index memoryview | 8 × 3, float64 | 951.0 | 111.2 | 8.55× faster |
| linspace: endpoint=False | 512 samples | 2,637.5 | 308.4 | 8.55× faster |
| Output reuse: any | 8 × 3, float64 | 1,108.3 | 129.5 | 8.56× faster |
| Output reuse: all | 8 × 3, float64 | 1,107.6 | 129.2 | 8.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,792.0 | 208.5 | 8.59× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.5 | 8.59× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 167.1 | 8.60× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 399.3 | 46.4 | 8.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,831.1 | 442.1 | 8.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.1 | 375.0 | 8.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 238,253.5 | 27,473.1 | 8.67× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 398.7 | 45.8 | 8.70× faster |
| logical and: int64 / int scalar first | 576 elements | 1,091.2 | 125.4 | 8.70× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,089.6 | 125.0 | 8.72× faster |
| linspace: dtype=bool | 8 samples | 2,760.4 | 316.6 | 8.72× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 13,032.5 | 1,494.2 | 8.72× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 167.1 | 8.73× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,183.1 | 17,437.1 | 8.73× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.6 | 167.0 | 8.73× faster |
| zeros like | 3 elements | 634.1 | 72.6 | 8.74× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 238,298.4 | 27,225.2 | 8.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,291.5 | 375.0 | 8.78× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 804.0 | 91.6 | 8.78× faster |
| logical and: int64 / int scalar | 576 elements | 1,093.2 | 124.3 | 8.80× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,202.8 | 591.3 | 8.80× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,016.9 | 115.5 | 8.80× faster |
| Output reuse: logical xor | 8 × 3, float64 | 873.5 | 98.6 | 8.86× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 239,561.9 | 26,995.1 | 8.87× faster |
| linspace: retstep=True | 8 samples | 2,408.4 | 270.8 | 8.89× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,680.5 | 301.0 | 8.90× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,777.5 | 199.6 | 8.91× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,103.0 | 236.0 | 8.91× faster |
| ptp | 3 elements | 1,329.0 | 148.9 | 8.93× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,078.1 | 456.6 | 8.93× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 239,436.8 | 26,808.3 | 8.93× faster |
| Output reuse: any | 512 × 3, float64 | 4,113.6 | 458.6 | 8.97× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 209.0 | 8.97× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 209.0 | 8.97× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,783.8 | 198.8 | 8.97× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 167.1 | 8.98× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,085.1 | 454.8 | 8.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,255.5 | 584.1 | 9.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.4 | 187.5 | 9.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.1 | 458.0 | 9.01× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,075.7 | 230.3 | 9.01× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,357.9 | 592.7 | 9.04× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,367.5 | 593.8 | 9.04× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,352.5 | 592.1 | 9.04× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,093.8 | 2,212.5 | 9.08× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,382.9 | 592.3 | 9.09× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,616.6 | 616.7 | 9.11× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,516.7 | 385.5 | 9.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,042.0 | 333.1 | 9.13× faster |
| linspace: endpoint=False | 8 samples | 2,208.3 | 241.7 | 9.14× faster |
| interp.periodic | 3 elements | 5,289.6 | 578.9 | 9.14× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,685.7 | 292.5 | 9.18× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 308,140.2 | 33,484.7 | 9.20× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,275.1 | 138.5 | 9.20× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,908.8 | 532.3 | 9.22× faster |
| prod | 3 elements | 850.4 | 92.1 | 9.24× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 309,007.2 | 33,422.1 | 9.25× faster |
| distance | 3 elements | 949.1 | 102.6 | 9.25× faster |
| 3D vector distance | pre-existing rows | 949.3 | 102.5 | 9.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 292.0 | 9.27× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,834.9 | 29,162.6 | 9.29× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,467.0 | 29,093.1 | 9.30× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,970.6 | 533.4 | 9.32× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,092.3 | 116.8 | 9.35× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,312.1 | 140.2 | 9.36× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 258,343.9 | 27,551.3 | 9.38× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,163.5 | 124.1 | 9.38× faster |
| any | 3 elements | 1,095.5 | 116.5 | 9.41× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,293.1 | 562.0 | 9.42× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,895.7 | 307.3 | 9.42× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,101.6 | 116.9 | 9.43× faster |
| Output reuse: logical and | 8 × 3, float64 | 891.6 | 94.6 | 9.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 259,484.2 | 27,520.1 | 9.43× faster |
| linspace: dtype=float64 | 512 samples | 3,000.0 | 316.6 | 9.48× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 258,523.5 | 27,234.9 | 9.49× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 258,682.2 | 27,226.6 | 9.50× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,693.4 | 598.5 | 9.51× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,165.4 | 437.8 | 9.51× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,668.8 | 1,331.2 | 9.52× faster |
| linspace | 1,024 elements | 2,967.8 | 311.6 | 9.52× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,446.1 | 151.7 | 9.54× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 258,666.1 | 27,116.6 | 9.54× faster |
| 2D vector distance | pre-existing rows | 945.6 | 98.9 | 9.56× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 259,800.0 | 27,175.1 | 9.56× faster |
| nansum | 1,024 elements, finite/NaN | 4,153.3 | 434.2 | 9.57× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,154.2 | 225.0 | 9.57× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,526.6 | 159.0 | 9.60× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 130,701.9 | 13,603.4 | 9.61× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,839.6 | 27,017.7 | 9.62× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,545.2 | 160.2 | 9.64× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,550.0 | 160.5 | 9.66× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,183.3 | 225.0 | 9.70× faster |
| isclose | 1,024 elements | 9,821.4 | 1,012.0 | 9.71× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 366,698.4 | 37,771.6 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,084.0 | 624.9 | 9.74× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,366.0 | 37,703.1 | 9.74× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,352.1 | 1,266.7 | 9.75× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,985.7 | 510.9 | 9.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,042.0 | 209.0 | 9.77× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,957.4 | 26,596.9 | 9.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 625.0 | 9.80× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,437.4 | 1,268.7 | 9.80× faster |
| Array method: all | 3 elements | 649.0 | 66.2 | 9.81× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,621.1 | 1,179.3 | 9.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,166.0 | 625.0 | 9.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,166.0 | 624.9 | 9.87× faster |
| Output reuse: take | 512 × 3, float64 | 3,842.5 | 387.0 | 9.93× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 98,622.5 | 9,917.3 | 9.94× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,580.7 | 259.3 | 9.95× faster |
| clip | 3 elements | 1,156.2 | 115.8 | 9.99× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,058.3 | 306.2 | 9.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 417.0 | 9.99× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,172.9 | 116.9 | 10.04× faster |
| Output reuse: take | 8 × 3, float64 | 968.1 | 96.5 | 10.04× faster |
| Output reuse: logical or | 8 × 3, float64 | 876.4 | 87.0 | 10.08× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,712.2 | 565.0 | 10.11× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,617.0 | 158.3 | 10.21× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,107.9 | 399.3 | 10.29× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,587.4 | 154.3 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,437.5 | 625.0 | 10.30× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,117.9 | 399.4 | 10.31× faster |
| isposinf | 3 elements | 1,041.5 | 100.9 | 10.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,458.0 | 625.0 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,458.0 | 625.0 | 10.33× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,169.3 | 14,712.0 | 10.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,499.9 | 624.9 | 10.40× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,106.0 | 14,616.9 | 10.41× faster |
| linspace: dtype=float64 | 8 samples | 2,562.5 | 245.9 | 10.42× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,039.7 | 192.7 | 10.58× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,128.8 | 666.7 | 10.69× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,728.1 | 441.1 | 10.72× faster |
| roll | 1,024 elements | 3,494.5 | 325.0 | 10.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,645.7 | 152.7 | 10.78× faster |
| sum | 3 elements | 846.9 | 78.5 | 10.79× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,648.8 | 152.7 | 10.80× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,437.5 | 869.8 | 10.85× faster |
| amax | 3 elements | 818.2 | 75.4 | 10.85× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,618.2 | 148.6 | 10.89× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,156.5 | 380.2 | 10.93× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 272,701.7 | 24,931.3 | 10.94× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 272,659.2 | 24,921.9 | 10.94× faster |
| amin | 3 elements | 818.5 | 74.8 | 10.94× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,218.9 | 24,687.4 | 10.95× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 41,069.3 | 3,750.0 | 10.95× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,098.5 | 647.7 | 10.96× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,865.9 | 24,700.9 | 10.97× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,124.8 | 4,384.5 | 10.98× faster |
| linalg.norm | 3 elements | 679.8 | 61.7 | 11.02× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 7,510.8 | 680.4 | 11.04× faster |
| 3D vector length (norm) | pre-existing rows | 681.6 | 61.7 | 11.05× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 414,726.0 | 37,429.8 | 11.08× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 7,559.0 | 680.0 | 11.12× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,183.3 | 645.8 | 11.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.1 | 208.0 | 11.21× faster |
| 2D vector length (norm) | pre-existing rows | 681.3 | 60.7 | 11.22× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,747.2 | 19,128.5 | 11.23× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,565.7 | 406.0 | 11.24× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,186.6 | 19,172.2 | 11.28× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,035.9 | 91.7 | 11.30× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,697.2 | 18,913.4 | 11.35× faster |
| squared length | 16,384 values, stepped bool | 5,496.4 | 483.9 | 11.36× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 7,818.7 | 686.5 | 11.39× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 7,824.0 | 686.5 | 11.40× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,752.9 | 18,969.5 | 11.43× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 311,375.0 | 27,250.0 | 11.43× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,723.9 | 412.9 | 11.44× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 2,964.6 | 258.3 | 11.48× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 313,408.4 | 27,116.8 | 11.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.5 | 209.0 | 11.56× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,225.5 | 105.8 | 11.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,569.5 | 135.4 | 11.59× faster |
| random.randint | 3 elements | 2,189.6 | 188.7 | 11.60× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,019.8 | 87.2 | 11.70× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,416.6 | 802.0 | 11.74× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 41,180.7 | 3,500.0 | 11.77× faster |
| interp | 1,024 elements | 4,965.8 | 421.8 | 11.77× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,082.2 | 424.8 | 11.96× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,111.2 | 343.5 | 11.97× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,902.1 | 1,237.5 | 12.04× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 366,291.6 | 30,366.6 | 12.06× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,420.8 | 283.3 | 12.07× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 367,958.2 | 30,425.0 | 12.09× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,402.9 | 445.9 | 12.12× faster |
| Arguments: size axis | 8 × 3, float64 | 1,272.7 | 105.0 | 12.12× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,080.7 | 12,523.9 | 12.14× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,072.6 | 12,503.0 | 12.16× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,006.0 | 12,481.8 | 12.18× faster |
| Arguments: size axis | 512 × 3, float64 | 1,320.8 | 108.4 | 12.19× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,067.7 | 333.3 | 12.20× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,481.3 | 120.9 | 12.25× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,069.4 | 329.9 | 12.34× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 375,616.6 | 30,383.2 | 12.36× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,684.3 | 216.9 | 12.38× faster |
| mean | 3 elements | 1,374.7 | 110.7 | 12.41× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 139,216.6 | 11,191.6 | 12.44× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 379,866.8 | 30,291.8 | 12.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,771.1 | 459.0 | 12.57× faster |
| any | 1,024 elements | 1,478.7 | 117.2 | 12.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,219.1 | 175.8 | 12.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,219.6 | 175.6 | 12.64× faster |
| Output reuse: mean | 8 × 3, float64 | 1,988.6 | 156.8 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,812.5 | 458.0 | 12.69× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 413,750.0 | 32,533.2 | 12.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.0 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,854.5 | 459.0 | 12.75× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,936.3 | 151.5 | 12.78× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,454.6 | 421.2 | 12.95× faster |
| all | 3 elements | 1,058.2 | 81.5 | 12.99× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,551.9 | 349.4 | 13.03× faster |
| linalg.det | 3 × 3 | 1,439.9 | 110.4 | 13.04× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,865.7 | 16,279.9 | 13.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,270.5 | 250.0 | 13.08× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,103.1 | 313.4 | 13.09× faster |
| determinant | 3 × 3 | 1,448.5 | 110.5 | 13.11× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,969.1 | 16,186.6 | 13.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 250.1 | 13.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.5 | 229.5 | 13.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,083.5 | 458.0 | 13.28× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,750.0 | 131.6 | 13.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,125.0 | 458.0 | 13.37× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,192.3 | 2,629.4 | 13.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,146.0 | 459.0 | 13.39× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,376.1 | 401.5 | 13.39× faster |
| sum | 128 values, packed bool | 1,224.4 | 91.3 | 13.42× faster |
| Output reuse: clip | 8 × 3, float64 | 1,162.5 | 86.4 | 13.46× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,725.0 | 2,279.2 | 13.48× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,254.4 | 463.6 | 13.49× faster |
| sum | 16,384 values, packed bool | 4,713.9 | 349.3 | 13.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 763.0 | 56.5 | 13.51× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,862.5 | 137.5 | 13.55× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,032,375.0 | 149,425.0 | 13.60× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,457.6 | 107.1 | 13.61× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,076,541.8 | 299,408.4 | 13.62× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 68,291.0 | 5,015.4 | 13.62× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,902.6 | 3,041.7 | 13.78× faster |
| unique: return counts | 8 elements | 4,383.4 | 316.7 | 13.84× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,180.7 | 2,972.0 | 13.86× faster |
| argwhere | 3 elements | 1,258.5 | 90.8 | 13.86× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,371.6 | 387.5 | 13.86× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,339.6 | 2,258.4 | 13.88× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 108,305.3 | 7,764.0 | 13.95× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 106,236.0 | 7,611.3 | 13.96× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 249.9 | 14.00× faster |
| linspace | 3 elements | 2,267.8 | 161.0 | 14.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,167.0 | 437.5 | 14.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,541.0 | 250.0 | 14.16× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,662.9 | 187.5 | 14.20× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 60,512.9 | 4,257.5 | 14.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,333.0 | 375.0 | 14.22× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 16,181.8 | 1,136.4 | 14.24× faster |
| tile | 3 elements | 1,631.0 | 114.5 | 14.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,270.5 | 229.5 | 14.25× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 106,444.7 | 7,430.7 | 14.33× faster |
| normalize | 3 elements | 1,069.4 | 74.4 | 14.37× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 267,249.5 | 18,557.2 | 14.40× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 106,458.3 | 7,389.0 | 14.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 208.0 | 14.42× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,027.7 | 139.5 | 14.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 268,727.6 | 18,478.0 | 14.54× faster |
| roll | 3 elements | 3,293.5 | 226.4 | 14.55× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,089.2 | 18,431.8 | 14.60× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,294.9 | 18,422.0 | 14.62× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,065.1 | 414.9 | 14.62× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,330.0 | 18,308.6 | 14.66× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,643.9 | 18,322.7 | 14.66× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,110.2 | 143.6 | 14.70× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,779.8 | 2,630.2 | 14.74× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,693.7 | 2,283.4 | 14.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,439.6 | 18,301.8 | 14.78× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,641.7 | 516.7 | 14.79× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,424.5 | 18,200.4 | 14.86× faster |
| 3D vector normalization | pre-existing rows | 1,108.2 | 74.4 | 14.89× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 5,084.8 | 340.6 | 14.93× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 75,219.6 | 5,013.8 | 15.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,918.7 | 2,258.4 | 15.02× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 13,416.7 | 891.7 | 15.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 354.5 | 15.16× faster |
| 2D vector normalization | pre-existing rows | 1,102.6 | 72.6 | 15.18× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,550,041.6 | 299,408.4 | 15.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,396.0 | 354.5 | 15.22× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,274,433.4 | 149,400.0 | 15.22× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,239.7 | 343.4 | 15.26× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,885.3 | 382.2 | 15.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.5 | 208.0 | 15.42× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 13,062.5 | 845.9 | 15.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,317.7 | 149.4 | 15.51× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,420.0 | 91.5 | 15.53× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,473.8 | 157.9 | 15.67× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,154.2 | 762.5 | 15.94× faster |
| Output reuse: var | 8 × 3, float64 | 4,939.3 | 308.2 | 16.02× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,068.9 | 315.7 | 16.05× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,741.7 | 416.7 | 16.18× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,763.5 | 417.3 | 16.21× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 16,212.2 | 996.2 | 16.27× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 16,261.4 | 996.3 | 16.32× faster |
| Arguments: unique options | 8 elements | 7,413.1 | 453.5 | 16.34× faster |
| Arguments: unique equal nan | 8 elements | 4,256.2 | 259.8 | 16.38× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 16,242.4 | 988.6 | 16.43× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,452.1 | 1,668.7 | 16.45× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,470.9 | 1,666.7 | 16.48× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,703.0 | 769.9 | 16.50× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 293,351.9 | 17,729.8 | 16.55× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,749.0 | 1,674.1 | 16.58× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 294,807.8 | 17,721.9 | 16.64× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 294,905.8 | 17,720.2 | 16.64× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,385.5 | 1,641.7 | 16.68× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 297,118.0 | 17,757.3 | 16.73× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,564.6 | 1,641.7 | 16.79× faster |
| random.seed | seed value | 1,519.6 | 90.4 | 16.81× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,000.0 | 291.5 | 17.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,729.5 | 334.0 | 17.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 333.1 | 17.26× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,041.5 | 291.0 | 17.33× faster |
| nanmin | 3 elements, finite/NaN | 1,544.9 | 89.2 | 17.33× faster |
| Output reuse: std | 8 × 3, float64 | 5,220.2 | 300.4 | 17.38× faster |
| Output reuse: isposinf | 8 × 3, float64 | 979.9 | 56.3 | 17.42× faster |
| nanmax | 3 elements, finite/NaN | 1,544.7 | 88.4 | 17.47× faster |
| linspace: subnormal scalar endpoints | 8 samples | 2,891.6 | 162.5 | 17.79× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,780.8 | 11,967.0 | 17.95× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,159.6 | 285.6 | 18.06× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,894.5 | 11,874.9 | 18.10× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,289.1 | 612.4 | 18.43× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,122.9 | 1,400.0 | 18.66× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,260.5 | 1,400.0 | 18.76× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,500.0 | 292.1 | 18.83× faster |
| Array protocol: contains | 3 int64 elements | 959.2 | 50.8 | 18.90× faster |
| Arguments: var correction | 8 × 3, float64 | 5,083.9 | 266.5 | 19.08× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,625.0 | 1,377.1 | 19.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,882.0 | 148.8 | 19.37× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,766.7 | 1,375.0 | 19.47× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,687.5 | 292.0 | 19.48× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 278,086.6 | 14,024.5 | 19.83× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 278,221.8 | 14,007.7 | 19.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,998.9 | 149.7 | 20.03× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 280,273.6 | 13,990.0 | 20.03× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 280,475.5 | 13,984.4 | 20.06× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,570.8 | 670.8 | 20.23× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,292.1 | 503.9 | 20.43× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,803.4 | 10,885.8 | 20.65× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,834.9 | 10,877.2 | 20.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,237.0 | 10,202.2 | 20.80× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 227,101.7 | 10,904.5 | 20.83× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 227,027.8 | 10,884.8 | 20.86× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,854.0 | 10,210.7 | 20.94× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,836.5 | 10,184.3 | 21.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,724.2 | 10,173.5 | 21.01× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 3,411.8 | 162.1 | 21.05× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,033.5 | 237.7 | 21.18× faster |
| unique: return counts | 512 elements | 7,466.7 | 350.0 | 21.33× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,471.7 | 255.4 | 21.42× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,358.3 | 9,780.6 | 21.71× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,822.9 | 9,834.6 | 21.74× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,941.3 | 9,836.1 | 21.75× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,895.6 | 9,827.1 | 21.77× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,266.5 | 101.3 | 22.38× faster |
| Arguments: std correction | 8 × 3, float64 | 5,396.8 | 239.5 | 22.54× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,357.3 | 236.3 | 22.68× faster |
| nansum | 3 elements, finite/NaN | 2,159.2 | 91.8 | 23.53× faster |
| unique | 3 elements | 3,687.0 | 156.0 | 23.63× faster |
| coplanar: integer points | 576 elements | 18,482.4 | 694.0 | 26.63× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,172.0 | 156.5 | 26.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,514.1 | 9,106.6 | 27.18× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,504.0 | 9,015.9 | 27.45× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,165.3 | 150.3 | 27.71× faster |
| unique | 1,024 elements | 13,567.1 | 485.1 | 27.97× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 177,733.3 | 6,279.1 | 28.31× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,939.3 | 1,333.1 | 28.46× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,449.1 | 359.5 | 29.07× faster |
| Arguments: isclose atol | 8 × 3, float64 | 7,532.0 | 252.7 | 29.81× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,563.9 | 520.9 | 29.88× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 7,560.8 | 252.3 | 29.97× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 288,366.0 | 9,507.7 | 30.33× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 288,473.5 | 9,405.9 | 30.67× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,097.9 | 583.3 | 31.03× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 336,159.3 | 10,762.7 | 31.23× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 335,448.2 | 10,696.8 | 31.36× faster |
| unique: axis=0, return index | 8 × 2 | 13,093.7 | 416.7 | 31.42× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 27,614.6 | 859.4 | 32.13× faster |
| unique: axis=0, return counts | 512 × 2 | 127,481.2 | 3,900.0 | 32.69× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,041.2 | 850.3 | 32.98× faster |
| unique: axis=0, return counts | 8 × 2 | 14,664.6 | 429.2 | 34.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,687.5 | 4,070.8 | 35.05× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 8,528.5 | 230.4 | 37.01× faster |
| std | 3 elements | 4,718.8 | 123.2 | 38.29× faster |
| isclose | 3 elements | 7,517.5 | 190.5 | 39.46× faster |
| unique: axis=0, return index | 512 × 2 | 135,368.7 | 3,379.2 | 40.06× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 60,486.0 | 1,395.7 | 43.34× faster |
| var | 3 elements | 4,402.4 | 93.3 | 47.17× faster |
| Arguments: allclose atol | 8 × 3, float64 | 8,466.0 | 176.7 | 47.92× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 8,474.0 | 175.8 | 48.19× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 312,562.8 | 6,483.3 | 48.21× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 310,031.7 | 6,416.8 | 48.32× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,190.8 | 4,826.6 | 50.39× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,419.4 | 4,817.6 | 50.53× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,190.1 | 4,735.4 | 51.36× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,543.8 | 4,697.0 | 51.85× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 321,123.9 | 5,775.3 | 55.60× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 293,540.4 | 5,219.3 | 56.24× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 320,501.9 | 5,673.3 | 56.49× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 293,439.1 | 5,129.5 | 57.21× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 276,959.2 | 4,833.7 | 57.30× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 277,011.4 | 4,726.1 | 58.61× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 9,437.1 | 148.3 | 63.62× faster |
| allclose | 3 elements | 8,414.6 | 124.8 | 67.43× faster |
| 3D vector cross product | pre-existing rows | 9,491.5 | 79.6 | 119.18× faster |
| cross | 3 elements | 9,569.8 | 79.7 | 120.06× faster |
| Array protocol: repr | 3 int64 elements | 9,894.0 | 81.8 | 120.97× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,348.3 | 131.6 | 192.67× faster |
| coplanar | 4 points | 11,851.0 | 49.9 | 237.52× faster |
| coplanar | 1,024 points | 703,600.8 | 1,082.5 | 649.98× faster |
| get vector math | Python setting | — | 41.6 | — |
| set vector math | Python setting | — | 40.7 | — |
| vector math | Python setting | — | 760.8 | — |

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

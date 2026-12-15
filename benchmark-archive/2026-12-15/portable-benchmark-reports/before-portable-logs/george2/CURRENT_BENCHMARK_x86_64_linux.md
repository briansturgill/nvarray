# nvarray full benchmark (x86_64, linux)

**2026-12-15 11:59 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1906/1997**
Median nvarray vs NumPy: **2.48× faster** · Average nvarray vs NumPy: **4.44× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 742.4 | 2,873.1 | 3.87× slower |
| rint **NumPy wins** | 1,024 elements | 647.6 | 1,971.0 | 3.04× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 750.0 | 2,209.2 | 2.95× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 753.9 | 2,194.8 | 2.91× slower |
| floor **NumPy wins** | 1,024 elements | 599.3 | 1,643.3 | 2.74× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 754.6 | 2,038.1 | 2.70× slower |
| ceil **NumPy wins** | 1,024 elements | 617.3 | 1,643.6 | 2.66× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 1,390.7 | 3,324.3 | 2.39× slower |
| trunc **NumPy wins** | 1,024 elements | 657.0 | 1,443.8 | 2.20× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 912.8 | 1,890.0 | 2.07× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,243.2 | 12,446.0 | 1.99× slower |
| right shift **NumPy wins** | 1,024 elements | 952.9 | 1,724.4 | 1.81× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,764.0 | 6,004.9 | 1.60× slower |
| random.uniform **NumPy wins** | 1,024 elements | 7,920.2 | 12,553.4 | 1.58× slower |
| divide **NumPy wins** | 1,024 elements | 938.8 | 1,442.6 | 1.54× slower |
| true divide **NumPy wins** | 1,024 elements | 976.8 | 1,445.8 | 1.48× slower |
| round **NumPy wins** | 1,024 elements | 1,282.4 | 1,893.0 | 1.48× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 795.8 | 1,152.6 | 1.45× slower |
| Output reuse: not equal **NumPy wins** | 512 × 3, float64 | 814.6 | 1,177.6 | 1.45× slower |
| count nonzero **NumPy wins** | 1,024 elements | 785.4 | 1,103.5 | 1.41× slower |
| around **NumPy wins** | 1,024 elements | 1,409.7 | 1,945.6 | 1.38× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,101.5 | 2,778.5 | 1.32× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,265.1 | 12,238.3 | 1.32× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,232.0 | 8,174.4 | 1.31× slower |
| arctan **NumPy wins** | 1,024 elements | 6,217.3 | 7,998.6 | 1.29× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,030.0 | 7,500.0 | 1.24× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,659.1 | 4,530.9 | 1.24× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,091.5 | 7,534.5 | 1.24× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,654.1 | 4,509.6 | 1.23× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,785.0 | 2,202.5 | 1.23× slower |
| Output reuse: remainder **NumPy wins** | 512 × 3, float64 | 12,106.7 | 14,931.3 | 1.23× slower |
| left shift **NumPy wins** | 1,024 elements | 658.5 | 798.0 | 1.21× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 13,359.1 | 16,076.6 | 1.20× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,497.4 | 1,797.2 | 1.20× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 8,902.9 | 10,679.2 | 1.20× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 805.1 | 964.0 | 1.20× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 24,146.2 | 28,845.5 | 1.19× slower |
| isfinite **NumPy wins** | 1,024 elements | 605.1 | 720.7 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 18,373.0 | 21,812.5 | 1.19× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,380.2 | 1,616.2 | 1.17× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 2,044.6 | 2,393.3 | 1.17× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 818.3 | 957.8 | 1.17× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,860.5 | 20,872.5 | 1.17× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,945.0 | 20,845.5 | 1.16× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 16,989.5 | 19,598.5 | 1.15× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,023.0 | 19,575.0 | 1.15× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 815.0 | 936.1 | 1.15× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 581.0 | 664.1 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 19,189.0 | 21,658.5 | 1.13× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,935.0 | 19,074.5 | 1.13× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,965.0 | 19,085.5 | 1.12× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 661.0 | 738.9 | 1.12× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 920.0 | 1,021.0 | 1.11× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,983.0 | 21,047.5 | 1.11× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,055.0 | 21,047.0 | 1.10× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,789.5 | 19,618.5 | 1.10× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,844.0 | 19,591.5 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 19,752.5 | 21,566.5 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 19,767.5 | 21,518.5 | 1.09× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,164.1 | 68,600.5 | 1.09× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,485.0 | 20,070.0 | 1.09× slower |
| unique **NumPy wins** | 1,024 elements | 10,181.1 | 11,047.4 | 1.09× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 935.5 | 1,013.5 | 1.08× slower |
| integer operator.equal **NumPy wins** | 1,024 elements, int64 | 609.1 | 658.2 | 1.08× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 14,457.0 | 15,617.7 | 1.08× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,388.7 | 1,495.6 | 1.08× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,695.0 | 20,114.5 | 1.08× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 629.4 | 675.7 | 1.07× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,053.4 | 68,595.9 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.8 | 88.3 | 1.07× slower |
| logical not **NumPy wins** | 1,024 elements | 1,066.6 | 1,128.8 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.5 | 86.6 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.7 | 87.4 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 82.3 | 85.8 | 1.04× slower |
| remainder **NumPy wins** | 1,024 elements | 8,043.9 | 8,370.9 | 1.04× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,358.0 | 19,094.5 | 1.04× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 18,289.5 | 18,980.0 | 1.04× slower |
| mod **NumPy wins** | 1,024 elements | 8,049.5 | 8,346.0 | 1.04× slower |
| power **NumPy wins** | 1,024 elements | 16,713.3 | 17,199.7 | 1.03× slower |
| pow **NumPy wins** | 1,024 elements | 16,723.1 | 17,191.5 | 1.03× slower |
| vecdot **NumPy wins** | 1,024 elements | 914.7 | 938.8 | 1.03× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 612.1 | 626.6 | 1.02× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 612.8 | 626.7 | 1.02× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 650.4 | 665.1 | 1.02× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 653.2 | 666.6 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 654.7 | 664.9 | 1.02× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 9,530.8 | 9,667.1 | 1.01× slower |
| mean method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 68,140.0 | 68,674.4 | 1.01× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 2,534.9 | 2,553.2 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 661.8 | 664.7 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.2 | 47.3 | 1.00× slower |
| Output reuse: signbit | 512 × 3, float64 | 597.2 | 597.1 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 47.4 | 47.1 | 1.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,109.2 | 68,671.1 | 1.01× faster |
| integer operator.not equal | 1,024 elements, int64 | 662.7 | 658.4 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 26,397.5 | 25,785.8 | 1.02× faster |
| integer operator.less | 1,024 elements, int64 | 677.1 | 659.0 | 1.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 793.9 | 772.3 | 1.03× faster |
| integer operator.greater | 1,024 elements, int64 | 676.9 | 658.4 | 1.03× faster |
| integer operator.less equal | 1,024 elements, int64 | 680.5 | 659.5 | 1.03× faster |
| Output reuse: isnan | 512 × 3, float64 | 627.6 | 607.5 | 1.03× faster |
| integer operator.absolute | 1,024 elements, int64 | 642.0 | 621.2 | 1.03× faster |
| integer operator.greater equal | 1,024 elements, int64 | 682.2 | 658.3 | 1.04× faster |
| Output reuse: log | 512 × 3, float64 | 8,807.3 | 8,469.1 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,170.0 | 16,503.0 | 1.04× faster |
| linalg.norm | 1,024 elements | 1,105.4 | 1,061.8 | 1.04× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.3 | 135.4 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,100.1 | 60,029.2 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,675.6 | 67,218.9 | 1.05× faster |
| isinf | 1,024 elements | 585.9 | 554.6 | 1.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,755.0 | 3,536.5 | 1.06× faster |
| floor divide | 1,024 elements | 9,106.1 | 8,568.1 | 1.06× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,115.5 | 1,046.0 | 1.07× faster |
| log | 1,024 elements | 6,133.5 | 5,746.9 | 1.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,667.0 | 16,530.5 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,826.8 | 12,902.5 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 218.1 | 203.4 | 1.07× faster |
| Output reuse: square | 512 × 3, float64 | 741.8 | 691.5 | 1.07× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,342.5 | 2,162.8 | 1.08× faster |
| pow | 3 elements | 412.8 | 379.0 | 1.09× faster |
| power | 3 elements | 413.0 | 378.4 | 1.09× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,280.2 | 2,086.7 | 1.09× faster |
| Array method: tolist | 3 elements | 124.7 | 114.1 | 1.09× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,928.5 | 22,793.0 | 1.09× faster |
| integer remainder | 1,024 elements, int64 | 8,348.5 | 7,632.1 | 1.09× faster |
| in-place mod | 1,024 elements | 9,078.0 | 8,287.0 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 880.0 | 801.5 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,725.8 | 2,481.3 | 1.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,308.0 | 4,830.0 | 1.10× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 942.0 | 856.0 | 1.10× faster |
| normalize | 1,024 elements | 2,669.2 | 2,423.9 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 136.5 | 123.8 | 1.10× faster |
| integer mod | 1,024 elements, int64 | 8,450.7 | 7,643.8 | 1.11× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,646.5 | 3,295.5 | 1.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,298.5 | 4,787.5 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 862.5 | 778.0 | 1.11× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,470.5 | 7,624.3 | 1.11× faster |
| Output reuse: arctan | 8 × 3, float64 | 519.9 | 467.7 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 287.8 | 258.7 | 1.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,398.4 | 16,517.9 | 1.11× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,002.5 | 900.0 | 1.11× faster |
| Output reuse: log1p | 8 × 3, float64 | 563.7 | 504.1 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 138.4 | 123.0 | 1.13× faster |
| log1p | 1,024 elements | 8,378.6 | 7,433.9 | 1.13× faster |
| Output reuse: log | 8 × 3, float64 | 502.0 | 445.2 | 1.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,144.0 | 18,701.5 | 1.13× faster |
| bincount | 1,024 elements | 1,275.4 | 1,124.0 | 1.13× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,275.5 | 22,139.0 | 1.14× faster |
| Output reuse: arcsin | 8 × 3, float64 | 525.0 | 459.3 | 1.14× faster |
| arctan2 | 1,024 elements | 16,702.0 | 14,603.3 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.2 | 119.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 235.9 | 206.0 | 1.15× faster |
| logical and | 1,024 elements | 1,592.9 | 1,390.2 | 1.15× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,651.0 | 18,820.5 | 1.15× faster |
| mod | 3 elements | 389.1 | 338.1 | 1.15× faster |
| remainder | 3 elements | 389.0 | 337.6 | 1.15× faster |
| Array method: transpose | 3 elements | 236.6 | 205.2 | 1.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 398.6 | 345.6 | 1.15× faster |
| Arguments: bincount weights | 512 elements | 1,014.3 | 878.0 | 1.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,714.0 | 1,481.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.7 | 151.5 | 1.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,697.0 | 3,166.0 | 1.17× faster |
| maximum | 1,024 elements | 678.4 | 580.7 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,812.5 | 3,255.0 | 1.17× faster |
| log2 | 1,024 elements | 7,441.1 | 6,313.9 | 1.18× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 954.5 | 809.5 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 144.7 | 122.2 | 1.18× faster |
| square | 1,024 elements | 656.9 | 554.7 | 1.18× faster |
| Output reuse: trunc | 8 × 3, float64 | 387.4 | 326.5 | 1.19× faster |
| signbit | 1,024 elements | 539.9 | 454.6 | 1.19× faster |
| fmin | 1,024 elements | 784.0 | 658.8 | 1.19× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,538.7 | 17,202.1 | 1.19× faster |
| fmin.different | 1,024 elements | 730.6 | 611.8 | 1.19× faster |
| divmod | 1,024 elements | 10,225.3 | 8,561.1 | 1.19× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,610.8 | 1,348.5 | 1.19× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,287.5 | 2,752.0 | 1.19× faster |
| less | 1,024 elements | 539.2 | 450.8 | 1.20× faster |
| interp | 1,024 elements | 7,299.4 | 6,090.5 | 1.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,736.5 | 4,783.5 | 1.20× faster |
| minimum | 1,024 elements | 690.2 | 575.5 | 1.20× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,962.0 | 14,091.5 | 1.20× faster |
| operator.divmod | 1,024 elements | 10,126.4 | 8,406.1 | 1.20× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,823.3 | 8,983.7 | 1.20× faster |
| trunc | 3 elements | 377.7 | 313.4 | 1.21× faster |
| exp | 1,024 elements | 6,004.4 | 4,969.7 | 1.21× faster |
| Output reuse: log2 | 8 × 3, float64 | 535.0 | 441.9 | 1.21× faster |
| integer divmod | 1,024 elements, int64 | 10,135.8 | 8,370.3 | 1.21× faster |
| square | 3 elements | 371.1 | 306.4 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.0 | 88.3 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,410.0 | 3,638.0 | 1.21× faster |
| logical xor | 1,024 elements | 1,587.5 | 1,308.5 | 1.21× faster |
| equal | 1,024 elements | 550.1 | 452.7 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,815.5 | 3,139.0 | 1.22× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,408.1 | 1,156.0 | 1.22× faster |
| fmax | 1,024 elements | 784.3 | 643.3 | 1.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,463.5 | 2,840.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,906.5 | 4,837.0 | 1.22× faster |
| Output reuse: exp | 8 × 3, float64 | 500.8 | 408.9 | 1.22× faster |
| greater equal | 1,024 elements | 557.7 | 455.3 | 1.22× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,900.4 | 10,520.6 | 1.23× faster |
| greater | 1,024 elements | 557.6 | 454.6 | 1.23× faster |
| Array method: astype | 1,024 elements | 786.2 | 640.7 | 1.23× faster |
| less equal | 1,024 elements | 551.8 | 448.8 | 1.23× faster |
| not equal | 1,024 elements | 548.7 | 446.1 | 1.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,608.5 | 2,931.5 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,867.5 | 3,127.0 | 1.24× faster |
| floor divide | 3 elements | 392.3 | 315.9 | 1.24× faster |
| Output reuse: square | 8 × 3, float64 | 384.3 | 309.3 | 1.24× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,445.0 | 14,032.0 | 1.24× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 501.2 | 402.2 | 1.25× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 665.3 | 533.5 | 1.25× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,177.5 | 1,746.0 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,104.5 | 2,479.8 | 1.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,577.0 | 2,855.5 | 1.25× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,064.2 | 845.7 | 1.26× faster |
| isnan | 1,024 elements | 577.4 | 458.4 | 1.26× faster |
| bitwise and | 1,024 elements | 682.2 | 541.6 | 1.26× faster |
| Output reuse: log10 | 8 × 3, float64 | 592.9 | 470.2 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,430.5 | 46,045.0 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,531.5 | 9,858.4 | 1.27× faster |
| Output reuse: sign | 512 × 3, float64 | 1,614.9 | 1,270.2 | 1.27× faster |
| take | 1,024 elements | 2,313.3 | 1,809.8 | 1.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,535.0 | 3,532.0 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,167.9 | 50,711.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,811.0 | 2,961.5 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,681.9 | 9,846.7 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,261.5 | 6,404.5 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,416.5 | 6,505.5 | 1.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 349.6 | 269.6 | 1.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,775.0 | 2,905.5 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,226.0 | 940.0 | 1.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,249.4 | 957.6 | 1.30× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,383.5 | 16,384.0 | 1.31× faster |
| random.randint | 1,024 elements | 11,401.0 | 8,704.1 | 1.31× faster |
| integer divide | 1,024 elements, int64 | 2,349.2 | 1,791.1 | 1.31× faster |
| integer true divide | 1,024 elements, int64 | 2,350.6 | 1,791.6 | 1.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,590.0 | 16,447.0 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,329.0 | 1,011.0 | 1.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,899.0 | 2,965.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 206.9 | 157.3 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,627.0 | 9,578.8 | 1.32× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,207.1 | 915.1 | 1.32× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,343.6 | 1,016.1 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,965.0 | 2,996.0 | 1.32× faster |
| Output reuse: expm1 | 8 × 3, float64 | 548.1 | 414.1 | 1.32× faster |
| Output reuse: isfinite | 512 × 3, float64 | 681.2 | 514.5 | 1.32× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,602.6 | 13,279.7 | 1.33× faster |
| Output reuse: divide | 512 × 3, float64 | 1,439.2 | 1,082.1 | 1.33× faster |
| Output reuse: exp | 512 × 3, float64 | 8,656.2 | 6,499.4 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 156.5 | 116.5 | 1.34× faster |
| arccos | 1,024 elements | 6,327.7 | 4,706.6 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 156.3 | 115.8 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,733.5 | 2,766.0 | 1.35× faster |
| Output reuse: power | 8 × 3, float64 | 1,045.2 | 774.1 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,419.5 | 6,191.0 | 1.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,424.1 | 1,781.1 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,480.0 | 6,219.0 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,395.5 | 1,022.5 | 1.36× faster |
| add | 1,024 elements | 776.8 | 567.3 | 1.37× faster |
| squeeze | 1 × 3 | 279.3 | 203.7 | 1.37× faster |
| sqrt | 1,024 elements | 1,177.5 | 856.4 | 1.37× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 505.2 | 367.1 | 1.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,884.0 | 2,816.5 | 1.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,178.8 | 854.3 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,409.5 | 1,020.5 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,871.0 | 1,351.2 | 1.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,998.5 | 2,884.0 | 1.39× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,181.9 | 852.1 | 1.39× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,376.5 | 992.0 | 1.39× faster |
| expm1 | 1,024 elements | 7,500.2 | 5,393.0 | 1.39× faster |
| sign | 1,024 elements | 1,187.9 | 853.7 | 1.39× faster |
| Output reuse: subtract | 512 × 3, float64 | 970.6 | 697.4 | 1.39× faster |
| log10 | 1,024 elements | 9,396.4 | 6,710.8 | 1.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,448.8 | 1,033.3 | 1.40× faster |
| multiply | 1,024 elements | 791.9 | 564.6 | 1.40× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,382.0 | 984.5 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,101.0 | 15,003.0 | 1.41× faster |
| Array method: ravel | 3 elements | 138.0 | 98.1 | 1.41× faster |
| hypot | 1,024 elements | 9,100.6 | 6,451.9 | 1.41× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,382.0 | 979.5 | 1.41× faster |
| random.seed | seed value | 1,374.0 | 973.4 | 1.41× faster |
| Array method: ravel | 1,024 elements | 138.5 | 98.1 | 1.41× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,054.8 | 3,575.4 | 1.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,163.5 | 2,943.0 | 1.41× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,749.0 | 19,550.0 | 1.42× faster |
| operator.floordiv | 1,024 elements | 8,274.9 | 5,829.4 | 1.42× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,460.0 | 1,028.5 | 1.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,868.5 | 6,237.0 | 1.42× faster |
| Array method: prod | 1,024 elements | 1,714.7 | 1,205.1 | 1.42× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,366.5 | 959.5 | 1.42× faster |
| repeat | 1,024 elements | 2,870.7 | 2,013.7 | 1.43× faster |
| atleast 1d | 3 elements | 244.8 | 171.5 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,458.5 | 1,020.5 | 1.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,635.0 | 2,531.0 | 1.44× faster |
| integer multiply | 1,024 elements, int64 | 763.2 | 531.3 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,371.5 | 954.5 | 1.44× faster |
| frombuffer.writable | 1,024 elements | 241.1 | 167.5 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,037.0 | 14,610.5 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 8,377.4 | 5,814.1 | 1.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,782.6 | 3,315.0 | 1.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,201.5 | 19,527.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,622.0 | 3,194.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,083.5 | 2,130.0 | 1.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 849.0 | 586.1 | 1.45× faster |
| nonzero | 1,024 elements | 2,937.5 | 2,024.3 | 1.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,221.5 | 6,351.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,968.0 | 4,792.5 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,068.0 | 14,485.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,422.0 | 977.0 | 1.46× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,115.5 | 766.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,017.0 | 4,816.5 | 1.46× faster |
| float64 | scalar 1,024 | 131.9 | 90.5 | 1.46× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,493.0 | 1,021.0 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,791.0 | 2,591.0 | 1.46× faster |
| atleast 1d | 1,024 elements | 245.1 | 166.7 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,767.5 | 11,381.0 | 1.47× faster |
| float64 | scalar 3 | 132.7 | 90.0 | 1.47× faster |
| fromiter | 1,024 elements | 20,069.6 | 13,590.5 | 1.48× faster |
| Array method: reshape | 3 elements | 206.9 | 140.1 | 1.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,737.5 | 2,529.5 | 1.48× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,987.5 | 14,857.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,771.0 | 3,223.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,764.5 | 3,217.0 | 1.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,073.5 | 14,198.5 | 1.48× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,692.5 | 7,877.9 | 1.48× faster |
| Output reuse: remainder | 8 × 3, float64 | 808.9 | 545.0 | 1.48× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,456.0 | 979.5 | 1.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,456.0 | 14,397.5 | 1.49× faster |
| Arguments: fromiter count | 512 Python integers | 10,352.1 | 6,928.5 | 1.49× faster |
| Arguments: take clip | 8 × 3, float64 | 1,001.6 | 669.1 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,071.0 | 12,047.5 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,473.5 | 982.0 | 1.50× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,637.3 | 9,082.6 | 1.50× faster |
| frombuffer.writable | 3 elements | 250.6 | 166.9 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,241.5 | 14,137.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,165.0 | 773.0 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,296.8 | 2,185.6 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,548.5 | 11,611.5 | 1.51× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.0 | 709.0 | 1.51× faster |
| sqrt out | 512 elements | 800.0 | 528.5 | 1.51× faster |
| frombuffer | 1,024 elements | 249.8 | 164.9 | 1.51× faster |
| Output reuse: sinh | 8 × 3, float64 | 704.3 | 464.5 | 1.52× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,225.0 | 807.5 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,792.5 | 3,159.0 | 1.52× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.0 | 802.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,161.5 | 14,578.5 | 1.52× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 662.2 | 435.5 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,189.0 | 2,097.0 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,367.1 | 3,529.1 | 1.52× faster |
| Output reuse: negative | 512 × 3, float64 | 673.0 | 442.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,781.5 | 3,142.5 | 1.52× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,184.5 | 778.0 | 1.52× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,179.5 | 774.0 | 1.52× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,166.5 | 764.0 | 1.53× faster |
| frombuffer | 3 elements | 250.3 | 163.9 | 1.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,175.0 | 769.0 | 1.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,165.5 | 762.5 | 1.53× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,170.5 | 765.5 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 467.3 | 305.1 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,784.5 | 3,120.0 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,466.0 | 12,037.5 | 1.53× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,150.0 | 749.5 | 1.53× faster |
| interp.periodic | 1,024 elements | 38,804.8 | 25,271.2 | 1.54× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,202.0 | 781.5 | 1.54× faster |
| integer operator.multiply | 1,024 elements, int64 | 802.7 | 521.8 | 1.54× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 838.5 | 544.6 | 1.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,460.5 | 948.0 | 1.54× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,913.1 | 16,816.6 | 1.54× faster |
| negative | 1,024 elements | 532.4 | 345.4 | 1.54× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,597.7 | 2,333.0 | 1.54× faster |
| subtract | 1,024 elements | 784.0 | 506.8 | 1.55× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,014.3 | 16,798.9 | 1.55× faster |
| integer minimum | 1,024 elements, int64 | 790.1 | 509.7 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,944.0 | 2,542.5 | 1.55× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,881.7 | 2,501.3 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,231.5 | 792.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.6 | 299.8 | 1.56× faster |
| Output reuse: logical not | 8 × 3, float64 | 401.7 | 257.9 | 1.56× faster |
| concatenate | 1,024 elements | 1,033.2 | 661.1 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,233.0 | 788.0 | 1.56× faster |
| concatenate | 3 elements | 577.1 | 368.6 | 1.57× faster |
| flip | 1,024 elements | 407.2 | 259.9 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,412.5 | 899.0 | 1.57× faster |
| bitwise xor | 1,024 elements | 679.0 | 431.8 | 1.57× faster |
| flip | 3 elements | 409.2 | 260.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,272.0 | 808.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,166.5 | 740.5 | 1.58× faster |
| integer maximum | 1,024 elements, int64 | 805.2 | 510.6 | 1.58× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,000.6 | 634.1 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,784.5 | 11,877.0 | 1.58× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,377.5 | 16,622.5 | 1.59× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,276.5 | 804.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,099.0 | 2,578.0 | 1.59× faster |
| bitwise or | 1,024 elements | 687.3 | 432.2 | 1.59× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,763.8 | 16,826.7 | 1.59× faster |
| Arguments: fromiter count | 8 Python integers | 683.8 | 428.9 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,535.0 | 962.5 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 784.5 | 491.7 | 1.60× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,250.0 | 17,065.0 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,595.0 | 998.0 | 1.60× faster |
| iterable | 3 elements | 135.2 | 84.3 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,273.5 | 793.5 | 1.60× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,239.0 | 771.5 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,831.5 | 11,725.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,596.0 | 12,188.0 | 1.61× faster |
| Output reuse: multiply | 512 × 3, float64 | 963.1 | 599.0 | 1.61× faster |
| flatnonzero | 1,024 elements | 3,396.4 | 2,111.4 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,608.5 | 2,864.0 | 1.61× faster |
| zeros | 3 elements | 169.0 | 105.0 | 1.61× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,213.5 | 753.5 | 1.61× faster |
| integer negative | 1,024 elements, int64 | 521.8 | 323.5 | 1.61× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,366.0 | 844.5 | 1.62× faster |
| iterable | 1,024 elements | 135.0 | 83.4 | 1.62× faster |
| Output reuse: add | 512 × 3, float64 | 975.3 | 601.6 | 1.62× faster |
| nvarray | 3 elements | 169.2 | 104.2 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,559.5 | 958.5 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,068.0 | 2,496.5 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,705.0 | 12,085.0 | 1.63× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,744.5 | 2,296.0 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 390.2 | 239.2 | 1.63× faster |
| integer add | 1,024 elements, int64 | 674.0 | 412.5 | 1.63× faster |
| empty | 3 elements | 167.0 | 102.2 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 670.9 | 409.3 | 1.64× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,041.1 | 635.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,720.0 | 2,872.0 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,236.5 | 752.0 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,235.0 | 751.0 | 1.64× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,115.1 | 1,285.4 | 1.65× faster |
| Output reuse: invert | 512 × 3, int64 | 725.5 | 440.6 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,811.0 | 4,742.0 | 1.65× faster |
| where(condition): 1d | 8 elements | 373.0 | 226.1 | 1.65× faster |
| copysign | 3 elements | 395.4 | 238.7 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,253.5 | 755.0 | 1.66× faster |
| Arguments: take clip | 512 × 3, float64 | 2,452.1 | 1,475.0 | 1.66× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,153.5 | 693.7 | 1.66× faster |
| diagonal | 1 × 3 | 598.8 | 360.1 | 1.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,255.0 | 754.5 | 1.66× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,367.0 | 821.0 | 1.67× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,658.0 | 994.5 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,395.5 | 5,035.5 | 1.67× faster |
| logical or | 1,024 elements | 1,589.7 | 952.1 | 1.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,105.5 | 15,626.5 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,429.3 | 1,450.0 | 1.68× faster |
| Array method: max | 1,024 elements | 682.2 | 407.1 | 1.68× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,127.8 | 672.2 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,085.5 | 4,815.5 | 1.68× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,798.0 | 2,260.0 | 1.68× faster |
| nvarray | 1,024 elements | 293.7 | 174.2 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,250.5 | 2,519.0 | 1.69× faster |
| diagonal | 32 × 32 | 602.1 | 356.8 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,528.0 | 5,049.5 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,022.5 | 605.0 | 1.69× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,265.5 | 748.0 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,248.5 | 737.5 | 1.69× faster |
| Array method: min | 1,024 elements | 681.8 | 402.7 | 1.69× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 782.5 | 461.8 | 1.69× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,049.0 | 617.0 | 1.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,405.5 | 16,104.5 | 1.70× faster |
| ndim | 3 elements | 182.1 | 106.9 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,177.0 | 3,623.0 | 1.70× faster |
| ndim | 1,024 elements | 181.0 | 106.1 | 1.71× faster |
| indices | 32 × 32 | 3,243.9 | 1,900.7 | 1.71× faster |
| fromiter | 3 elements | 536.3 | 313.8 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,162.5 | 680.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.5 | 768.5 | 1.71× faster |
| integer operator.negative | 1,024 elements, int64 | 542.6 | 316.9 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,776.5 | 2,788.5 | 1.71× faster |
| Array protocol: unpickle | 3 int64 elements | 2,845.5 | 1,657.4 | 1.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,053.5 | 613.0 | 1.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,281.0 | 744.5 | 1.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,162.5 | 14,041.5 | 1.72× faster |
| copysign | 1,024 elements | 1,285.1 | 746.7 | 1.72× faster |
| arange | 1,024 elements | 683.0 | 396.6 | 1.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,269.5 | 737.0 | 1.72× faster |
| array | 3 elements | 318.7 | 184.9 | 1.72× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,026.5 | 2,333.5 | 1.73× faster |
| fabs | 3 elements | 360.1 | 208.0 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,848.5 | 2,222.5 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,928.0 | 2,839.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,552.0 | 3,761.0 | 1.74× faster |
| fmax | 3 elements | 429.6 | 246.5 | 1.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,289.0 | 738.5 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,257.5 | 1,866.0 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,104.7 | 632.8 | 1.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,270.5 | 12,755.5 | 1.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,879.0 | 2,221.5 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,629.5 | 933.0 | 1.75× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 440.1 | 251.8 | 1.75× faster |
| fmin | 3 elements | 437.8 | 250.4 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,290.5 | 738.0 | 1.75× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 439.1 | 251.0 | 1.75× faster |
| var | 1,024 elements | 11,220.8 | 6,385.6 | 1.76× faster |
| in-place power | 1,024 elements | 838.5 | 477.0 | 1.76× faster |
| integer operator.add | 1,024 elements, int64 | 700.0 | 398.1 | 1.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,698.0 | 14,611.5 | 1.76× faster |
| empty like | 3 elements | 279.1 | 158.6 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 412.0 | 234.0 | 1.76× faster |
| zeros | 1,024 elements | 321.0 | 182.3 | 1.76× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,013.0 | 2,278.0 | 1.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,260.5 | 715.0 | 1.76× faster |
| Output reuse: stack | 512 × 3, float64 | 7,107.5 | 4,016.6 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,630.5 | 921.0 | 1.77× faster |
| Output reuse: take | 8 × 3, float64 | 1,511.1 | 853.4 | 1.77× faster |
| add | 3 elements | 369.4 | 208.5 | 1.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,293.5 | 14,272.5 | 1.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,554.5 | 12,717.0 | 1.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,699.0 | 14,488.0 | 1.77× faster |
| multiply | 3 elements | 368.8 | 207.3 | 1.78× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,151.8 | 647.4 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,014.5 | 2,815.5 | 1.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 948.1 | 532.3 | 1.78× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 435.5 | 244.5 | 1.78× faster |
| size | 3 elements | 215.8 | 121.1 | 1.78× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,093.5 | 2,295.0 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,218.0 | 2,362.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,081.0 | 2,843.0 | 1.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,057.0 | 590.5 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,855.0 | 2,153.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,878.5 | 1,607.0 | 1.79× faster |
| in-place floor divide | 1,024 elements | 2,083.5 | 1,163.0 | 1.79× faster |
| subtract | 3 elements | 367.8 | 205.2 | 1.79× faster |
| atleast 2d | 3 elements | 465.0 | 259.3 | 1.79× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 430.5 | 240.0 | 1.79× faster |
| atleast 2d | 1,024 elements | 467.6 | 260.5 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 425.5 | 237.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,636.5 | 911.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,245.5 | 1,806.5 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,022.5 | 2,234.0 | 1.80× faster |
| size | 1,024 elements | 219.2 | 121.7 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,345.5 | 4,633.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,175.5 | 2,317.0 | 1.80× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 426.5 | 236.5 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,113.0 | 2,275.0 | 1.81× faster |
| column stack | 1,024 elements | 2,585.0 | 1,429.3 | 1.81× faster |
| integer operator.subtract | 1,024 elements, int64 | 726.9 | 401.9 | 1.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,128.0 | 2,278.5 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,015.0 | 2,768.0 | 1.81× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.0 | 723.5 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,897.5 | 2,146.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,350.5 | 3,495.0 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 502.6 | 276.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,065.5 | 585.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,186.0 | 1,747.5 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,134.5 | 10,494.5 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,080.5 | 592.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,569.0 | 4,698.5 | 1.82× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,393.9 | 764.1 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,093.5 | 13,181.0 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 529.2 | 289.2 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,296.5 | 13,257.0 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 437.6 | 238.7 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,999.0 | 10,359.0 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,674.5 | 2,544.5 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,331.5 | 3,444.5 | 1.84× faster |
| Output reuse: radians | 8 × 3, float64 | 403.5 | 219.2 | 1.84× faster |
| expm1 | 3 elements | 378.5 | 205.5 | 1.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,956.2 | 1,061.6 | 1.84× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,224.5 | 1,207.0 | 1.84× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,107.0 | 600.5 | 1.84× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,062.0 | 576.0 | 1.84× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,404.4 | 761.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,729.0 | 2,564.0 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 376.6 | 203.7 | 1.85× faster |
| invert | 1,024 elements | 551.7 | 298.2 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,013.0 | 547.5 | 1.85× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,060.5 | 573.0 | 1.85× faster |
| Array method: all | 1,024 elements | 1,264.3 | 683.1 | 1.85× faster |
| bitwise not | 1,024 elements | 552.3 | 298.3 | 1.85× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 427.0 | 230.5 | 1.85× faster |
| bitwise invert | 1,024 elements | 553.2 | 298.1 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 2,585.5 | 1.86× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,835.0 | 988.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,065.5 | 573.5 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,446.5 | 9,926.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,224.5 | 2,272.5 | 1.86× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,624.0 | 11,620.0 | 1.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,127.5 | 605.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,436.5 | 2,380.0 | 1.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.8 | 203.7 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,968.5 | 4,807.5 | 1.87× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,184.6 | 1,705.8 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,841.5 | 2,056.5 | 1.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,153.0 | 2,758.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,861.0 | 2,601.5 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.0 | 2,037.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,906.0 | 1,552.0 | 1.87× faster |
| squeeze | 1 × 16 × 64 | 282.8 | 150.6 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,511.5 | 2,402.5 | 1.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,264.0 | 2,269.0 | 1.88× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,035.0 | 550.5 | 1.88× faster |
| arcsin | 3 elements | 375.0 | 199.4 | 1.88× faster |
| operator.xor | 1,024 elements | 665.8 | 354.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,575.5 | 9,871.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 568.5 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,105.0 | 587.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,766.5 | 2,531.5 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,047.5 | 4,801.0 | 1.88× faster |
| Array method: copy | 3 elements | 240.9 | 127.8 | 1.88× faster |
| sinh | 1,024 elements | 13,965.3 | 7,399.3 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,749.0 | 2,515.5 | 1.89× faster |
| log1p | 3 elements | 380.6 | 201.6 | 1.89× faster |
| arctan | 3 elements | 374.5 | 198.3 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,312.5 | 2,281.5 | 1.89× faster |
| empty | 1,024 elements | 218.2 | 115.4 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,284.0 | 1,736.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,699.0 | 2,482.5 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,457.5 | 2,867.0 | 1.90× faster |
| operator.left shift | 1,024 elements | 1,718.1 | 902.2 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,628.5 | 11,353.5 | 1.91× faster |
| Array method: flatten | 3 elements | 247.5 | 129.9 | 1.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 581.5 | 1.91× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,433.5 | 11,771.5 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,431.5 | 2,324.5 | 1.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,233.5 | 1,695.5 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,208.0 | 2,729.5 | 1.91× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,202.5 | 21,552.0 | 1.91× faster |
| integer operator.invert | 1,024 elements, int64 | 561.5 | 293.6 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,821.5 | 2,518.5 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,961.5 | 2,591.0 | 1.91× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,186.5 | 619.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,702.5 | 11,319.5 | 1.92× faster |
| var | 3 elements | 9,625.8 | 5,020.2 | 1.92× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,620.4 | 2,409.6 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,573.5 | 820.5 | 1.92× faster |
| bincount | 3 elements | 367.4 | 191.5 | 1.92× faster |
| array split | 1,024 elements | 5,723.6 | 2,983.2 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,276.5 | 1,706.5 | 1.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,121.0 | 2,146.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,968.5 | 2,587.0 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,662.0 | 2,945.0 | 1.92× faster |
| log | 3 elements | 373.0 | 194.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.5 | 2,858.5 | 1.92× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,089.0 | 565.5 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,949.0 | 2,569.5 | 1.93× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,159.5 | 601.5 | 1.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 713.9 | 370.3 | 1.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 714.8 | 370.7 | 1.93× faster |
| exp | 3 elements | 376.7 | 195.3 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,910.5 | 10,836.0 | 1.93× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,772.0 | 21,092.0 | 1.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,694.0 | 2,945.0 | 1.93× faster |
| logical xor | 3 elements | 369.7 | 191.2 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,903.5 | 2,535.5 | 1.93× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,090.5 | 563.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,070.5 | 2,615.5 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,542.5 | 2,343.0 | 1.94× faster |
| rint | 3 elements | 358.2 | 184.7 | 1.94× faster |
| log2 | 3 elements | 377.3 | 194.4 | 1.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,322.5 | 680.5 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,320.5 | 1,707.0 | 1.95× faster |
| Output reuse: divide | 8 × 3, float64 | 634.5 | 325.9 | 1.95× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.0 | 2,140.0 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,589.0 | 815.0 | 1.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,324.5 | 1,701.0 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,284.5 | 2,190.5 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,482.0 | 2,802.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,326.0 | 3,740.0 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,579.5 | 2,333.0 | 1.96× faster |
| operator.right shift | 3 elements | 403.5 | 205.5 | 1.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,318.0 | 2,707.5 | 1.96× faster |
| fmin.different | 3 elements | 401.7 | 204.4 | 1.97× faster |
| radians | 3 elements | 328.9 | 167.2 | 1.97× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,236.5 | 1,135.5 | 1.97× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,335.0 | 2,708.5 | 1.97× faster |
| Output reuse: floor | 8 × 3, float64 | 384.4 | 195.1 | 1.97× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,139.0 | 3,620.5 | 1.97× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,389.5 | 2,730.2 | 1.97× faster |
| 3D vector addition | pre-existing rows | 399.6 | 202.4 | 1.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,108.5 | 2,586.0 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,329.5 | 673.0 | 1.98× faster |
| true divide | 3 elements | 356.4 | 180.3 | 1.98× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.5 | 541.5 | 1.98× faster |
| divide | 3 elements | 356.9 | 180.5 | 1.98× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,974.6 | 14,139.9 | 1.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,087.5 | 3,075.0 | 1.98× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,166.0 | 588.5 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.7 | 201.7 | 1.98× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,192.5 | 601.5 | 1.98× faster |
| Output reuse: concatenate | 8 × 3, float64 | 799.2 | 402.9 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,419.5 | 715.0 | 1.99× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,005.5 | 1,010.0 | 1.99× faster |
| 2D vector addition | pre-existing rows | 399.0 | 200.9 | 1.99× faster |
| log10 | 3 elements | 385.3 | 193.9 | 1.99× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.0 | 555.0 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 397.4 | 199.8 | 1.99× faster |
| sinh | 3 elements | 402.3 | 202.2 | 1.99× faster |
| Output reuse: ceil | 8 × 3, float64 | 387.0 | 194.5 | 1.99× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.4 | 200.2 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,137.5 | 3,075.5 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 396.7 | 198.7 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,087.5 | 544.5 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.5 | 544.5 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 658.4 | 329.3 | 2.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 739.1 | 369.3 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,915.0 | 10,937.5 | 2.00× faster |
| Output reuse: add | 8 × 3, float64 | 640.0 | 319.4 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.5 | 549.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.5 | 594.0 | 2.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,740.5 | 2,362.0 | 2.01× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,055.9 | 526.1 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,517.5 | 2,250.0 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,707.0 | 849.0 | 2.01× faster |
| degrees | 3 elements | 329.2 | 163.5 | 2.01× faster |
| rad2deg | 3 elements | 329.2 | 163.5 | 2.01× faster |
| cumprod | 1,024 elements | 5,101.7 | 2,532.9 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,734.0 | 2,349.5 | 2.01× faster |
| arcsinh | 3 elements | 403.6 | 200.3 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,645.5 | 2,302.5 | 2.02× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 643.5 | 2.02× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,229.5 | 607.5 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,981.7 | 1,967.3 | 2.02× faster |
| where(condition): 1d | 512 elements | 1,476.2 | 728.4 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,252.5 | 2,589.0 | 2.03× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,214.5 | 598.5 | 2.03× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,208.5 | 595.0 | 2.03× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,193.5 | 587.5 | 2.03× faster |
| abs | 1,024 elements | 597.9 | 294.2 | 2.03× faster |
| absolute | 1,024 elements | 598.6 | 294.3 | 2.03× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,089.5 | 535.5 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,561.0 | 2,241.5 | 2.03× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.5 | 545.0 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,896.0 | 930.0 | 2.04× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,023.5 | 502.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,321.0 | 10,946.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,225.5 | 1,580.5 | 2.04× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,287.0 | 1,610.0 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,582.5 | 2,733.5 | 2.04× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,038.5 | 508.5 | 2.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.0 | 627.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,594.0 | 11,050.0 | 2.04× faster |
| deg2rad | 3 elements | 328.7 | 160.6 | 2.05× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 599.0 | 2.05× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 585.5 | 2.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,120.0 | 2,009.5 | 2.05× faster |
| logical or | 3 elements | 387.5 | 188.7 | 2.05× faster |
| operator.divmod | 3 elements | 975.9 | 475.1 | 2.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,797.0 | 5,742.8 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,672.0 | 1,786.5 | 2.06× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,120.1 | 10,263.9 | 2.06× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,011.6 | 1,947.3 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,908.5 | 1,411.0 | 2.06× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,395.8 | 676.9 | 2.06× faster |
| Output reuse: multiply | 8 × 3, float64 | 643.9 | 312.2 | 2.06× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,291.5 | 626.0 | 2.06× faster |
| split | 1,024 elements | 6,297.2 | 3,046.7 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,699.5 | 10,495.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,426.0 | 5,998.5 | 2.07× faster |
| Arguments: interp period | 512 elements | 16,440.3 | 7,936.0 | 2.07× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,261.0 | 608.5 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,985.5 | 2,405.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,992.0 | 10,601.5 | 2.07× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 531.5 | 2.08× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,625.6 | 2,704.7 | 2.08× faster |
| arctan2 | 3 elements | 400.2 | 192.2 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,917.0 | 919.5 | 2.08× faster |
| Array method: copy | 1,024 elements | 403.0 | 193.3 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,216.5 | 583.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,825.0 | 2,309.0 | 2.09× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,363.5 | 1,609.5 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,957.0 | 1,414.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,014.0 | 1,441.5 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,474.5 | 1,661.5 | 2.09× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.5 | 535.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,791.5 | 856.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,513.5 | 1,677.0 | 2.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,086.5 | 518.5 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,192.5 | 1,523.5 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.0 | 585.5 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,230.0 | 586.5 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,327.5 | 632.5 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,225.0 | 583.5 | 2.10× faster |
| prod | 1,024 elements | 2,408.4 | 1,145.5 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,460.0 | 2,595.5 | 2.10× faster |
| integer divmod | 3 elements, int64 | 937.2 | 444.7 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,233.5 | 584.5 | 2.11× faster |
| signbit | 3 elements | 366.0 | 173.4 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,253.0 | 593.0 | 2.11× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,413.5 | 668.5 | 2.11× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,065.0 | 1,446.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,175.5 | 1,496.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,559.0 | 2,147.0 | 2.12× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,289.5 | 606.5 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,266.5 | 1,533.5 | 2.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,058.5 | 1,435.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,977.0 | 2,803.0 | 2.13× faster |
| Output reuse: subtract | 8 × 3, float64 | 672.3 | 315.0 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,820.0 | 2,256.5 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,846.5 | 2,268.5 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,304.5 | 1,546.5 | 2.14× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,298.5 | 607.5 | 2.14× faster |
| Output reuse: isfinite | 8 × 3, float64 | 393.7 | 183.9 | 2.14× faster |
| Array method: astype | 3 elements | 308.9 | 144.2 | 2.14× faster |
| integer floor divide | 3 elements, int64 | 385.5 | 179.9 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,843.0 | 2,259.0 | 2.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,297.5 | 604.5 | 2.15× faster |
| operator.left shift | 3 elements | 406.8 | 189.4 | 2.15× faster |
| argmax | 1,024 elements | 1,126.9 | 524.3 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,779.5 | 3,153.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,541.5 | 2,112.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,672.0 | 1,707.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,830.5 | 2,244.5 | 2.15× faster |
| copy | 3 elements | 423.7 | 196.7 | 2.15× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,183.5 | 1,475.5 | 2.16× faster |
| Array method: flatten | 1,024 elements | 414.3 | 192.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,541.5 | 2,104.5 | 2.16× faster |
| Output reuse: sign | 8 × 3, float64 | 406.9 | 188.5 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,136.0 | 2,841.5 | 2.16× faster |
| integer remainder | 3 elements, int64 | 384.7 | 178.0 | 2.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.5 | 578.5 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,799.0 | 3,145.0 | 2.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,012.5 | 1,388.0 | 2.17× faster |
| integer mod | 3 elements, int64 | 384.6 | 177.2 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,056.5 | 1,407.5 | 2.17× faster |
| isinf | 3 elements | 380.1 | 174.8 | 2.17× faster |
| right shift | 3 elements | 362.6 | 166.4 | 2.18× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,167.7 | 1,451.8 | 2.18× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,287.0 | 589.5 | 2.18× faster |
| isnan | 3 elements | 377.6 | 172.8 | 2.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,688.5 | 5,801.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,870.5 | 1,769.0 | 2.19× faster |
| arcsinh | 1,024 elements | 17,051.6 | 7,791.3 | 2.19× faster |
| tan | 3 elements | 343.4 | 156.8 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,013.0 | 1,375.0 | 2.19× faster |
| integer pow | 3 elements, int64 | 365.5 | 166.7 | 2.19× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,065.5 | 942.0 | 2.19× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,756.5 | 1,711.5 | 2.19× faster |
| integer power | 3 elements, int64 | 365.3 | 166.4 | 2.20× faster |
| empty like | 1,024 elements | 342.8 | 156.1 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,233.0 | 561.0 | 2.20× faster |
| bitwise xor | 3 elements | 363.1 | 165.1 | 2.20× faster |
| isfinite | 3 elements | 384.5 | 174.8 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,070.5 | 2,304.0 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 728.5 | 330.0 | 2.21× faster |
| Output reuse: right shift | 8 × 3, int64 | 717.5 | 324.9 | 2.21× faster |
| isneginf | 1,024 elements | 1,688.8 | 764.2 | 2.21× faster |
| unique: return counts | 512 elements | 12,134.2 | 5,488.0 | 2.21× faster |
| Output reuse: signbit | 8 × 3, float64 | 381.0 | 171.9 | 2.22× faster |
| array split | 3 elements | 5,076.2 | 2,290.2 | 2.22× faster |
| cos | 3 elements | 342.6 | 154.5 | 2.22× faster |
| searchsorted | 1,024 elements | 13,620.7 | 6,139.6 | 2.22× faster |
| arange | 3 elements | 375.6 | 169.3 | 2.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,190.0 | 986.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,250.0 | 8,210.0 | 2.22× faster |
| integer less equal | 3 elements, int64 | 365.7 | 164.5 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,813.0 | 815.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 889.0 | 399.0 | 2.23× faster |
| integer not equal | 3 elements, int64 | 365.9 | 164.2 | 2.23× faster |
| Output reuse: isnan | 8 × 3, float64 | 394.3 | 176.9 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,412.5 | 8,257.5 | 2.23× faster |
| squared distance | 1,024 elements | 1,562.6 | 700.2 | 2.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,151.7 | 1,412.1 | 2.23× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 937.5 | 420.0 | 2.23× faster |
| left shift | 3 elements | 368.3 | 164.9 | 2.23× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,897.5 | 3,087.0 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 713.0 | 319.0 | 2.24× faster |
| Output reuse: isinf | 8 × 3, float64 | 395.0 | 176.7 | 2.24× faster |
| bitwise or | 3 elements | 367.1 | 164.2 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,232.0 | 551.0 | 2.24× faster |
| integer less | 3 elements, int64 | 366.9 | 164.0 | 2.24× faster |
| sin | 3 elements | 342.3 | 153.0 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 707.5 | 316.0 | 2.24× faster |
| bitwise and | 3 elements | 366.7 | 163.7 | 2.24× faster |
| Output reuse: tan | 8 × 3, float64 | 549.8 | 245.4 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,874.5 | 2,175.0 | 2.24× faster |
| Output reuse: abs | 8 × 3, float64 | 389.1 | 173.3 | 2.25× faster |
| sin out | 8 elements | 427.9 | 190.4 | 2.25× faster |
| Output reuse: sqrt | 8 × 3, float64 | 383.6 | 170.6 | 2.25× faster |
| integer equal | 3 elements, int64 | 366.0 | 162.7 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,792.0 | 2,130.0 | 2.25× faster |
| hypot | 3 elements | 376.0 | 167.1 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,881.0 | 1,723.0 | 2.25× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,944.0 | 2,194.7 | 2.25× faster |
| integer greater equal | 3 elements, int64 | 368.0 | 163.2 | 2.25× faster |
| integer greater | 3 elements, int64 | 367.4 | 162.8 | 2.26× faster |
| Output reuse: left shift | 8 × 3, int64 | 721.7 | 319.6 | 2.26× faster |
| sqrt out | 8 elements | 371.0 | 164.2 | 2.26× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,827.5 | 2,135.0 | 2.26× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 831.1 | 367.5 | 2.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,459.0 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 376.2 | 166.2 | 2.26× faster |
| Output reuse: negative | 8 × 3, float64 | 390.8 | 172.4 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,409.0 | 621.5 | 2.27× faster |
| not equal | 3 elements | 377.1 | 166.1 | 2.27× faster |
| less equal | 3 elements | 376.5 | 165.8 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 4,106.6 | 1,808.4 | 2.27× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,286.1 | 565.9 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,040.5 | 2,214.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,971.5 | 1,744.0 | 2.28× faster |
| less | 3 elements | 377.6 | 165.7 | 2.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,810.0 | 1,231.5 | 2.28× faster |
| floor | 3 elements | 338.8 | 148.0 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 387.0 | 168.8 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,246.0 | 7,957.5 | 2.29× faster |
| transpose | 16 × 64 | 361.5 | 157.5 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 904.5 | 394.0 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,044.5 | 2,195.5 | 2.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,973.5 | 2,162.0 | 2.30× faster |
| ceil | 3 elements | 339.1 | 147.4 | 2.30× faster |
| greater equal | 3 elements | 378.7 | 164.6 | 2.30× faster |
| arccos | 3 elements | 336.9 | 146.4 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,034.0 | 2,187.5 | 2.30× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 975.5 | 423.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,048.0 | 2,190.5 | 2.30× faster |
| equal | 3 elements | 381.1 | 165.3 | 2.31× faster |
| array equal | 1,024 elements | 1,668.0 | 723.4 | 2.31× faster |
| greater | 3 elements | 378.5 | 163.9 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,751.5 | 2,055.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,970.5 | 2,149.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,419.5 | 2,332.5 | 2.32× faster |
| Output reuse: cos | 8 × 3, float64 | 524.0 | 225.3 | 2.33× faster |
| split | 3 elements | 5,594.8 | 2,400.7 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,023.0 | 1,726.0 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 386.1 | 165.5 | 2.33× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,483.5 | 1,064.2 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,768.5 | 1,186.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,457.0 | 1,478.0 | 2.34× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.5 | 604.0 | 2.34× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,854.0 | 1,218.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,702.0 | 10,541.5 | 2.34× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,152.0 | 918.3 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 362.5 | 2.34× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 635.5 | 271.0 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,386.0 | 2,295.0 | 2.35× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,220.5 | 520.0 | 2.35× faster |
| logical and | 3 elements | 373.0 | 158.8 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 644.0 | 274.0 | 2.35× faster |
| integer pow | 1,024 elements, int64 | 2,349.9 | 999.5 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 867.0 | 368.5 | 2.35× faster |
| integer power | 1,024 elements, int64 | 2,350.2 | 998.7 | 2.35× faster |
| Output reuse: fabs | 8 × 3, float64 | 398.8 | 169.2 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,402.0 | 2,290.0 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 386.1 | 163.4 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,827.5 | 1,195.5 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,363.5 | 576.5 | 2.37× faster |
| Output reuse: round | 8 × 3, float64 | 940.8 | 397.6 | 2.37× faster |
| maximum | 3 elements | 380.5 | 160.8 | 2.37× faster |
| operator.floordiv | 3 elements | 412.4 | 174.2 | 2.37× faster |
| Output reuse: vecdot | 8 × 3, float64 | 892.9 | 377.1 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,384.0 | 2,271.0 | 2.37× faster |
| minimum | 3 elements | 381.4 | 160.5 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,512.0 | 2,319.5 | 2.38× faster |
| integer add | 3 elements, int64 | 364.0 | 153.0 | 2.38× faster |
| nonzero | 3 elements | 504.0 | 211.8 | 2.38× faster |
| diff | 1,024 elements | 2,422.7 | 1,017.6 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 378.0 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 830.0 | 348.5 | 2.38× faster |
| where | 1,024 elements | 1,719.2 | 721.1 | 2.38× faster |
| transpose | 1 × 3 | 360.8 | 151.3 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,332.5 | 11,038.5 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,590.0 | 7,789.5 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,311.0 | 549.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 873.0 | 365.5 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,325.5 | 11,020.5 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,889.0 | 3,297.5 | 2.39× faster |
| result type | 3 elements | 183.6 | 76.6 | 2.40× faster |
| integer subtract | 3 elements, int64 | 362.4 | 151.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,346.5 | 561.0 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,428.5 | 595.0 | 2.40× faster |
| integer operator.power | 1,024 elements, int64 | 2,378.5 | 990.1 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 754.5 | 314.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,699.5 | 10,687.5 | 2.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,894.0 | 1,203.0 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,353.5 | 562.5 | 2.41× faster |
| shape | 1,024 elements | 203.4 | 84.5 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 406.6 | 168.8 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,356.5 | 562.5 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,391.5 | 577.0 | 2.41× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,509.0 | 10,989.2 | 2.41× faster |
| shape | 3 elements | 202.8 | 84.0 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 891.0 | 368.5 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,465.5 | 606.0 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,225.5 | 506.5 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,835.0 | 758.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 936.0 | 386.5 | 2.42× faster |
| Output reuse: sin | 8 × 3, float64 | 549.0 | 226.6 | 2.42× faster |
| result type | 1,024 elements | 183.5 | 75.7 | 2.42× faster |
| integer multiply | 3 elements, int64 | 367.8 | 151.6 | 2.43× faster |
| random.rand | 3 elements | 520.5 | 214.5 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,974.5 | 1,225.5 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 815.5 | 335.8 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,407.5 | 579.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,297.5 | 533.0 | 2.43× faster |
| array equiv | 1,024 elements | 2,058.1 | 844.7 | 2.44× faster |
| divmod | 3 elements | 930.1 | 381.6 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 732.0 | 300.0 | 2.44× faster |
| Output reuse: tan | 512 × 3, float64 | 11,084.9 | 4,533.1 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 735.0 | 300.0 | 2.45× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,331.0 | 542.5 | 2.45× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,335.0 | 544.0 | 2.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,083.2 | 848.6 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,650.5 | 9,617.0 | 2.46× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,303.5 | 530.0 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 387.0 | 156.9 | 2.47× faster |
| linspace: dtype=int64 | 512 samples | 7,028.7 | 2,845.3 | 2.47× faster |
| isscalar | 3 elements | 676.3 | 273.4 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,942.0 | 1,591.0 | 2.48× faster |
| vstack | 1,024 elements | 2,338.0 | 943.0 | 2.48× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,407.5 | 567.5 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,293.0 | 521.0 | 2.48× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,459.2 | 990.5 | 2.48× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,786.0 | 1,524.5 | 2.48× faster |
| integer operator.not equal | 3 elements, int64 | 394.6 | 158.8 | 2.48× faster |
| integer operator.less | 3 elements, int64 | 393.9 | 158.5 | 2.49× faster |
| integer positive | 3 elements, int64 | 329.0 | 132.3 | 2.49× faster |
| integer operator.less equal | 3 elements, int64 | 395.2 | 158.8 | 2.49× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,593.5 | 1,845.0 | 2.49× faster |
| Arguments: tobytes order | 8 × 3, float64 | 372.5 | 149.5 | 2.49× faster |
| integer operator.equal | 3 elements, int64 | 394.7 | 158.3 | 2.49× faster |
| integer operator.greater | 3 elements, int64 | 395.0 | 158.4 | 2.49× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,592.0 | 1,840.5 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,304.0 | 3,320.0 | 2.50× faster |
| isscalar | 1,024 elements | 679.6 | 271.7 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,269.0 | 507.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,890.5 | 1,153.5 | 2.51× faster |
| Output reuse: take | 512 × 3, float64 | 3,538.4 | 1,411.7 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,288.0 | 1,709.0 | 2.51× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,371.5 | 546.5 | 2.51× faster |
| integer operator.greater equal | 3 elements, int64 | 395.8 | 157.7 | 2.51× faster |
| reshape | 1,024 elements | 625.8 | 249.3 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 917.5 | 365.5 | 2.51× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,362.0 | 542.5 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,234.0 | 1,686.0 | 2.51× faster |
| invert | 3 elements | 330.2 | 131.4 | 2.51× faster |
| bitwise not | 3 elements | 330.4 | 131.4 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 647.5 | 257.5 | 2.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,909.5 | 1,554.5 | 2.51× faster |
| bitwise invert | 3 elements | 330.4 | 131.3 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,090.5 | 9,167.5 | 2.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,402.0 | 555.5 | 2.52× faster |
| integer operator.bitwise or | 3 elements, int64 | 397.8 | 157.2 | 2.53× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,450.0 | 573.0 | 2.53× faster |
| interp.unordered | 3 elements | 801.1 | 316.4 | 2.53× faster |
| integer negative | 3 elements, int64 | 334.9 | 132.2 | 2.53× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,943.5 | 1,554.0 | 2.54× faster |
| integer operator.bitwise and | 3 elements, int64 | 398.2 | 156.9 | 2.54× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,317.0 | 1,700.5 | 2.54× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,656.5 | 1,440.0 | 2.54× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,116.5 | 19,707.5 | 2.54× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,200.0 | 11,479.5 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,306.0 | 1,692.0 | 2.54× faster |
| operator.xor | 3 elements | 401.4 | 157.7 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,589.5 | 1,803.0 | 2.55× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,882.9 | 739.6 | 2.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,457.5 | 572.0 | 2.55× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 929.8 | 364.8 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 880.5 | 345.0 | 2.55× faster |
| sign | 3 elements | 342.1 | 134.0 | 2.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,340.5 | 525.0 | 2.55× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,420.0 | 555.5 | 2.56× faster |
| matmul | 1,024 elements | 877.3 | 342.8 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,280.0 | 500.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,363.5 | 1,704.0 | 2.56× faster |
| sin out | 512 elements | 4,019.7 | 1,568.3 | 2.56× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,439.0 | 19,646.0 | 2.57× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 794.0 | 309.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,340.5 | 521.5 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 701.0 | 272.5 | 2.57× faster |
| logical not | 3 elements | 341.8 | 132.8 | 2.57× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,184.5 | 1,625.0 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,345.5 | 1,687.5 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,863.0 | 1,500.0 | 2.58× faster |
| positive | 3 elements | 340.6 | 132.2 | 2.58× faster |
| integer maximum | 3 elements, int64 | 372.0 | 144.0 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,769.0 | 9,189.0 | 2.59× faster |
| integer absolute | 3 elements, int64 | 332.3 | 128.3 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,988.5 | 9,642.5 | 2.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,909.5 | 7,680.0 | 2.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,422.0 | 548.5 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,420.5 | 1,705.0 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,661.5 | 1,411.5 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,383.5 | 2,072.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,141.5 | 1,208.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,522.0 | 2,122.5 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 940.5 | 361.5 | 2.60× faster |
| interp | 3 elements | 799.4 | 307.2 | 2.60× faster |
| integer minimum | 3 elements, int64 | 372.5 | 143.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,354.5 | 2,054.0 | 2.61× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 702.5 | 269.0 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,326.5 | 507.5 | 2.61× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,589.0 | 7,493.5 | 2.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,435.5 | 548.5 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.6 | 229.4 | 2.62× faster |
| integer abs | 3 elements, int64 | 335.5 | 128.1 | 2.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,334.5 | 509.5 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,668.0 | 1,400.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,469.0 | 1,705.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,469.0 | 2,086.5 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,653.0 | 2,154.5 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,715.5 | 1,414.5 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,259.5 | 1,239.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,253.5 | 1,236.5 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,679.5 | 2,158.5 | 2.63× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,622.7 | 10,108.8 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,727.0 | 1,414.5 | 2.63× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,210.5 | 1,598.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,149.5 | 1,194.5 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,312.5 | 497.5 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,432.5 | 1,679.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,335.0 | 505.5 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,711.5 | 1,404.0 | 2.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,372.5 | 1,652.5 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,152.5 | 1,568.5 | 2.65× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,170.5 | 2.65× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 818.0 | 308.5 | 2.65× faster |
| in-place right shift | 1,024 elements | 1,346.0 | 507.5 | 2.65× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,329.0 | 501.0 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 398.0 | 149.8 | 2.66× faster |
| copy | 1,024 elements | 701.1 | 263.7 | 2.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,422.0 | 534.5 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,392.5 | 523.0 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,741.0 | 1,403.0 | 2.67× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,141.5 | 10,173.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,690.5 | 2,130.5 | 2.67× faster |
| dot | 1,024 elements | 636.3 | 237.5 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 392.6 | 146.5 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,665.0 | 2,113.0 | 2.68× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,414.4 | 527.1 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,371.5 | 1,626.0 | 2.69× faster |
| negative | 3 elements | 343.9 | 127.9 | 2.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,361.5 | 505.5 | 2.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,271.0 | 471.0 | 2.70× faster |
| around.decimals | 3 elements | 2,269.8 | 837.7 | 2.71× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.8 | 782.7 | 2.71× faster |
| unravel index | 3 elements | 888.8 | 327.8 | 2.71× faster |
| sqrt | 3 elements | 327.4 | 120.7 | 2.71× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,141.5 | 789.3 | 2.71× faster |
| round.decimals | 3 elements | 2,292.3 | 844.5 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,749.0 | 2,112.5 | 2.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,143.0 | 419.5 | 2.72× faster |
| integer operator.multiply | 3 elements, int64 | 396.9 | 145.4 | 2.73× faster |
| frombuffer.offset | 1,024 elements | 485.8 | 177.8 | 2.73× faster |
| integer operator.add | 3 elements, int64 | 395.8 | 144.7 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,289.5 | 1,202.0 | 2.74× faster |
| frombuffer.offset | 3 elements | 486.6 | 177.8 | 2.74× faster |
| count nonzero | 3 elements | 269.7 | 98.1 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,868.5 | 1,404.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,303.0 | 1,199.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,407.5 | 2,323.5 | 2.76× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 732.0 | 265.0 | 2.76× faster |
| reshape | 3 elements | 641.3 | 232.1 | 2.76× faster |
| tan | 1,024 elements | 8,073.8 | 2,918.3 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,513.5 | 1,630.5 | 2.77× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,018.0 | 7,585.5 | 2.77× faster |
| fliplr | 1,024 elements | 345.5 | 124.5 | 2.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,852.0 | 2,105.5 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,309.5 | 470.5 | 2.78× faster |
| integer operator.positive | 3 elements, int64 | 348.3 | 125.1 | 2.78× faster |
| column stack | 3 elements | 1,597.8 | 572.8 | 2.79× faster |
| abs | 3 elements | 346.4 | 124.1 | 2.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,440.0 | 1,590.0 | 2.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,454.0 | 1,595.0 | 2.79× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,314.0 | 1,543.0 | 2.80× faster |
| fliplr | 3 elements | 347.5 | 124.2 | 2.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,347.5 | 481.5 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,176.5 | 2,206.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,420.5 | 1,219.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,407.5 | 2,281.5 | 2.81× faster |
| integer operator.invert | 3 elements, int64 | 350.6 | 124.7 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,938.5 | 1,400.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,543.5 | 2,325.5 | 2.81× faster |
| 2D vector unary plus | pre-existing rows | 355.2 | 126.1 | 2.82× faster |
| absolute | 3 elements | 346.7 | 123.0 | 2.82× faster |
| 3D vector absolute value | pre-existing rows | 347.0 | 123.1 | 2.82× faster |
| vstack | 3 elements | 1,761.0 | 624.6 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,386.5 | 491.0 | 2.82× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 718.0 | 254.0 | 2.83× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 733.0 | 259.0 | 2.83× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 734.0 | 259.0 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 347.3 | 122.5 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,268.8 | 1,152.6 | 2.84× faster |
| integer operator.negative | 3 elements, int64 | 354.3 | 124.9 | 2.84× faster |
| isposinf | 1,024 elements | 2,171.4 | 765.2 | 2.84× faster |
| 3D vector unary plus | pre-existing rows | 355.6 | 125.3 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,347.0 | 474.5 | 2.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,628.0 | 2,330.5 | 2.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,457.0 | 1,214.5 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,444.0 | 507.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,364.5 | 478.0 | 2.85× faster |
| Arguments: index range | 512 × 3, float64 | 26,805.7 | 9,379.2 | 2.86× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,481.0 | 7,477.0 | 2.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,425.5 | 496.0 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,766.0 | 2,699.5 | 2.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,729.5 | 2,678.0 | 2.89× faster |
| integer operator.absolute | 3 elements, int64 | 351.2 | 121.6 | 2.89× faster |
| integer divide | 3 elements, int64 | 842.2 | 291.6 | 2.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,366.0 | 4,626.0 | 2.89× faster |
| Output reuse: stack | 8 × 3, float64 | 2,232.7 | 772.7 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 484.0 | 2.89× faster |
| integer true divide | 3 elements, int64 | 844.8 | 291.7 | 2.90× faster |
| Array protocol: iter | 1,024 int64 elements | 28,937.3 | 9,931.9 | 2.91× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,638.4 | 4,335.7 | 2.91× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,216.8 | 417.2 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,444.5 | 494.0 | 2.92× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,853.5 | 5,070.0 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,350.0 | 460.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,556.5 | 2,234.0 | 2.93× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 653.8 | 222.4 | 2.94× faster |
| broadcast arrays | 1,024 elements | 1,066.5 | 362.5 | 2.94× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 587.0 | 199.2 | 2.95× faster |
| sort | 3 elements, non-monotonic | 825.2 | 279.9 | 2.95× faster |
| flatnonzero | 3 elements | 883.4 | 299.6 | 2.95× faster |
| distance | 1,024 elements | 2,220.3 | 750.8 | 2.96× faster |
| Array protocol: contains | 1,024 int64 elements | 1,688.6 | 570.8 | 2.96× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,155.1 | 727.3 | 2.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,862.1 | 628.4 | 2.96× faster |
| broadcast arrays | 3 elements | 1,073.5 | 361.9 | 2.97× faster |
| Output reuse: fmin | 8 × 3, float64 | 655.4 | 220.9 | 2.97× faster |
| Array method: sum | 1,024 elements | 736.4 | 247.0 | 2.98× faster |
| Output reuse: minimum | 8 × 3, float64 | 668.5 | 224.0 | 2.98× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,884.0 | 5,316.5 | 2.99× faster |
| Output reuse: clip | 8 × 3, float64 | 1,776.1 | 594.3 | 2.99× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,366.0 | 457.0 | 2.99× faster |
| Output reuse: sin | 512 × 3, float64 | 10,376.3 | 3,467.6 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,336.0 | 446.0 | 3.00× faster |
| Output reuse: maximum | 8 × 3, float64 | 657.6 | 219.5 | 3.00× faster |
| in-place mod | 3 elements | 972.5 | 324.5 | 3.00× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,519.2 | 3,172.3 | 3.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,078.1 | 1,025.5 | 3.00× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,929.4 | 642.4 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,479.5 | 491.5 | 3.01× faster |
| inner | 1,024 elements | 871.6 | 288.9 | 3.02× faster |
| Output reuse: cos | 512 × 3, float64 | 10,680.7 | 3,529.2 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,381.5 | 455.5 | 3.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,084.5 | 2,664.0 | 3.03× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,553.0 | 5,120.5 | 3.04× faster |
| bool | scalar 1,024 | 255.6 | 84.0 | 3.04× faster |
| linspace: endpoint=False | 512 samples | 4,693.1 | 1,541.9 | 3.04× faster |
| in-place bitwise or | 1,024 elements | 1,214.5 | 398.5 | 3.05× faster |
| integer operator.positive | 1,024 elements, int64 | 589.1 | 193.1 | 3.05× faster |
| integer positive | 1,024 elements, int64 | 583.7 | 191.3 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,800.0 | 4,844.0 | 3.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,521.0 | 4,423.0 | 3.06× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,514.0 | 494.5 | 3.06× faster |
| array equiv | 3 elements | 1,580.2 | 514.0 | 3.07× faster |
| array equal | 3 elements | 1,245.1 | 404.5 | 3.08× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 780.5 | 253.5 | 3.08× faster |
| ptp | 1,024 elements | 2,420.7 | 786.1 | 3.08× faster |
| bool | scalar 3 | 255.9 | 83.1 | 3.08× faster |
| in-place left shift | 1,024 elements | 1,239.5 | 402.5 | 3.08× faster |
| argmin | 1,024 elements | 1,140.3 | 370.2 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,388.0 | 450.5 | 3.08× faster |
| Output reuse: fmax | 8 × 3, float64 | 652.6 | 211.4 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,993.5 | 1,292.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,672.5 | 1,509.5 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,959.0 | 1,278.5 | 3.10× faster |
| Array method: min | 3 elements | 516.1 | 166.4 | 3.10× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,886.8 | 930.7 | 3.10× faster |
| sin | 1,024 elements | 6,785.3 | 2,187.5 | 3.10× faster |
| nanmax | 1,024 elements, finite/NaN | 2,730.0 | 880.1 | 3.10× faster |
| integer operator.true divide | 3 elements, int64 | 868.8 | 279.7 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,402.5 | 451.5 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,951.0 | 1,271.0 | 3.11× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,508.1 | 806.3 | 3.11× faster |
| diag | 3 elements | 1,092.8 | 350.6 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,689.5 | 1,503.5 | 3.12× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,366.0 | 437.0 | 3.13× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,402.5 | 448.5 | 3.13× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,496.1 | 1,752.2 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,598.5 | 1,465.5 | 3.14× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 660.0 | 210.3 | 3.14× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,077.1 | 342.2 | 3.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,915.5 | 1,242.0 | 3.15× faster |
| squared length | 1,024 elements | 727.3 | 230.4 | 3.16× faster |
| Array method: max | 3 elements | 515.6 | 163.3 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,368.0 | 432.5 | 3.16× faster |
| Array method: prod | 3 elements | 675.9 | 213.6 | 3.16× faster |
| diag | 32 elements | 1,414.2 | 445.2 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,583.0 | 1,442.0 | 3.18× faster |
| 3D vector negation | pre-existing rows | 366.2 | 115.1 | 3.18× faster |
| 2D vector negation | pre-existing rows | 365.8 | 114.9 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,985.0 | 1,250.5 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 10,583.7 | 3,306.2 | 3.20× faster |
| in-place floor divide | 3 elements | 1,006.0 | 314.0 | 3.20× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,910.3 | 596.0 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,540.5 | 1,416.0 | 3.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,531.5 | 1,409.5 | 3.21× faster |
| moveaxis | 1 × 3 | 2,097.2 | 652.3 | 3.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,558.5 | 1,416.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,369.0 | 425.0 | 3.22× faster |
| linspace: dtype=float64 | 512 samples | 5,631.5 | 1,746.8 | 3.22× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,425.5 | 3.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,601.5 | 1,424.5 | 3.23× faster |
| linspace: dtype=bool | 512 samples | 6,393.1 | 1,976.2 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,625.0 | 1,738.0 | 3.24× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,816.1 | 560.5 | 3.24× faster |
| moveaxis | 16 × 64 | 2,117.0 | 653.1 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,137.5 | 1,584.0 | 3.24× faster |
| Arguments: searchsorted right | 512 elements | 970.1 | 298.8 | 3.25× faster |
| trace | 32 × 32 | 1,010.3 | 311.1 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,500.0 | 3,844.5 | 3.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,423.5 | 437.0 | 3.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,435.0 | 440.5 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,682.0 | 1,437.0 | 3.26× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,194.5 | 366.0 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,798.5 | 1,469.5 | 3.27× faster |
| Output reuse: copysign | 8 × 3, float64 | 631.0 | 193.2 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,587.5 | 1,710.5 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,108.5 | 1,563.0 | 3.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,640.5 | 1,722.5 | 3.27× faster |
| full like | 1,024 elements | 1,165.6 | 355.6 | 3.28× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,464.5 | 1,361.0 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,995.5 | 1,215.0 | 3.29× faster |
| stack | 1,024 elements | 2,646.9 | 803.2 | 3.30× faster |
| Output reuse: equal | 8 × 3, float64 | 631.2 | 191.5 | 3.30× faster |
| all | 1,024 elements | 2,088.0 | 632.8 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,659.5 | 1,712.5 | 3.30× faster |
| Output reuse: not equal | 8 × 3, float64 | 632.9 | 191.2 | 3.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,409.0 | 425.5 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,812.0 | 3,565.0 | 3.31× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 373.9 | 112.8 | 3.31× faster |
| Output reuse: greater | 8 × 3, float64 | 627.9 | 189.2 | 3.32× faster |
| operator.matmul | 1,024 elements | 994.4 | 299.4 | 3.32× faster |
| diff | 3 elements | 1,731.2 | 520.4 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,880.0 | 3,863.5 | 3.33× faster |
| Output reuse: positive | 512 × 3, float64 | 1,001.2 | 300.2 | 3.34× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,469.0 | 1,632.0 | 3.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,935.5 | 874.9 | 3.36× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,958.6 | 880.2 | 3.36× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,175.1 | 2,133.5 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,709.5 | 3,478.5 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,614.0 | 3,742.0 | 3.37× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,878.9 | 557.3 | 3.37× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,491.2 | 442.3 | 3.37× faster |
| cumsum | 1,024 elements | 3,941.8 | 1,169.0 | 3.37× faster |
| Output reuse: less | 8 × 3, float64 | 640.6 | 189.9 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,765.5 | 3,778.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,311.5 | 3,639.0 | 3.38× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,505.1 | 444.1 | 3.39× faster |
| in-place power | 3 elements | 478.0 | 141.0 | 3.39× faster |
| take | 3 elements | 839.1 | 247.4 | 3.39× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,651.1 | 1,074.2 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,046.0 | 1,190.0 | 3.40× faster |
| full | 1,024 elements | 1,013.8 | 296.5 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,167.5 | 3.43× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,146.5 | 3,543.5 | 3.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,549.0 | 1,616.5 | 3.43× faster |
| Output reuse: argmin | 8 × 3, float64 | 888.4 | 258.8 | 3.43× faster |
| Output reuse: less equal | 8 × 3, float64 | 649.8 | 188.7 | 3.44× faster |
| nanmin | 1,024 elements, finite/NaN | 2,756.1 | 799.7 | 3.45× faster |
| where(condition): 2d | 512 × 2 | 5,486.7 | 1,591.7 | 3.45× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,531.1 | 443.9 | 3.45× faster |
| trace | 1 × 3 | 1,007.5 | 291.9 | 3.45× faster |
| Output reuse: greater equal | 8 × 3, float64 | 639.0 | 185.1 | 3.45× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,190.5 | 344.5 | 3.46× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,724.3 | 1,076.8 | 3.46× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 716.3 | 206.9 | 3.46× faster |
| cos | 1,024 elements | 7,577.1 | 2,186.9 | 3.46× faster |
| Output reuse: argmax | 8 × 3, float64 | 902.4 | 260.3 | 3.47× faster |
| rollaxis | 16 × 64 | 615.1 | 177.4 | 3.47× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,253.0 | 361.0 | 3.47× faster |
| eye | 2 × 2 | 1,140.8 | 328.5 | 3.47× faster |
| cross | 1,024 × 3 | 22,432.1 | 6,440.8 | 3.48× faster |
| Arguments: index range | 8 × 3, float64 | 2,181.0 | 625.7 | 3.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,087.5 | 3,460.5 | 3.49× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,485.0 | 424.5 | 3.50× faster |
| rollaxis | 1 × 3 | 626.0 | 178.9 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,696.5 | 1,909.0 | 3.51× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,393.9 | 681.5 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,940.5 | 3,398.0 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,157.0 | 3,456.0 | 3.52× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,460.5 | 1,834.5 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,239.5 | 3,176.5 | 3.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,233.0 | 3,439.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,425.0 | 1,805.0 | 3.56× faster |
| int64 | scalar 3 | 289.8 | 81.4 | 3.56× faster |
| intp | scalar 1,024 | 289.9 | 81.3 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,112.5 | 3,116.0 | 3.57× faster |
| int64 | scalar 1,024 | 289.6 | 81.2 | 3.57× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,564.2 | 716.1 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,846.5 | 3,866.5 | 3.58× faster |
| intp | scalar 3 | 289.8 | 80.9 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,052.0 | 3,357.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,594.0 | 3,213.5 | 3.61× faster |
| ix  | 1,024 elements | 1,948.1 | 539.6 | 3.61× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,372.0 | 380.0 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,634.0 | 1,282.5 | 3.61× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,672.1 | 1,015.2 | 3.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,717.5 | 3,236.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,206.0 | 332.5 | 3.63× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,224.1 | 1,716.0 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,617.5 | 1,270.0 | 3.64× faster |
| stack | 3 elements | 1,845.3 | 506.9 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,024.0 | 3,852.0 | 3.64× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,685.1 | 7,047.2 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,440.5 | 3,128.0 | 3.66× faster |
| in-place bitwise and | 1,024 elements | 1,213.0 | 331.5 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,636.0 | 3,714.5 | 3.67× faster |
| in-place bitwise xor | 1,024 elements | 1,208.5 | 329.0 | 3.67× faster |
| ix  | 3 elements | 1,921.8 | 522.2 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,815.5 | 3,747.5 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,723.0 | 1,281.0 | 3.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,791.0 | 1,298.5 | 3.69× faster |
| rad2deg | 1,024 elements | 1,728.8 | 468.2 | 3.69× faster |
| linspace: retstep=True | 512 samples | 5,341.7 | 1,440.8 | 3.71× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,933.3 | 520.3 | 3.72× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,082.0 | 558.0 | 3.73× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,267.1 | 873.5 | 3.74× faster |
| eye | 32 × 32 | 1,577.0 | 421.0 | 3.75× faster |
| hstack | 1,024 elements | 1,991.1 | 531.1 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 824.0 | 219.4 | 3.76× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,369.0 | 363.5 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,973.0 | 1,050.5 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,077.5 | 1,076.5 | 3.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 839.4 | 221.6 | 3.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,784.7 | 997.6 | 3.79× faster |
| 2D vector addition | indexed row, tuple as left operand | 847.5 | 223.1 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 813.7 | 213.6 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,020.0 | 1,052.0 | 3.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,215.5 | 3,458.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,120.5 | 1,339.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,179.0 | 2,924.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,444.0 | 1,685.0 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,105.0 | 1,072.5 | 3.83× faster |
| Array protocol: iter | 3 int64 elements | 572.9 | 149.1 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,110.5 | 2,885.0 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,315.0 | 601.0 | 3.85× faster |
| full like | 3 elements | 864.1 | 224.2 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,105.0 | 1,324.5 | 3.85× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,465.0 | 639.5 | 3.85× faster |
| Output reuse: sum | 512 × 3, float64 | 8,941.5 | 2,318.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,370.0 | 3,456.0 | 3.87× faster |
| degrees | 1,024 elements | 1,728.2 | 446.6 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,056.5 | 3,369.0 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 855.5 | 220.5 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,118.5 | 3,377.5 | 3.88× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,257.5 | 581.0 | 3.89× faster |
| 2D vector addition | indexed row, tuple as right operand | 851.4 | 219.1 | 3.89× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,503.0 | 386.5 | 3.89× faster |
| clip | 1,024 elements | 2,263.2 | 581.5 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 866.1 | 222.5 | 3.89× faster |
| argwhere | 1,024 elements | 5,314.8 | 1,363.5 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 926.8 | 237.6 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 847.4 | 216.9 | 3.91× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 872.5 | 223.3 | 3.91× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,268.5 | 324.5 | 3.91× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,449.0 | 624.0 | 3.92× faster |
| expand dims | 3 elements | 1,276.1 | 325.0 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,190.5 | 301.5 | 3.95× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,503.0 | 633.0 | 3.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,781.5 | 1,462.0 | 3.95× faster |
| expand dims | 1,024 elements | 1,294.2 | 326.1 | 3.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 869.6 | 219.1 | 3.97× faster |
| 3D vector addition | indexed row, tuple as left operand | 893.5 | 224.7 | 3.98× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,281.0 | 573.5 | 3.98× faster |
| Array method: any | 3 elements | 1,318.8 | 331.1 | 3.98× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,201.5 | 552.5 | 3.98× faster |
| amax | 1,024 elements | 1,418.9 | 355.4 | 3.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,132.5 | 1,285.0 | 3.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 896.0 | 224.3 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,840.5 | 1,453.0 | 4.02× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,448.0 | 609.0 | 4.02× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,653.5 | 410.6 | 4.03× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,257.5 | 560.5 | 4.03× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,235.5 | 555.0 | 4.03× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,398.5 | 594.5 | 4.03× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,650.0 | 1,399.5 | 4.04× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,202.0 | 545.0 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 881.2 | 217.6 | 4.05× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,156.6 | 531.5 | 4.06× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,570.0 | 633.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,418.0 | 1,331.5 | 4.07× faster |
| ravel multi index | 3 elements | 1,127.8 | 276.5 | 4.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,482.5 | 608.5 | 4.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,558.5 | 627.0 | 4.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.0 | 592.0 | 4.08× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,989.9 | 3,182.5 | 4.08× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,658.8 | 406.3 | 4.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,155.0 | 1,261.5 | 4.09× faster |
| outer | 1,024 elements | 12,631.8 | 3,090.8 | 4.09× faster |
| ones | 1,024 elements | 1,036.0 | 253.4 | 4.09× faster |
| 3D vector addition | indexed row, tuple as right operand | 899.2 | 219.8 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,020.5 | 1,471.0 | 4.09× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,420.0 | 591.0 | 4.09× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,142.0 | 523.0 | 4.10× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 883.2 | 215.1 | 4.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,592.0 | 631.0 | 4.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,482.5 | 603.5 | 4.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,492.0 | 1,335.0 | 4.11× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 907.0 | 220.3 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,658.0 | 645.0 | 4.12× faster |
| amin | 1,024 elements | 1,439.6 | 349.0 | 4.12× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,341.5 | 567.5 | 4.13× faster |
| broadcast shapes | 3 elements | 1,138.5 | 275.3 | 4.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,233.5 | 540.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,406.0 | 1,307.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,485.5 | 600.5 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,448.0 | 591.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,177.0 | 1,248.5 | 4.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,535.0 | 610.0 | 4.16× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,568.5 | 618.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,545.0 | 612.0 | 4.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,439.0 | 586.0 | 4.16× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,602.0 | 624.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,218.0 | 1,249.0 | 4.18× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,232.0 | 534.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,594.5 | 620.5 | 4.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,583.0 | 1,335.0 | 4.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,264.5 | 1,258.5 | 4.18× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,384.5 | 567.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,525.0 | 600.0 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,421.0 | 575.0 | 4.21× faster |
| full | 3 elements | 706.3 | 167.5 | 4.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,936.1 | 695.5 | 4.22× faster |
| fabs | 1,024 elements | 1,801.8 | 426.5 | 4.22× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,130.0 | 502.0 | 4.24× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,568.0 | 603.0 | 4.26× faster |
| identity | 2 × 2 | 1,503.4 | 352.9 | 4.26× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,522.0 | 590.5 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,419.5 | 566.5 | 4.27× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,536.0 | 593.5 | 4.27× faster |
| positive | 1,024 elements | 804.5 | 188.2 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,549.5 | 596.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,357.0 | 1,251.5 | 4.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,626.0 | 613.0 | 4.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,459.0 | 573.5 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,404.0 | 560.5 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,518.0 | 587.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,534.5 | 590.0 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,275.5 | 529.0 | 4.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,470.5 | 573.5 | 4.31× faster |
| repeat | 3 elements | 844.6 | 195.8 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,287.0 | 1,224.0 | 4.32× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,323.0 | 306.0 | 4.32× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,191.4 | 275.2 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,323.5 | 536.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,252.0 | 288.5 | 4.34× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,460.0 | 566.5 | 4.34× faster |
| broadcast shapes | 1,024 elements | 1,198.7 | 275.2 | 4.36× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,455.5 | 1,711.5 | 4.36× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,246.5 | 515.5 | 4.36× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,252.0 | 516.0 | 4.36× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,219.7 | 279.4 | 4.37× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,713.5 | 392.1 | 4.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,014.5 | 1,375.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,478.5 | 566.5 | 4.38× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,214.4 | 277.5 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,704.5 | 1,075.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,621.5 | 599.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,554.5 | 583.5 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,378.0 | 541.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,224.5 | 1,188.0 | 4.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,385.5 | 542.0 | 4.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,514.5 | 571.0 | 4.40× faster |
| meshgrid | two 32-element vectors | 12,307.8 | 2,794.5 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,724.0 | 1,072.0 | 4.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,626.0 | 595.5 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,453.0 | 556.0 | 4.41× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,388.5 | 541.0 | 4.41× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,367.0 | 536.0 | 4.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,493.0 | 563.5 | 4.42× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,132.5 | 255.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,357.5 | 1,207.5 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,485.5 | 560.0 | 4.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,504.5 | 564.0 | 4.44× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,812.0 | 6,485.5 | 4.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,334.7 | 749.6 | 4.45× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,482.5 | 558.0 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,504.0 | 561.5 | 4.46× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,490.5 | 558.0 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,521.0 | 564.5 | 4.47× faster |
| Output reuse: radians | 512 × 3, float64 | 2,399.2 | 536.9 | 4.47× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,439.5 | 545.0 | 4.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,424.0 | 541.5 | 4.48× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,449.0 | 547.0 | 4.48× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,279.5 | 509.0 | 4.48× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,060.0 | 1,129.5 | 4.48× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,650.0 | 591.5 | 4.48× faster |
| identity | 32 × 32 | 1,998.8 | 445.6 | 4.49× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,894.7 | 421.9 | 4.49× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,876.5 | 6,428.5 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,203.5 | 490.5 | 4.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,392.0 | 532.0 | 4.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,831.8 | 629.7 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,495.5 | 554.5 | 4.50× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,906.8 | 423.1 | 4.51× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,625.5 | 582.0 | 4.51× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,531.0 | 561.0 | 4.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,860.8 | 633.2 | 4.52× faster |
| linalg.det | 32 × 32 | 9,669.0 | 2,138.3 | 4.52× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,031.1 | 1,112.2 | 4.52× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,548.5 | 563.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,291.0 | 1,168.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,457.0 | 1,204.5 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,486.0 | 548.5 | 4.53× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,476.8 | 767.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,405.0 | 530.5 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,526.0 | 557.0 | 4.54× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,279.0 | 282.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,678.0 | 589.5 | 4.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,424.5 | 1,411.5 | 4.55× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,445.0 | 536.5 | 4.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,199.0 | 1,140.0 | 4.56× faster |
| Output reuse: std | 512 × 3, float64 | 29,069.2 | 6,365.2 | 4.57× faster |
| determinant | 32 × 32 | 9,677.7 | 2,118.3 | 4.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,443.5 | 534.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,522.5 | 1,208.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,390.5 | 522.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,886.5 | 1,068.0 | 4.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,388.5 | 522.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,919.5 | 638.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,120.5 | 244.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,156.5 | 252.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,307.5 | 1,154.5 | 4.60× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,761.0 | 600.0 | 4.60× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,494.5 | 542.0 | 4.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,512.0 | 545.0 | 4.61× faster |
| matmul | 3 elements | 789.0 | 171.1 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,604.0 | 564.5 | 4.61× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,935.3 | 2,150.4 | 4.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,481.0 | 535.5 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.5 | 557.0 | 4.64× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,555.0 | 550.5 | 4.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,422.0 | 521.0 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,170.5 | 251.5 | 4.65× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,512.5 | 539.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,431.0 | 521.5 | 4.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,555.5 | 548.0 | 4.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,945.0 | 1,060.0 | 4.67× faster |
| where | 3 elements | 795.2 | 170.2 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,544.5 | 544.0 | 4.68× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,361.5 | 503.5 | 4.69× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,433.5 | 518.5 | 4.69× faster |
| 2D vector addition | existing row, tuple as left operand | 705.1 | 150.2 | 4.69× faster |
| ravel multi index | 1,024 elements | 6,009.4 | 1,279.3 | 4.70× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,577.0 | 548.0 | 4.70× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,539.5 | 540.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,437.0 | 518.0 | 4.70× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,487.0 | 528.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,553.0 | 541.5 | 4.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,519.5 | 533.5 | 4.72× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,812.5 | 595.5 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,418.0 | 511.5 | 4.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 702.7 | 148.6 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,483.0 | 525.0 | 4.73× faster |
| ones like | 1,024 elements | 1,391.5 | 294.2 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,124.0 | 237.5 | 4.73× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,516.0 | 531.5 | 4.73× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,728.6 | 786.9 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,999.5 | 632.5 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,526.5 | 532.5 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,692.0 | 567.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,636.0 | 555.0 | 4.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,785.8 | 586.4 | 4.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,539.5 | 534.5 | 4.75× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 938.6 | 197.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,718.0 | 992.5 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,073.5 | 1,067.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,595.5 | 545.0 | 4.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 687.9 | 144.4 | 4.76× faster |
| Output reuse: mean | 512 × 3, float64 | 11,182.2 | 2,342.6 | 4.77× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,607.5 | 546.0 | 4.78× faster |
| unique: return index | 512 elements | 14,424.0 | 3,016.6 | 4.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,386.0 | 498.5 | 4.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,157.5 | 1,077.5 | 4.79× faster |
| broadcast to | 3 elements | 2,275.7 | 475.3 | 4.79× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,988.0 | 5,196.0 | 4.81× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,274.0 | 264.9 | 4.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,458.5 | 718.6 | 4.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,834.5 | 1,003.5 | 4.82× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,241.5 | 257.5 | 4.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,534.0 | 525.5 | 4.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,793.0 | 993.5 | 4.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 699.6 | 144.9 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,664.0 | 551.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,690.5 | 556.5 | 4.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,182.5 | 244.5 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 720.0 | 148.7 | 4.84× faster |
| Array method: sum | 3 elements | 512.2 | 105.6 | 4.85× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,648.3 | 6,103.0 | 4.86× faster |
| 2D vector addition | existing row, tuple as right operand | 704.6 | 145.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,634.0 | 541.0 | 4.87× faster |
| Array method: any | 1,024 elements | 1,621.3 | 332.7 | 4.87× faster |
| Arguments: std correction | 512 × 3, float64 | 29,387.1 | 6,030.1 | 4.87× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,349.5 | 482.0 | 4.87× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,595.4 | 532.3 | 4.88× faster |
| radians | 1,024 elements | 1,730.2 | 354.4 | 4.88× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,163.0 | 238.0 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 722.4 | 147.8 | 4.89× faster |
| Output reuse: var | 512 × 3, float64 | 28,401.3 | 5,806.6 | 4.89× faster |
| 3D vector addition | existing row, tuple as left operand | 740.3 | 151.0 | 4.90× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,147.5 | 234.0 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 686.3 | 139.9 | 4.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 713.9 | 145.5 | 4.91× faster |
| broadcast to | 1,024 elements | 2,318.9 | 472.5 | 4.91× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,815.6 | 6,074.9 | 4.91× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,472.5 | 502.0 | 4.93× faster |
| 3D vector subtraction | existing row, tuple as left operand | 740.6 | 150.0 | 4.94× faster |
| integer operator.matmul | 3 elements, int64 | 744.0 | 150.5 | 4.94× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,460.5 | 497.5 | 4.95× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,634.3 | 531.5 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,510.5 | 506.0 | 4.96× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,407.5 | 485.0 | 4.96× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,471.0 | 497.5 | 4.97× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,652.5 | 534.0 | 4.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,514.0 | 505.0 | 4.98× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,459.5 | 494.0 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 752.8 | 150.4 | 5.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,541.0 | 706.3 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,501.0 | 498.5 | 5.02× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 538.0 | 5.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,173.5 | 233.5 | 5.03× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,244.0 | 245.5 | 5.07× faster |
| 3D vector addition | existing row, tuple as right operand | 739.6 | 145.9 | 5.07× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,360.8 | 1,845.4 | 5.07× faster |
| 3D vector subtraction | existing row, tuple as right operand | 741.0 | 145.3 | 5.10× faster |
| interp.unordered | 1,024 elements | 61,387.4 | 12,005.1 | 5.11× faster |
| Arguments: var correction | 512 × 3, float64 | 28,304.4 | 5,532.6 | 5.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 748.0 | 146.1 | 5.12× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 723.1 | 141.1 | 5.12× faster |
| deg2rad | 1,024 elements | 1,724.1 | 336.2 | 5.13× faster |
| Array protocol: repr | 1,024 int64 elements | 30,105.0 | 5,860.3 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,544.0 | 493.0 | 5.16× faster |
| searchsorted | 3 elements | 866.0 | 167.8 | 5.16× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,695.3 | 5,556.1 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,617.5 | 506.5 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,797.0 | 926.5 | 5.18× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,705.5 | 522.5 | 5.18× faster |
| Array method: mean | 1,024 elements | 2,357.3 | 453.9 | 5.19× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,745.2 | 5,496.9 | 5.23× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,046.5 | 199.5 | 5.25× faster |
| vecdot | 3 elements | 802.6 | 152.8 | 5.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,692.5 | 511.5 | 5.26× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,020.7 | 760.6 | 5.29× faster |
| linspace | 1,024 elements | 5,302.5 | 997.6 | 5.32× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,024.5 | 191.5 | 5.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,595.5 | 485.0 | 5.35× faster |
| zeros like: dtype=bool | 8 elements | 1,071.6 | 200.0 | 5.36× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 969.0 | 180.5 | 5.37× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,769.1 | 514.8 | 5.38× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,333.5 | 4,473.0 | 5.44× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,403.3 | 441.1 | 5.45× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,565.1 | 1,567.7 | 5.46× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 975.5 | 178.0 | 5.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,485.0 | 451.5 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 990.0 | 179.0 | 5.53× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,441.0 | 440.0 | 5.55× faster |
| zeros like: dtype=bool | 512 elements | 1,111.8 | 200.1 | 5.56× faster |
| around | 3 elements | 960.8 | 172.9 | 5.56× faster |
| zeros like: dtype=int | 8 elements | 1,046.2 | 187.9 | 5.57× faster |
| array | 1,024 elements | 29,913.7 | 5,358.8 | 5.58× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,422.3 | 970.3 | 5.59× faster |
| Array method: all | 3 elements | 984.7 | 175.9 | 5.60× faster |
| zeros like: dtype=float | 512 elements | 1,256.7 | 220.4 | 5.70× faster |
| argmax | 3 elements | 893.4 | 154.7 | 5.78× faster |
| zeros like: dtype=float | 8 elements | 1,078.1 | 186.5 | 5.78× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,087.0 | 188.0 | 5.78× faster |
| argmin | 3 elements | 905.8 | 156.0 | 5.81× faster |
| Arguments: interp period | 8 elements | 9,402.4 | 1,617.3 | 5.81× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,497.7 | 11,596.9 | 5.82× faster |
| outer | 3 elements | 2,034.0 | 348.0 | 5.84× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,047.1 | 861.2 | 5.86× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,240.8 | 11,578.3 | 5.89× faster |
| sum | 1,024 elements | 1,520.2 | 256.8 | 5.92× faster |
| argsort | 3 elements, non-monotonic | 1,204.5 | 202.0 | 5.96× faster |
| zeros like: dtype=int | 512 elements | 1,295.5 | 217.1 | 5.97× faster |
| isclose | 1,024 elements | 16,827.4 | 2,809.2 | 5.99× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,906.8 | 481.3 | 6.04× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 14,259.3 | 2,359.1 | 6.04× faster |
| in-place bitwise or | 3 elements | 932.0 | 154.0 | 6.05× faster |
| meshgrid | two 3-element vectors | 11,378.7 | 1,874.0 | 6.07× faster |
| 2D vector cross product | pre-existing rows | 445.2 | 72.9 | 6.11× faster |
| interp.periodic | 3 elements | 9,137.9 | 1,491.3 | 6.13× faster |
| inner | 3 elements | 728.6 | 118.7 | 6.14× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,132.8 | 347.4 | 6.14× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 14,555.0 | 2,362.8 | 6.16× faster |
| Array method: mean | 3 elements | 1,913.8 | 307.4 | 6.23× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,557.7 | 247.5 | 6.29× faster |
| hstack | 3 elements | 1,210.1 | 191.6 | 6.32× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,777.0 | 9,779.1 | 6.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,177.2 | 659.2 | 6.34× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,821.3 | 2,023.0 | 6.34× faster |
| Output reuse: cumprod | 512 × 3, float64 | 13,259.5 | 2,084.8 | 6.36× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,555.2 | 398.4 | 6.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,839.5 | 595.5 | 6.45× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,755.2 | 271.4 | 6.47× faster |
| in-place bitwise and | 3 elements | 899.0 | 139.0 | 6.47× faster |
| ptp | 3 elements | 1,984.2 | 306.7 | 6.47× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,765.8 | 9,694.8 | 6.47× faster |
| ones like | 3 elements | 1,064.0 | 163.3 | 6.52× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,044.1 | 3,493.3 | 6.60× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,154.3 | 931.2 | 6.61× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,722.0 | 562.0 | 6.62× faster |
| in-place right shift | 3 elements | 947.0 | 142.5 | 6.65× faster |
| operator.matmul | 3 elements | 883.5 | 132.4 | 6.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,660.2 | 248.7 | 6.68× faster |
| std | 1,024 elements | 11,771.4 | 1,761.0 | 6.68× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,857.0 | 576.5 | 6.69× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,295.5 | 342.0 | 6.71× faster |
| in-place bitwise xor | 3 elements | 935.5 | 139.0 | 6.73× faster |
| in-place left shift | 3 elements | 953.5 | 141.5 | 6.74× faster |
| Output reuse: cumsum | 512 × 3, float64 | 13,183.0 | 1,951.2 | 6.76× faster |
| indices | 2 × 2 | 2,222.5 | 324.7 | 6.84× faster |
| tile | 1,024 elements | 2,839.7 | 414.5 | 6.85× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,790.1 | 5,361.6 | 6.86× faster |
| Output reuse: all | 512 × 3, float64 | 8,505.9 | 1,234.9 | 6.89× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,333.3 | 622.6 | 6.96× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,542.5 | 365.0 | 6.97× faster |
| zeros like | 1,024 elements | 1,249.8 | 177.2 | 7.05× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,710.0 | 384.0 | 7.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,249.7 | 176.9 | 7.06× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,731.0 | 244.6 | 7.08× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,324.6 | 606.3 | 7.13× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,392.5 | 334.5 | 7.15× faster |
| Output reuse: sum | 8 × 3, float64 | 1,912.7 | 267.3 | 7.16× faster |
| nansum | 1,024 elements, finite/NaN | 7,263.0 | 1,005.8 | 7.22× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,473.8 | 203.7 | 7.24× faster |
| allclose | 1,024 elements | 19,177.0 | 2,641.7 | 7.26× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,485.5 | 341.5 | 7.28× faster |
| isneginf | 3 elements | 1,220.6 | 167.4 | 7.29× faster |
| linspace: dtype=int64 | 8 samples | 5,746.3 | 788.0 | 7.29× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,780.5 | 2,708.1 | 7.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,530.5 | 344.5 | 7.35× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,090.5 | 419.5 | 7.37× faster |
| round | 3 elements | 944.8 | 128.1 | 7.38× faster |
| cumsum | 3 elements | 1,346.6 | 182.0 | 7.40× faster |
| random.uniform | 3 elements | 1,779.3 | 240.1 | 7.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,635.5 | 2,109.0 | 7.41× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,418.0 | 326.0 | 7.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,473.0 | 331.0 | 7.47× faster |
| ones | 3 elements | 802.7 | 107.0 | 7.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,638.0 | 1,550.0 | 7.51× faster |
| clip | 3 elements | 1,704.1 | 226.5 | 7.52× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,690.0 | 3,940.5 | 7.53× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,288.0 | 569.1 | 7.53× faster |
| mean | 1,024 elements | 2,499.5 | 328.6 | 7.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,321.0 | 2,006.0 | 7.64× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,885.5 | 4,135.5 | 7.71× faster |
| Output reuse: prod | 8 × 3, float64 | 1,856.8 | 240.5 | 7.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,641.5 | 341.0 | 7.75× faster |
| Output reuse: amax | 8 × 3, float64 | 2,070.9 | 266.4 | 7.77× faster |
| Output reuse: amin | 8 × 3, float64 | 2,085.0 | 266.9 | 7.81× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,656.0 | 211.6 | 7.83× faster |
| Output reuse: all | 8 × 3, float64 | 1,915.5 | 242.8 | 7.89× faster |
| dot | 3 elements | 534.8 | 67.7 | 7.90× faster |
| 2D vector dot product | pre-existing rows | 539.8 | 67.9 | 7.95× faster |
| 3D vector dot product | pre-existing rows | 540.3 | 67.6 | 7.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,531.0 | 316.5 | 8.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,905.4 | 613.0 | 8.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,899.5 | 236.9 | 8.02× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,351.0 | 291.0 | 8.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,429.5 | 300.5 | 8.08× faster |
| Arguments: unique options | 512 elements | 31,231.6 | 3,841.0 | 8.13× faster |
| Output reuse: amin | 512 × 3, float64 | 18,850.9 | 2,308.3 | 8.17× faster |
| zeros like | 3 elements | 958.0 | 117.3 | 8.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,359.0 | 288.0 | 8.19× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,061.5 | 3,262.0 | 8.30× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,440.2 | 173.5 | 8.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,509.5 | 300.0 | 8.37× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,777.2 | 2,358.0 | 8.39× faster |
| diagflat | 32 elements | 4,462.0 | 526.2 | 8.48× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,848.8 | 567.5 | 8.54× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,389.5 | 279.0 | 8.56× faster |
| unique: return index | 8 elements | 4,749.6 | 552.6 | 8.60× faster |
| prod | 3 elements | 1,324.7 | 153.9 | 8.61× faster |
| Output reuse: amax | 512 × 3, float64 | 18,872.4 | 2,167.0 | 8.71× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,939.2 | 564.6 | 8.75× faster |
| squared length | 3 elements | 585.8 | 66.6 | 8.80× faster |
| 3D vector squared length | pre-existing rows | 595.3 | 67.1 | 8.87× faster |
| determinant | 3 × 3 | 2,342.3 | 263.2 | 8.90× faster |
| linalg.det | 3 × 3 | 2,345.2 | 263.2 | 8.91× faster |
| cumprod | 3 elements | 1,221.0 | 136.0 | 8.98× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,598.3 | 177.1 | 9.02× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,949.7 | 2,319.9 | 9.03× faster |
| 2D vector squared length | pre-existing rows | 601.2 | 66.4 | 9.05× faster |
| any | 3 elements | 1,941.7 | 213.2 | 9.11× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,857.5 | 532.2 | 9.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,336.0 | 2,209.6 | 9.20× faster |
| isposinf | 3 elements | 1,559.9 | 168.5 | 9.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,453.9 | 2,205.4 | 9.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,269.0 | 1,645.0 | 9.28× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,747.9 | 187.2 | 9.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,302.0 | 1,628.5 | 9.40× faster |
| diagflat | 3 elements | 4,055.6 | 431.3 | 9.40× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,649.6 | 172.1 | 9.59× faster |
| linspace: dtype=float64 | 8 samples | 4,958.5 | 515.1 | 9.63× faster |
| Output reuse: prod | 512 × 3, float64 | 8,638.4 | 887.9 | 9.73× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,865.8 | 191.5 | 9.74× faster |
| linspace: dtype=bool | 8 samples | 5,363.8 | 545.8 | 9.83× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,028.3 | 907.3 | 9.95× faster |
| Output reuse: any | 512 × 3, float64 | 7,501.5 | 736.3 | 10.19× faster |
| linspace: endpoint=False | 8 samples | 3,993.2 | 385.9 | 10.35× faster |
| amax | 3 elements | 1,217.8 | 115.1 | 10.58× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,873.3 | 269.1 | 10.68× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,857.8 | 266.2 | 10.74× faster |
| linspace: retstep=True | 8 samples | 4,529.3 | 420.7 | 10.77× faster |
| amin | 3 elements | 1,249.4 | 115.4 | 10.83× faster |
| sum | 3 elements | 1,252.0 | 115.4 | 10.85× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,092.3 | 192.0 | 10.90× faster |
| any | 1,024 elements | 2,330.3 | 213.5 | 10.91× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,833.9 | 346.2 | 11.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,230.5 | 1,370.5 | 11.11× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,841.7 | 253.9 | 11.19× faster |
| unravel index | 1,024 elements | 15,578.7 | 1,391.8 | 11.19× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,917.1 | 341.3 | 11.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,099.6 | 5,282.0 | 11.57× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,720.9 | 5,229.7 | 11.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,277.5 | 1,314.0 | 11.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,542.6 | 5,248.9 | 11.72× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,002.3 | 1,363.1 | 11.74× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,367.4 | 5,353.1 | 11.84× faster |
| mean | 3 elements | 2,219.4 | 186.9 | 11.87× faster |
| nansum | 3 elements, finite/NaN | 3,529.4 | 296.8 | 11.89× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,597.6 | 5,310.1 | 11.98× faster |
| tile | 3 elements | 2,289.5 | 190.6 | 12.01× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,122.4 | 5,279.5 | 12.15× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,273.1 | 5,213.2 | 12.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,593.0 | 1,020.0 | 12.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,809.0 | 1,029.0 | 12.45× faster |
| 2D vector distance | pre-existing rows | 1,564.1 | 123.2 | 12.70× faster |
| distance | 3 elements | 1,583.0 | 124.4 | 12.73× faster |
| 3D vector distance | pre-existing rows | 1,590.0 | 124.4 | 12.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,503.5 | 972.0 | 12.86× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,539.6 | 4,712.7 | 13.06× faster |
| 3D vector length (norm) | pre-existing rows | 1,015.3 | 77.5 | 13.10× faster |
| linalg.norm | 3 elements | 1,019.5 | 77.4 | 13.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,407.0 | 1,016.0 | 13.20× faster |
| all | 3 elements | 1,646.9 | 124.8 | 13.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,807.5 | 969.5 | 13.21× faster |
| 3D vector squared distance | pre-existing rows | 1,007.1 | 75.7 | 13.30× faster |
| random.randint | 3 elements | 4,003.3 | 300.2 | 13.34× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,857.0 | 4,606.4 | 13.43× faster |
| unique: axis=0, return counts | 512 × 2 | 195,357.0 | 14,544.2 | 13.43× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,920.7 | 217.0 | 13.46× faster |
| 2D vector squared distance | pre-existing rows | 1,000.4 | 74.2 | 13.48× faster |
| 2D vector length (norm) | pre-existing rows | 1,031.8 | 76.5 | 13.49× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,173.5 | 4,584.6 | 13.56× faster |
| argwhere | 3 elements | 1,946.6 | 143.5 | 13.57× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,451.0 | 4,596.3 | 13.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,908.0 | 1,018.5 | 13.66× faster |
| squared distance | 3 elements | 1,039.6 | 75.6 | 13.75× faster |
| roll | 1,024 elements | 7,001.2 | 500.3 | 13.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,691.5 | 978.0 | 14.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,732.5 | 978.5 | 14.03× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,855.5 | 344.5 | 14.09× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 73,315.7 | 5,189.2 | 14.13× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 270,254.0 | 19,058.6 | 14.18× faster |
| unique: axis=0, return index | 512 × 2 | 204,562.2 | 14,326.9 | 14.28× faster |
| Output reuse: mean | 8 × 3, float64 | 3,936.4 | 266.5 | 14.77× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,790.6 | 3,961.2 | 14.84× faster |
| normalize | 3 elements | 1,812.2 | 120.5 | 15.04× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,523.0 | 167.1 | 15.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,622.0 | 303.0 | 15.25× faster |
| 3D vector normalization | pre-existing rows | 1,802.8 | 117.9 | 15.29× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,005.3 | 14,836.1 | 15.37× faster |
| 2D vector normalization | pre-existing rows | 1,806.8 | 116.7 | 15.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,014.5 | 730.0 | 16.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,307.0 | 736.0 | 16.72× faster |
| linspace | 3 elements | 4,204.1 | 251.0 | 16.75× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,161.8 | 188.0 | 16.82× faster |
| roll | 3 elements | 6,328.4 | 374.3 | 16.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,057.0 | 713.0 | 16.91× faster |
| nanmax | 3 elements, finite/NaN | 2,351.6 | 138.8 | 16.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,798.5 | 695.5 | 16.96× faster |
| Output reuse: var | 8 × 3, float64 | 9,686.6 | 569.0 | 17.02× faster |
| nanmin | 3 elements, finite/NaN | 2,451.5 | 138.3 | 17.73× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,544.8 | 820.2 | 17.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,035.5 | 730.5 | 17.84× faster |
| unique: return counts | 8 elements | 8,762.9 | 490.7 | 17.86× faster |
| Output reuse: std | 8 × 3, float64 | 10,271.8 | 567.1 | 18.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,402.5 | 737.5 | 18.17× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,752.1 | 260.7 | 18.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,763.5 | 693.0 | 18.42× faster |
| Arguments: unique equal nan | 8 elements | 8,386.8 | 452.1 | 18.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,121.5 | 699.0 | 18.77× faster |
| Array protocol: contains | 3 int64 elements | 1,393.0 | 67.5 | 20.64× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,964.2 | 2,769.2 | 20.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,165.0 | 531.0 | 21.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,955.5 | 514.0 | 21.31× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,054.4 | 2,713.6 | 21.39× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,079.1 | 467.6 | 21.55× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,115.7 | 2,667.3 | 22.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,606.5 | 521.5 | 22.26× faster |
| Arguments: var correction | 8 × 3, float64 | 9,901.4 | 437.7 | 22.62× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,252.3 | 791.8 | 23.05× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,788.1 | 454.3 | 23.75× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,941.5 | 414.5 | 23.98× faster |
| Arguments: unique options | 8 elements | 18,031.4 | 743.9 | 24.24× faster |
| Arguments: std correction | 8 × 3, float64 | 10,504.3 | 423.1 | 24.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,642.5 | 463.5 | 25.12× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,484.2 | 416.7 | 25.16× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,819.0 | 501.0 | 25.59× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,016.0 | 496.0 | 26.24× faster |
| isclose | 3 elements | 13,397.6 | 500.7 | 26.76× faster |
| unique | 3 elements | 7,259.0 | 269.2 | 26.97× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,580.0 | 516.5 | 28.23× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,349.0 | 506.0 | 28.36× faster |
| std | 3 elements | 9,939.7 | 281.5 | 35.31× faster |
| allclose | 3 elements | 15,087.9 | 352.2 | 42.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,351.3 | 846.5 | 48.85× faster |
| unique: axis=0, return index | 8 × 2 | 32,407.2 | 648.7 | 49.96× faster |
| unique: axis=0, return counts | 8 × 2 | 38,740.1 | 666.3 | 58.14× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,623.9 | 880.9 | 58.60× faster |
| 3D vector cross product | pre-existing rows | 14,548.0 | 127.6 | 114.01× faster |
| cross | 3 elements | 14,779.9 | 127.3 | 116.10× faster |
| Array protocol: repr | 3 int64 elements | 19,372.7 | 102.5 | 189.00× faster |
| coplanar | 4 points | 21,436.8 | 71.5 | 299.82× faster |
| coplanar | 1,024 points | 1,178,856.4 | 1,697.2 | 694.59× faster |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental cases use medians of five 200-call timeit batches;
shape cases reorder or remove axes; sorts use non-monotonic input.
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

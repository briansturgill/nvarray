# nvarray common-path full benchmark (amd64, windows)

**Run started** 2026-12-16 17:33 Mountain Standard Time on **bill**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **1989/2125**
Median nvarray vs NumPy: **2.80× faster** · Average nvarray vs NumPy: **4.74× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 17,319.0 | 66,870.5 | 3.86× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,905.5 | 36,030.5 | 3.64× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 10,030.5 | 34,884.0 | 3.48× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 10,073.5 | 34,971.0 | 3.47× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 10,016.5 | 30,668.5 | 3.06× slower |
| maximum **NumPy wins** | 1,024 elements | 793.5 | 2,363.9 | 2.98× slower |
| minimum **NumPy wins** | 1,024 elements | 809.7 | 2,383.4 | 2.94× slower |
| trunc **NumPy wins** | 1,024 elements | 820.5 | 2,395.0 | 2.92× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,549.0 | 26,775.5 | 2.80× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 9,584.5 | 26,799.0 | 2.80× slower |
| ceil **NumPy wins** | 1,024 elements | 756.6 | 2,109.6 | 2.79× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 26,802.0 | 73,892.0 | 2.76× slower |
| floor **NumPy wins** | 1,024 elements | 731.8 | 1,836.7 | 2.51× slower |
| rint **NumPy wins** | 1,024 elements | 780.0 | 1,883.0 | 2.41× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,771.0 | 20,807.0 | 2.37× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,922.0 | 20,382.0 | 2.28× slower |
| fmax **NumPy wins** | 1,024 elements | 881.5 | 2,001.5 | 2.27× slower |
| fmin.different **NumPy wins** | 1,024 elements | 869.5 | 1,965.0 | 2.26× slower |
| fmin **NumPy wins** | 1,024 elements | 892.5 | 2,012.0 | 2.25× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,222.0 | 18,156.0 | 2.21× slower |
| Column-major output: logical xor **NumPy wins** | 128 × 256, float64, transposed | 42,641.0 | 93,764.0 | 2.20× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 8,856.0 | 18,621.0 | 2.10× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 8,397.0 | 17,557.5 | 2.09× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 9,008.0 | 18,277.0 | 2.03× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 31,387.5 | 63,671.5 | 2.03× slower |
| Column-major output: logical or **NumPy wins** | 128 × 256, float64, transposed | 27,551.5 | 55,362.5 | 2.01× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,050.0 | 4,000.0 | 1.95× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 4,000.0 | 1.90× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,440.0 | 2,400.0 | 1.67× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 31,823.5 | 52,912.0 | 1.66× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,100.0 | 3,400.0 | 1.62× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,460.0 | 2,360.0 | 1.62× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 587.0 | 927.0 | 1.58× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 15,680.5 | 24,744.0 | 1.58× slower |
| Column-major output: logical not **NumPy wins** | 128 × 256, float64, transposed | 21,572.5 | 33,397.5 | 1.55× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,200.0 | 3,400.0 | 1.55× slower |
| Array method: max **NumPy wins** | 1,024 elements | 896.5 | 1,382.0 | 1.54× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 690.0 | 1,057.5 | 1.53× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 31,799.0 | 48,590.0 | 1.53× slower |
| Strided predicates: isneginf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 21,470.0 | 32,352.5 | 1.51× slower |
| Array method: min **NumPy wins** | 1,024 elements | 918.7 | 1,371.8 | 1.49× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 1,450.0 | 2,150.0 | 1.48× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 615.0 | 902.5 | 1.47× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 635.5 | 924.0 | 1.45× slower |
| logical xor **NumPy wins** | 1,024 elements | 2,081.6 | 3,009.3 | 1.45× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 1,440.0 | 2,070.0 | 1.44× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 1,490.0 | 2,140.0 | 1.44× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 9,474.0 | 13,051.5 | 1.38× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,820.0 | 3,880.0 | 1.38× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 1,510.0 | 2,060.0 | 1.36× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 9,685.5 | 13,065.0 | 1.35× slower |
| logical and **NumPy wins** | 1,024 elements | 1,523.3 | 2,034.2 | 1.34× slower |
| Strided predicates: isposinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 24,496.5 | 32,235.5 | 1.32× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,330.0 | 1,740.0 | 1.31× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,390.5 | 4,394.0 | 1.30× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 820.0 | 1,035.0 | 1.26× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 17,567.0 | 22,117.5 | 1.26× slower |
| in-place mod **NumPy wins** | 1,024 elements | 8,600.0 | 10,800.0 | 1.26× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,220.0 | 5,280.0 | 1.25× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, row-major output | 35,625.5 | 44,573.5 | 1.25× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 820.0 | 1,010.0 | 1.23× slower |
| equal **NumPy wins** | 1,024 elements | 707.8 | 869.9 | 1.23× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,520.0 | 1,865.0 | 1.23× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 22,650.0 | 27,700.0 | 1.22× slower |
| not equal **NumPy wins** | 1,024 elements | 695.5 | 848.1 | 1.22× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 23,000.0 | 27,800.0 | 1.21× slower |
| logical or **NumPy wins** | 1,024 elements | 1,526.0 | 1,834.0 | 1.20× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 23,400.0 | 28,000.0 | 1.20× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 23,450.0 | 28,000.0 | 1.19× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 12,201.5 | 14,531.5 | 1.19× slower |
| searchsorted **NumPy wins** | 1,024 elements | 18,184.0 | 21,542.5 | 1.18× slower |
| round **NumPy wins** | 1,024 elements | 1,635.1 | 1,934.9 | 1.18× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 12,719.5 | 15,032.5 | 1.18× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 6,500.0 | 1.18× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 6,500.0 | 1.18× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 12,722.5 | 15,014.0 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 20,700.0 | 24,300.0 | 1.17× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 18,320.0 | 21,360.0 | 1.17× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 5,100.0 | 1.16× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 6,600.0 | 1.16× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 60,848.0 | 69,844.0 | 1.15× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 5,250.0 | 1.14× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 6,500.0 | 1.14× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 23,595.5 | 26,902.5 | 1.14× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 660.0 | 750.0 | 1.14× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 21,820.0 | 24,705.0 | 1.13× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 21,050.0 | 23,800.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,700.0 | 5,200.0 | 1.11× slower |
| Strided predicates: isnan **NumPy wins** | 4 × 32 × 32, float64, reversed batches, stepped last axis | 4,057.5 | 4,486.5 | 1.11× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 5,300.0 | 1.10× slower |
| argmax **NumPy wins** | 1,024 elements | 1,542.0 | 1,700.5 | 1.10× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,450.0 | 3,800.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 22,150.0 | 24,300.0 | 1.10× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 7,920.0 | 8,610.0 | 1.09× slower |
| isnan **NumPy wins** | 1,024 elements | 644.5 | 699.5 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 22,600.0 | 24,450.0 | 1.08× slower |
| divmod **NumPy wins** | 1,024 elements | 14,333.0 | 15,461.0 | 1.08× slower |
| around **NumPy wins** | 1,024 elements | 1,717.5 | 1,848.0 | 1.08× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 930.0 | 1,000.0 | 1.08× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 8,064.3 | 8,669.0 | 1.07× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,068.7 | 8,643.9 | 1.07× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,574.2 | 2,746.5 | 1.07× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 9,840.0 | 10,475.0 | 1.06× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 8,137.5 | 8,660.8 | 1.06× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 9,600.0 | 1.05× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,760.0 | 8,110.0 | 1.05× slower |
| Arguments: clip bounds **NumPy wins** | 512 × 3, float64 | 3,000.0 | 3,130.0 | 1.04× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 19,061.0 | 19,732.5 | 1.04× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 19,207.5 | 19,854.5 | 1.03× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 6,700.0 | 1.03× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 12,490.0 | 12,835.0 | 1.03× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 3,800.0 | 1.03× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, float64, reversed | 3,700.0 | 3,800.0 | 1.03× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,600.0 | 19,100.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 93.5 | 96.0 | 1.03× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 9,650.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 94.0 | 96.5 | 1.03× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 27,820.0 | 28,535.0 | 1.03× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 571.5 | 585.5 | 1.02× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 27,385.0 | 27,970.0 | 1.02× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,812.5 | 6,958.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 94.5 | 96.0 | 1.02× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 19,233.0 | 19,516.0 | 1.01× slower |
| log2 **NumPy wins** | 1,024 elements | 9,275.0 | 9,409.5 | 1.01× slower |
| random.rand **NumPy wins** | 1,024 elements | 7,239.5 | 7,342.0 | 1.01× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,300.0 | 15,500.0 | 1.01× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 26,200.0 | 26,500.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 94.0 | 95.0 | 1.01× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 9,325.0 | 9,390.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.8 | 53.1 | 1.01× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 13,290.0 | 13,365.0 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 18,200.0 | 18,300.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.9 | 53.1 | 1.00× slower |
| arcsinh **NumPy wins** | 1,024 elements | 19,076.5 | 19,142.0 | 1.00× slower |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 6,400.0 | same speed |
| Output reuse: greater | 512 × 3, float64 | 910.0 | 910.0 | same speed |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,215.0 | 73,915.0 | 1.00× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,170.0 | 3,145.0 | 1.01× faster |
| Output reuse: log | 512 × 3, float64 | 7,760.0 | 7,690.0 | 1.01× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,350.0 | 5,300.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 15,600.0 | 1.01× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,470.0 | 1,450.0 | 1.01× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,450.0 | 8,330.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 55,800.0 | 55,000.0 | 1.01× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 57,825.5 | 56,978.0 | 1.01× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,049.0 | 9,892.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 25,950.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,200.0 | 24,750.0 | 1.02× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,450.0 | 9,280.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,750.0 | 24,300.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 16,100.0 | 1.02× faster |
| power | 1,024 elements | 17,568.5 | 17,246.0 | 1.02× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 5,300.0 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 14,900.0 | 1.02× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,550.0 | 7,400.0 | 1.02× faster |
| Array method: prod | 1,024 elements | 1,842.0 | 1,799.5 | 1.02× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 4,000.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 15,300.0 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,300.0 | 53,800.0 | 1.03× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,415.0 | 74,295.0 | 1.03× faster |
| log | 1,024 elements | 5,885.0 | 5,721.0 | 1.03× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 6,500.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,420.0 | 19,795.0 | 1.03× faster |
| isinf | 1,024 elements | 743.5 | 720.0 | 1.03× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,455.0 | 3,340.0 | 1.03× faster |
| pow | 1,024 elements | 17,550.0 | 16,938.5 | 1.04× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 5,400.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,200.0 | 20,400.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 102.0 | 98.1 | 1.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,850.0 | 3,700.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,100.0 | 19,300.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 17,500.0 | 1.05× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,700.0 | 15,000.0 | 1.05× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 6,400.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,100.0 | 12,500.0 | 1.05× faster |
| sinh | 1,024 elements | 9,068.0 | 8,622.5 | 1.05× faster |
| expm1 | 1,024 elements | 6,387.5 | 6,069.5 | 1.05× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,705.0 | 1,620.0 | 1.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 3,800.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,750.0 | 12,100.0 | 1.05× faster |
| log10 | 1,024 elements | 6,095.5 | 5,780.5 | 1.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,500.0 | 9,000.0 | 1.06× faster |
| Output reuse: less | 512 × 3, float64 | 950.0 | 900.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,400.0 | 8,900.0 | 1.06× faster |
| sin out | 512 elements | 3,020.0 | 2,850.0 | 1.06× faster |
| Output reuse: sin | 512 × 3, float64 | 5,005.0 | 4,720.0 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,000.0 | 17,900.0 | 1.06× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,610.0 | 1,510.0 | 1.07× faster |
| around.decimals | 1,024 elements | 4,150.5 | 3,892.0 | 1.07× faster |
| round.decimals | 1,024 elements | 4,168.5 | 3,906.5 | 1.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,900.0 | 14,900.0 | 1.07× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 623.5 | 584.0 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 8,800.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,800.0 | 17,600.0 | 1.07× faster |
| Output reuse: tan | 512 × 3, float64 | 6,625.0 | 6,190.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| integer equal | 1,024 elements, int64 | 745.9 | 695.5 | 1.07× faster |
| arctan2 | 1,024 elements | 13,855.0 | 12,914.0 | 1.07× faster |
| arccos | 1,024 elements | 6,683.1 | 6,219.2 | 1.07× faster |
| arctan | 1,024 elements | 6,297.5 | 5,859.0 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 5,300.0 | 1.08× faster |
| Output reuse: cos | 512 × 3, float64 | 4,695.0 | 4,360.0 | 1.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,900.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 19,100.0 | 1.08× faster |
| logical not | 1,024 elements | 1,209.4 | 1,119.5 | 1.08× faster |
| greater | 1,024 elements | 693.0 | 639.9 | 1.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 6,000.0 | 1.08× faster |
| log1p | 1,024 elements | 8,158.0 | 7,493.0 | 1.09× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 3,850.0 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,700.0 | 15,300.0 | 1.09× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 5,950.0 | 1.09× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,050.0 | 3,700.0 | 1.09× faster |
| isfinite | 1,024 elements | 769.5 | 701.5 | 1.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 81,615.0 | 74,330.0 | 1.10× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 583.5 | 530.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 19,600.0 | 17,800.0 | 1.10× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 655.0 | 593.0 | 1.10× faster |
| hypot | 1,024 elements | 5,103.2 | 4,612.4 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 275.8 | 249.0 | 1.11× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,665.0 | 74,595.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,104.5 | 82,115.5 | 1.11× faster |
| true divide | 1,024 elements | 993.4 | 894.1 | 1.11× faster |
| divide | 1,024 elements | 1,019.2 | 917.2 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 18,800.0 | 1.11× faster |
| bincount | 1,024 elements | 1,789.0 | 1,608.0 | 1.11× faster |
| ptp | 1,024 elements | 3,021.0 | 2,710.0 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 8,700.0 | 1.11× faster |
| tan | 1,024 elements | 6,312.3 | 5,660.3 | 1.12× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 850.0 | 1.12× faster |
| Column-major output: square | 16 × 8, float64, transposed | 599.5 | 536.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,600.0 | 20,200.0 | 1.12× faster |
| Array method: tolist | 3 elements | 139.0 | 124.2 | 1.12× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 22,850.0 | 20,400.0 | 1.12× faster |
| Output reuse: less equal | 512 × 3, float64 | 920.0 | 820.0 | 1.12× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 820.0 | 1.12× faster |
| integer divmod | 1,024 elements, int64 | 9,103.6 | 8,109.3 | 1.12× faster |
| exp | 1,024 elements | 5,905.0 | 5,251.5 | 1.12× faster |
| less | 1,024 elements | 706.2 | 627.4 | 1.13× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,700.0 | 9,500.0 | 1.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 3,900.0 | 1.13× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 10,310.5 | 9,131.5 | 1.13× faster |
| operator.divmod | 1,024 elements | 9,216.7 | 8,141.5 | 1.13× faster |
| Array method: tolist | 1,024 elements | 17,067.0 | 14,998.0 | 1.14× faster |
| Array method: transpose | 3 elements | 252.0 | 221.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,745.0 | 68,090.5 | 1.14× faster |
| cos | 1,024 elements | 4,313.9 | 3,777.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,650.0 | 19,800.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 19,200.0 | 1.15× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,740.0 | 10,240.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| integer not equal | 1,024 elements, int64 | 796.9 | 688.6 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 18,900.0 | 1.16× faster |
| integer less | 1,024 elements, int64 | 778.0 | 670.7 | 1.16× faster |
| integer greater | 1,024 elements, int64 | 780.5 | 672.4 | 1.16× faster |
| left shift | 1,024 elements | 1,571.9 | 1,349.6 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 8,400.0 | 1.17× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 628.0 | 538.0 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 3,500.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,408.5 | 60,084.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,151.0 | 47,729.0 | 1.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,100.0 | 19,600.0 | 1.18× faster |
| Output reuse: floor | 512 × 3, float64 | 830.0 | 700.0 | 1.19× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,860.0 | 4,930.0 | 1.19× faster |
| integer greater equal | 1,024 elements, int64 | 796.7 | 669.4 | 1.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,370.0 | 20,470.0 | 1.19× faster |
| integer less equal | 1,024 elements, int64 | 800.1 | 671.0 | 1.19× faster |
| sign | 1,024 elements | 1,554.9 | 1,299.4 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,100.0 | 7,600.0 | 1.20× faster |
| Array protocol: reversed | 3 int64 elements | 350.7 | 292.6 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 210.0 | 174.5 | 1.20× faster |
| amax | 1,024 elements | 1,557.0 | 1,285.2 | 1.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 3,700.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 219.3 | 179.7 | 1.22× faster |
| argmin | 1,024 elements | 1,464.0 | 1,198.0 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 4,500.0 | 1.22× faster |
| vecdot | 1,024 elements | 949.5 | 776.5 | 1.22× faster |
| sin | 1,024 elements | 4,301.3 | 3,515.8 | 1.22× faster |
| amin | 1,024 elements | 1,561.7 | 1,275.8 | 1.22× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,500.0 | 7,700.0 | 1.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,650.0 | 18,300.0 | 1.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,900.0 | 17,650.0 | 1.24× faster |
| less equal | 1,024 elements | 694.0 | 558.5 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,145.0 | 11,300.0 | 1.25× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 14,735.0 | 11,766.0 | 1.25× faster |
| greater equal | 1,024 elements | 709.9 | 566.8 | 1.25× faster |
| operator.left shift | 1,024 elements | 1,716.3 | 1,369.8 | 1.25× faster |
| random.uniform | 1,024 elements | 9,265.0 | 7,368.5 | 1.26× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 177.0 | 140.5 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,050.0 | 17,500.0 | 1.26× faster |
| floor divide | 1,024 elements | 14,536.0 | 11,517.5 | 1.26× faster |
| clip | 1,024 elements | 2,714.8 | 2,138.0 | 1.27× faster |
| sqrt | 1,024 elements | 1,170.2 | 921.5 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,400.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 4,000.0 | 1.27× faster |
| Array method: transpose | 1,024 elements | 257.0 | 201.5 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,415.0 | 11,280.0 | 1.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,850.0 | 17,850.0 | 1.28× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,200.0 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,100.0 | 17,200.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,600.0 | 18,350.0 | 1.29× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,480.0 | 1,150.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,500.0 | 17,450.0 | 1.29× faster |
| integer operator.less | 1,024 elements, int64 | 838.7 | 649.2 | 1.29× faster |
| integer operator.not equal | 1,024 elements, int64 | 840.5 | 650.1 | 1.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,400.0 | 1.29× faster |
| invert | 1,024 elements | 1,046.7 | 802.6 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,600.0 | 17,300.0 | 1.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,900.0 | 1.31× faster |
| bitwise not | 1,024 elements | 1,046.5 | 797.6 | 1.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 3,500.0 | 1.31× faster |
| bitwise invert | 1,024 elements | 1,052.8 | 800.4 | 1.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,800.0 | 1.32× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 3,700.0 | 1.32× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,470.0 | 1,110.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 4,000.0 | 1.32× faster |
| integer operator.equal | 1,024 elements, int64 | 889.0 | 669.4 | 1.33× faster |
| Output reuse: trunc | 512 × 3, float64 | 840.0 | 630.0 | 1.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,200.0 | 13,600.0 | 1.34× faster |
| prod | 1,024 elements | 2,572.5 | 1,921.0 | 1.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 500.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,650.0 | 7,200.0 | 1.34× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,490.0 | 1,110.0 | 1.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,500.0 | 13,750.0 | 1.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 4,300.0 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 600.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,700.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 7,400.0 | 1.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 3,400.0 | 1.35× faster |
| integer operator.greater equal | 1,024 elements, int64 | 876.0 | 646.3 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,900.0 | 7,300.0 | 1.36× faster |
| Array method: reshape | 3 elements | 219.5 | 161.4 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,400.0 | 4,700.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.0 | 7,400.0 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,550.0 | 2,600.0 | 1.37× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 576.0 | 419.5 | 1.37× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,240.0 | 1,630.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,500.0 | 6,900.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| right shift | 1,024 elements | 1,911.9 | 1,382.3 | 1.38× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,435.0 | 4,645.0 | 1.39× faster |
| integer operator.invert | 1,024 elements, int64 | 1,063.0 | 766.0 | 1.39× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 530.5 | 382.0 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,800.0 | 1.39× faster |
| integer operator.greater | 1,024 elements, int64 | 883.8 | 636.1 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,600.0 | 6,900.0 | 1.39× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,800.0 | 1.39× faster |
| integer operator.less equal | 1,024 elements, int64 | 897.3 | 642.0 | 1.40× faster |
| Column-major output: add | 128 × 256, int64, transposed | 19,175.5 | 13,699.5 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,500.0 | 1.40× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 43,753.5 | 31,251.0 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 8,082.9 | 5,766.1 | 1.40× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,209.5 | 3,000.5 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 3,200.0 | 1.41× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 2,550.0 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,130.0 | 800.0 | 1.41× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,705.0 | 4,745.0 | 1.41× faster |
| operator.floordiv | 1,024 elements | 8,142.8 | 5,751.4 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,390.0 | 4,510.0 | 1.42× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 561.0 | 395.5 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,800.0 | 1.42× faster |
| sqrt out | 512 elements | 810.0 | 570.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 3,300.0 | 1.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,100.0 | 12,700.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 512.5 | 357.5 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| iterable | 1,024 elements | 137.5 | 95.5 | 1.44× faster |
| Output reuse: isinf | 512 × 3, float64 | 720.0 | 500.0 | 1.44× faster |
| Output reuse: isfinite | 512 × 3, float64 | 720.0 | 500.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,600.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 3,600.0 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,800.0 | 1.44× faster |
| Column-major output: less | 16 × 8, float64, transposed | 516.0 | 357.0 | 1.45× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,830.0 | 1,950.0 | 1.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,100.0 | 1.45× faster |
| random.randint | 1,024 elements | 12,118.0 | 8,339.5 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 14,300.0 | 1.45× faster |
| shape | 1,024 elements | 254.0 | 174.5 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,700.0 | 13,500.0 | 1.46× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,903.5 | 1,303.0 | 1.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,600.0 | 14,100.0 | 1.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 4,100.0 | 1.46× faster |
| float64 | scalar 1,024 | 137.0 | 93.5 | 1.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 4,500.0 | 1.47× faster |
| float64 | scalar 3 | 136.5 | 93.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,100.0 | 13,650.0 | 1.47× faster |
| operator.right shift | 1,024 elements | 2,061.3 | 1,399.3 | 1.47× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 534.0 | 361.0 | 1.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,500.0 | 12,500.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,605.0 | 3,105.0 | 1.48× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,950.0 | 2,640.0 | 1.50× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 26,278.0 | 17,528.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,400.0 | 1.50× faster |
| random.seed | seed value | 1,435.5 | 956.0 | 1.50× faster |
| integer maximum | 1,024 elements, int64 | 865.9 | 575.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 4,500.0 | 1.51× faster |
| power | 3 elements | 471.6 | 311.9 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,850.0 | 3,200.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,900.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 4,250.0 | 1.53× faster |
| iterable | 3 elements | 139.0 | 90.5 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 390.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: divide | 512 × 3, float64 | 1,530.0 | 990.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,100.0 | 1.55× faster |
| subtract | 3 elements | 414.8 | 266.3 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 4,400.0 | 1.57× faster |
| pow | 3 elements | 478.4 | 304.7 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,200.0 | 1.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,200.0 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,200.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,500.0 | 12,800.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 330.0 | 1.61× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,350.0 | 840.0 | 1.61× faster |
| multiply | 3 elements | 414.4 | 257.0 | 1.61× faster |
| Array method: ravel | 3 elements | 151.9 | 94.2 | 1.61× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,296.5 | 804.0 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Array method: ravel | 1,024 elements | 151.9 | 93.9 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,900.0 | 2,400.0 | 1.62× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| add | 3 elements | 424.0 | 260.8 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,600.0 | 13,900.0 | 1.63× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,830.5 | 1,738.5 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,800.0 | 14,600.0 | 1.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,250.0 | 16,700.0 | 1.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,800.0 | 15,800.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,450.0 | 14,350.0 | 1.63× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 35,009.0 | 21,411.0 | 1.64× faster |
| remainder | 3 elements | 452.3 | 276.6 | 1.64× faster |
| copysign | 1,024 elements | 2,900.0 | 1,772.5 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,900.0 | 16,400.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,800.0 | 13,900.0 | 1.64× faster |
| mod | 3 elements | 453.6 | 275.8 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,530.0 | 930.0 | 1.65× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,090.0 | 3,700.0 | 1.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,300.0 | 15,950.0 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,200.0 | 12,250.0 | 1.65× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,804.5 | 3,516.5 | 1.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,800.0 | 2,300.0 | 1.65× faster |
| integer minimum | 1,024 elements, int64 | 879.4 | 531.8 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| Output reuse: power | 8 × 3, float64 | 1,060.0 | 640.0 | 1.66× faster |
| Output reuse: log1p | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,720.0 | 1,640.0 | 1.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,100.0 | 16,300.0 | 1.66× faster |
| bitwise xor | 1,024 elements | 1,142.4 | 687.1 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,000.0 | 11,400.0 | 1.67× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 900.0 | 1.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,600.0 | 15,950.0 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,250.0 | 13,900.0 | 1.67× faster |
| signbit | 1,024 elements | 943.5 | 564.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 820.0 | 490.0 | 1.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,950.0 | 16,100.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,100.0 | 11,400.0 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,210.0 | 15,625.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,150.0 | 13,200.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| bitwise and | 1,024 elements | 1,153.7 | 686.8 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 2,500.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,200.0 | 1.68× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,200.0 | 15,560.0 | 1.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,900.0 | 1.68× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,882.7 | 4,084.0 | 1.69× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,132.1 | 2,451.8 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,500.0 | 1.69× faster |
| unique | 1,024 elements | 13,576.0 | 8,002.8 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 850.0 | 500.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,000.0 | 4,700.0 | 1.70× faster |
| linalg.norm | 1,024 elements | 1,528.4 | 894.2 | 1.71× faster |
| Output reuse: round | 512 × 3, float64 | 1,660.0 | 970.0 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,050.0 | 11,700.0 | 1.71× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,850.0 | 15,650.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 2,500.0 | 1.72× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 920.0 | 530.0 | 1.74× faster |
| integer divide | 1,024 elements, int64 | 2,579.2 | 1,484.0 | 1.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 3,100.0 | 1.74× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| negative | 1,024 elements | 700.2 | 401.4 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,650.0 | 12,900.0 | 1.76× faster |
| integer true divide | 1,024 elements, int64 | 2,562.1 | 1,458.9 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,950.0 | 1.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,365.0 | 15,520.0 | 1.76× faster |
| empty | 3 elements | 187.0 | 106.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 2,800.0 | 1.77× faster |
| floor divide | 3 elements | 439.1 | 248.1 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,800.0 | 4,400.0 | 1.77× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 780.0 | 440.0 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 599.0 | 336.5 | 1.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 402.2 | 225.8 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 3,200.0 | 1.78× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 3,400.0 | 1.79× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| integer abs | 1,024 elements, int64 | 1,031.1 | 572.0 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 3,646.2 | 2,019.6 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,150.0 | 3,400.0 | 1.81× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 611.5 | 337.5 | 1.81× faster |
| divide | 3 elements | 416.7 | 229.8 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,130.0 | 7,235.0 | 1.81× faster |
| zeros | 1,024 elements | 330.2 | 181.9 | 1.82× faster |
| abs | 1,024 elements | 723.9 | 397.9 | 1.82× faster |
| fabs | 3 elements | 406.0 | 223.0 | 1.82× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 700.5 | 384.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,300.0 | 1.83× faster |
| Column-major output: add | 16 × 8, float64, transposed | 620.0 | 339.5 | 1.83× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 652.0 | 357.0 | 1.83× faster |
| absolute | 1,024 elements | 726.6 | 397.6 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,400.0 | 3,500.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,400.0 | 3,500.0 | 1.83× faster |
| trunc | 3 elements | 442.0 | 241.5 | 1.83× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,630.0 | 890.0 | 1.83× faster |
| interp.periodic | 1,024 elements | 50,088.0 | 27,336.5 | 1.83× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 770.0 | 420.0 | 1.83× faster |
| operator.xor | 1,024 elements | 1,225.0 | 667.6 | 1.83× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,244.5 | 678.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 5,500.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,850.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,600.0 | 2,500.0 | 1.84× faster |
| ndim | 3 elements | 219.0 | 119.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,950.0 | 5,400.0 | 1.84× faster |
| ndim | 1,024 elements | 219.5 | 119.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,800.0 | 2,600.0 | 1.85× faster |
| integer absolute | 1,024 elements, int64 | 1,053.8 | 570.8 | 1.85× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,230.5 | 666.0 | 1.85× faster |
| in-place right shift | 1,024 elements | 1,850.0 | 1,000.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,000.0 | 5,400.0 | 1.85× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.0 | 410.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,800.0 | 1.86× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,525.0 | 12,665.0 | 1.86× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,350.0 | 1,800.0 | 1.86× faster |
| nvarray | 3 elements | 207.6 | 111.5 | 1.86× faster |
| zeros | 3 elements | 202.4 | 108.6 | 1.86× faster |
| normalize | 1,024 elements | 3,082.6 | 1,652.8 | 1.87× faster |
| array equal | 1,024 elements | 2,153.0 | 1,153.5 | 1.87× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,100.0 | 5,400.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,800.0 | 3,100.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,100.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,340.0 | 7,105.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 3,300.0 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,685.0 | 1,427.7 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,400.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 3,400.0 | 1.88× faster |
| size | 3 elements | 258.0 | 137.0 | 1.88× faster |
| size | 1,024 elements | 258.0 | 137.0 | 1.88× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 265.0 | 1.89× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 674.5 | 357.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| true divide | 3 elements | 415.9 | 219.1 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| fmin | 3 elements | 475.0 | 249.0 | 1.91× faster |
| fmax | 3 elements | 487.5 | 255.5 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,350.0 | 1.91× faster |
| fromiter | 3 elements | 616.0 | 321.5 | 1.92× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,190.0 | 620.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 3,900.0 | 1.92× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,040.0 | 540.0 | 1.93× faster |
| Output reuse: negative | 512 × 3, float64 | 790.0 | 410.0 | 1.93× faster |
| empty like | 3 elements | 338.5 | 175.5 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| arcsinh | 3 elements | 465.0 | 240.0 | 1.94× faster |
| Output reuse: sin | 8 × 3, float64 | 485.0 | 250.0 | 1.94× faster |
| isscalar | 1,024 elements | 650.0 | 334.5 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 3,900.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,050.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,750.0 | 9,600.0 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 477.2 | 244.3 | 1.95× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 2D tile | 48 × 64, reps (2, 3) | 10,311.0 | 5,270.5 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 2,400.0 | 1.96× faster |
| 3D vector addition | pre-existing rows | 476.9 | 242.8 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,800.0 | 1.96× faster |
| mod | 1,024 elements | 14,593.0 | 7,419.1 | 1.97× faster |
| remainder | 1,024 elements | 14,615.0 | 7,420.7 | 1.97× faster |
| isscalar | 3 elements | 650.0 | 330.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,500.0 | 3,800.0 | 1.97× faster |
| 3D vector subtraction | pre-existing rows | 483.8 | 244.6 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 474.4 | 239.6 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,550.0 | 3,800.0 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,900.0 | 9,500.0 | 1.99× faster |
| bitwise or | 1,024 elements | 1,134.2 | 568.9 | 1.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 3,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,900.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 2,400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| where(condition): 1d | 8 elements | 420.0 | 210.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 420.0 | 2.00× faster |
| add | 1,024 elements | 792.3 | 395.3 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 482.2 | 240.2 | 2.01× faster |
| 2D vector addition | pre-existing rows | 480.8 | 239.1 | 2.01× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,650.0 | 2,300.0 | 2.02× faster |
| sinh | 3 elements | 452.0 | 223.5 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 5,740.0 | 2,834.7 | 2.02× faster |
| Arguments: fromiter count | 8 Python integers | 770.0 | 380.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,900.0 | 3,400.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 3,300.0 | 2.03× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,950.0 | 1,450.0 | 2.03× faster |
| log1p | 3 elements | 399.0 | 196.0 | 2.04× faster |
| nvarray | 1,024 elements | 355.0 | 174.1 | 2.04× faster |
| isnan | 3 elements | 388.5 | 190.5 | 2.04× faster |
| fmin.different | 3 elements | 428.5 | 210.0 | 2.04× faster |
| arctan | 3 elements | 439.5 | 215.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,000.0 | 8,800.0 | 2.05× faster |
| arcsin | 3 elements | 432.0 | 211.0 | 2.05× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| log10 | 3 elements | 426.0 | 208.0 | 2.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| multiply | 1,024 elements | 829.8 | 404.4 | 2.05× faster |
| expm1 | 3 elements | 429.5 | 209.0 | 2.06× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 900.0 | 2.06× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,850.0 | 900.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| logical xor | 3 elements | 424.5 | 206.1 | 2.06× faster |
| deg2rad | 3 elements | 388.8 | 188.6 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 3,100.0 | 2.06× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,121.2 | 542.9 | 2.07× faster |
| Output reuse: cos | 8 × 3, float64 | 475.0 | 230.0 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,650.0 | 9,000.0 | 2.07× faster |
| frombuffer.writable | 3 elements | 269.5 | 130.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,550.0 | 12,800.0 | 2.07× faster |
| radians | 3 elements | 390.4 | 188.1 | 2.08× faster |
| exp | 3 elements | 442.5 | 213.0 | 2.08× faster |
| log2 | 3 elements | 449.5 | 216.0 | 2.08× faster |
| integer multiply | 1,024 elements, int64 | 1,124.0 | 540.1 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| isinf | 3 elements | 402.5 | 193.0 | 2.09× faster |
| Output reuse: left shift | 8 × 3, int64 | 730.0 | 350.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 3,400.0 | 2.09× faster |
| empty | 1,024 elements | 239.2 | 114.5 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| square | 3 elements | 423.5 | 202.5 | 2.09× faster |
| array | 3 elements | 374.8 | 179.1 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,400.0 | 2,580.0 | 2.09× faster |
| integer add | 3 elements, int64 | 417.0 | 199.0 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 1,090.0 | 520.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 23,927.5 | 11,385.5 | 2.10× faster |
| Column-major output: add | 16 × 8, int64, transposed | 679.0 | 323.0 | 2.10× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 37,404.0 | 17,790.0 | 2.10× faster |
| integer subtract | 3 elements, int64 | 419.9 | 199.7 | 2.10× faster |
| subtract | 1,024 elements | 855.6 | 406.6 | 2.10× faster |
| signbit | 3 elements | 432.5 | 205.5 | 2.10× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,020.0 | 1,910.0 | 2.10× faster |
| log | 3 elements | 430.5 | 204.5 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,900.0 | 2.11× faster |
| isfinite | 3 elements | 446.5 | 212.0 | 2.11× faster |
| logical or | 3 elements | 421.2 | 199.4 | 2.11× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,430.0 | 1,150.0 | 2.11× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,775.0 | 2,730.0 | 2.12× faster |
| integer multiply | 3 elements, int64 | 423.4 | 199.8 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,350.0 | 12,400.0 | 2.12× faster |
| frombuffer.writable | 1,024 elements | 270.0 | 127.0 | 2.13× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 3,100.0 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 444.1 | 208.5 | 2.13× faster |
| integer mod | 3 elements, int64 | 438.7 | 205.9 | 2.13× faster |
| integer remainder | 3 elements, int64 | 436.7 | 204.5 | 2.14× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,070.0 | 500.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| Output reuse: floor | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| left shift | 3 elements | 412.3 | 191.9 | 2.15× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,123.1 | 522.7 | 2.15× faster |
| array equiv | 1,024 elements | 2,620.0 | 1,218.5 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,650.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,600.0 | 2,600.0 | 2.15× faster |
| bitwise and | 3 elements | 432.7 | 200.7 | 2.16× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 320.0 | 2.16× faster |
| sqrt out | 8 elements | 410.0 | 190.0 | 2.16× faster |
| bitwise xor | 3 elements | 422.7 | 195.6 | 2.16× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| right shift | 3 elements | 412.3 | 190.0 | 2.17× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,188.1 | 547.2 | 2.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.0 | 350.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 2,900.0 | 2.17× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,975.0 | 2,290.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,650.0 | 2,600.0 | 2.17× faster |
| degrees | 3 elements | 391.3 | 180.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,450.0 | 12,150.0 | 2.18× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,640.0 | 750.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,400.0 | 11,600.0 | 2.19× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,730.0 | 790.0 | 2.19× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,095.0 | 500.0 | 2.19× faster |
| Array method: flatten | 3 elements | 283.3 | 129.2 | 2.19× faster |
| Array method: copy | 3 elements | 282.6 | 128.7 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,150.0 | 2,800.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,970.0 | 1,350.0 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,300.0 | 12,400.0 | 2.20× faster |
| matmul | 1,024 elements | 1,067.1 | 483.9 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| dot | 1,024 elements | 806.7 | 363.8 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,200.0 | 11,800.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 900.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Array method: astype | 1,024 elements | 1,013.2 | 455.6 | 2.22× faster |
| rad2deg | 3 elements | 400.9 | 180.2 | 2.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| arctan2 | 3 elements | 463.8 | 207.8 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,800.0 | 11,500.0 | 2.24× faster |
| integer pow | 3 elements, int64 | 418.9 | 186.6 | 2.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,100.0 | 11,600.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: signbit | 8 × 3, float64 | 405.0 | 180.0 | 2.25× faster |
| integer power | 3 elements, int64 | 419.3 | 186.1 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 230.0 | 2.26× faster |
| cumprod | 1,024 elements | 5,056.9 | 2,236.7 | 2.26× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 3,000.0 | 2.27× faster |
| bitwise or | 3 elements | 445.6 | 196.4 | 2.27× faster |
| integer not equal | 3 elements, int64 | 426.6 | 187.7 | 2.27× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 3D vector component-wise division | pre-existing rows | 474.1 | 206.7 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 650.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 650.0 | 2.31× faster |
| linspace: dtype=int64 | 512 samples | 7,895.0 | 3,420.0 | 2.31× faster |
| integer less equal | 3 elements, int64 | 421.5 | 182.3 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| square | 1,024 elements | 772.5 | 333.5 | 2.32× faster |
| integer greater equal | 3 elements, int64 | 423.7 | 182.8 | 2.32× faster |
| integer negative | 1,024 elements, int64 | 662.5 | 285.6 | 2.32× faster |
| integer greater | 3 elements, int64 | 424.3 | 182.8 | 2.32× faster |
| integer equal | 3 elements, int64 | 427.5 | 183.8 | 2.33× faster |
| not equal | 3 elements | 441.5 | 189.3 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: remainder | 8 × 3, float64 | 980.0 | 420.0 | 2.33× faster |
| integer less | 3 elements, int64 | 426.7 | 182.8 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,100.0 | 2,600.0 | 2.35× faster |
| 2D vector component-wise division | pre-existing rows | 473.0 | 201.3 | 2.35× faster |
| floor | 3 elements | 399.1 | 169.8 | 2.35× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,705.0 | 2,000.0 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 850.0 | 2.35× faster |
| Array method: astype | 3 elements | 379.4 | 161.2 | 2.35× faster |
| Output reuse: minimum | 8 × 3, float64 | 695.0 | 295.0 | 2.36× faster |
| integer pow | 1,024 elements, int64 | 2,160.5 | 916.6 | 2.36× faster |
| integer power | 1,024 elements, int64 | 2,166.7 | 915.9 | 2.37× faster |
| frombuffer | 3 elements | 277.0 | 117.0 | 2.37× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| frombuffer | 1,024 elements | 280.5 | 118.0 | 2.38× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 210.0 | 2.38× faster |
| less | 3 elements | 429.0 | 180.1 | 2.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,200.0 | 2,600.0 | 2.38× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,547.0 | 647.0 | 2.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 2,300.0 | 2.39× faster |
| logical and | 3 elements | 421.1 | 176.0 | 2.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| greater equal | 3 elements | 431.0 | 180.0 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,850.0 | 1,600.0 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| less equal | 3 elements | 432.3 | 179.2 | 2.41× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,280.0 | 530.0 | 2.42× faster |
| equal | 3 elements | 443.9 | 183.8 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,350.0 | 1,800.0 | 2.42× faster |
| greater | 3 elements | 432.1 | 178.7 | 2.42× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,435.0 | 590.0 | 2.43× faster |
| column stack | 1,024 elements | 3,474.0 | 1,428.0 | 2.43× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,053.5 | 4,126.0 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,950.0 | 800.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| Arguments: astype dtype | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| hypot | 3 elements | 429.7 | 175.3 | 2.45× faster |
| shape | 3 elements | 253.5 | 103.0 | 2.46× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 650.0 | 2.46× faster |
| rint | 3 elements | 413.0 | 167.5 | 2.47× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| copysign | 3 elements | 444.5 | 179.5 | 2.48× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,609.5 | 647.5 | 2.49× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,020.0 | 410.0 | 2.49× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 424.5 | 170.5 | 2.49× faster |
| operator.divmod | 3 elements | 1,169.0 | 469.4 | 2.49× faster |
| integer maximum | 3 elements, int64 | 426.5 | 171.2 | 2.49× faster |
| around.decimals | 3 elements | 2,631.0 | 1,054.0 | 2.50× faster |
| integer divmod | 3 elements, int64 | 1,089.2 | 435.8 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| where(condition): 1d | 512 elements | 2,030.0 | 810.0 | 2.51× faster |
| Arguments: searchsorted right | 512 elements | 1,080.0 | 430.0 | 2.51× faster |
| integer operator.power | 1,024 elements, int64 | 2,268.4 | 903.1 | 2.51× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 963.0 | 381.5 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,700.0 | 2.53× faster |
| ceil | 3 elements | 411.3 | 162.6 | 2.53× faster |
| linspace: dtype=float64 | 512 samples | 6,300.0 | 2,490.0 | 2.53× faster |
| where(condition): 2d | 8 × 2 | 810.0 | 320.0 | 2.53× faster |
| concatenate | 3 elements | 766.0 | 302.5 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 750.0 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| integer operator.remainder | 3 elements, int64 | 481.9 | 190.2 | 2.53× faster |
| operator.matmul | 1,024 elements | 1,184.0 | 467.0 | 2.54× faster |
| squared length | 1,024 elements | 912.4 | 358.6 | 2.54× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,700.0 | 2.56× faster |
| bitwise invert | 3 elements | 394.6 | 154.3 | 2.56× faster |
| operator.floordiv | 3 elements | 493.4 | 192.8 | 2.56× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,282.0 | 1,281.0 | 2.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,130.0 | 440.0 | 2.57× faster |
| bitwise not | 3 elements | 395.4 | 153.8 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| Array method: flatten | 1,024 elements | 517.8 | 201.2 | 2.57× faster |
| invert | 3 elements | 394.6 | 153.2 | 2.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,250.0 | 2.58× faster |
| rollaxis | 16 × 64 | 767.5 | 297.5 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,450.0 | 2,500.0 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 46,595.0 | 18,025.5 | 2.58× faster |
| transpose | 1 × 3 | 428.0 | 165.0 | 2.59× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,316.0 | 506.5 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,130.0 | 434.0 | 2.60× faster |
| inner | 1,024 elements | 1,073.0 | 412.0 | 2.60× faster |
| operator.right shift | 3 elements | 464.4 | 178.2 | 2.61× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,620.0 | 620.0 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 6,585.0 | 2,520.0 | 2.61× faster |
| integer operator.multiply | 3 elements, int64 | 464.5 | 177.6 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,850.0 | 3,000.0 | 2.62× faster |
| unravel index | 3 elements | 874.0 | 333.5 | 2.62× faster |
| nanmin | 1,024 elements, finite/NaN | 3,352.0 | 1,278.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| arccos | 3 elements | 406.1 | 154.6 | 2.63× faster |
| Array method: copy | 1,024 elements | 526.8 | 200.4 | 2.63× faster |
| Arguments: interp period | 512 elements | 20,975.0 | 7,975.0 | 2.63× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,920.0 | 1,490.0 | 2.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,900.0 | 3,000.0 | 2.63× faster |
| operator.left shift | 3 elements | 473.4 | 179.6 | 2.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.0 | 550.0 | 2.64× faster |
| integer operator.subtract | 3 elements, int64 | 471.0 | 178.5 | 2.64× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,810.0 | 1,440.0 | 2.65× faster |
| sin | 3 elements | 393.0 | 148.5 | 2.65× faster |
| integer operator.add | 3 elements, int64 | 468.8 | 177.0 | 2.65× faster |
| atleast 1d | 3 elements | 301.0 | 113.5 | 2.65× faster |
| maximum | 3 elements | 436.2 | 164.2 | 2.66× faster |
| operator.xor | 3 elements | 471.4 | 177.2 | 2.66× faster |
| concatenate | 1,024 elements | 1,316.0 | 494.0 | 2.66× faster |
| logical not | 3 elements | 400.4 | 150.3 | 2.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 450.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| Arguments: tobytes order | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| minimum | 3 elements | 439.1 | 164.6 | 2.67× faster |
| atleast 1d | 1,024 elements | 301.5 | 113.0 | 2.67× faster |
| tan | 3 elements | 384.3 | 144.0 | 2.67× faster |
| integer operator.negative | 1,024 elements, int64 | 717.0 | 268.6 | 2.67× faster |
| reshape | 3 elements | 788.5 | 294.5 | 2.68× faster |
| integer operator.power | 3 elements, int64 | 460.4 | 171.9 | 2.68× faster |
| result type | 1,024 elements | 221.8 | 82.8 | 2.68× faster |
| integer minimum | 3 elements, int64 | 426.5 | 159.1 | 2.68× faster |
| result type | 3 elements | 221.9 | 82.7 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,900.0 | 2.68× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 160.0 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,100.0 | 3,000.0 | 2.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| sign | 3 elements | 397.9 | 146.5 | 2.72× faster |
| round.decimals | 3 elements | 2,700.5 | 994.0 | 2.72× faster |
| squared distance | 1,024 elements | 1,911.4 | 702.9 | 2.72× faster |
| count nonzero | 3 elements | 311.5 | 114.5 | 2.72× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,090.0 | 400.0 | 2.72× faster |
| interp.unordered | 1,024 elements | 38,240.0 | 14,017.0 | 2.73× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 655.0 | 240.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,300.0 | 2.73× faster |
| integer operator.bitwise and | 3 elements, int64 | 482.1 | 176.5 | 2.73× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| atleast 2d | 3 elements | 555.0 | 203.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| cos | 3 elements | 398.0 | 145.4 | 2.74× faster |
| squeeze | 1 × 16 × 64 | 424.5 | 155.0 | 2.74× faster |
| diagonal | 1 × 3 | 755.5 | 275.5 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,750.0 | 2.74× faster |
| flip | 1,024 elements | 718.5 | 261.5 | 2.75× faster |
| atleast 2d | 1,024 elements | 556.5 | 202.5 | 2.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| diagonal | 32 × 32 | 759.0 | 275.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 1,850.0 | 2.76× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,396.2 | 505.9 | 2.76× faster |
| transpose | 16 × 64 | 479.0 | 173.5 | 2.76× faster |
| integer absolute | 3 elements, int64 | 394.8 | 142.4 | 2.77× faster |
| Arguments: bincount weights | 8 elements | 610.0 | 220.0 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| integer operator.bitwise or | 3 elements, int64 | 489.5 | 175.0 | 2.80× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| integer abs | 3 elements, int64 | 397.3 | 141.8 | 2.80× faster |
| positive | 3 elements | 395.7 | 140.2 | 2.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,600.0 | 4,100.0 | 2.83× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,700.5 | 601.0 | 2.83× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,640.0 | 930.0 | 2.84× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 250.0 | 2.84× faster |
| integer subtract | 1,024 elements, int64 | 1,121.3 | 394.7 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| nonzero | 3 elements | 580.5 | 204.0 | 2.85× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,217.0 | 427.0 | 2.85× faster |
| bincount | 3 elements | 487.0 | 170.5 | 2.86× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 350.0 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 466.0 | 163.1 | 2.86× faster |
| integer positive | 3 elements, int64 | 388.6 | 136.0 | 2.86× faster |
| integer negative | 3 elements, int64 | 419.4 | 146.7 | 2.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,150.0 | 1,800.0 | 2.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| where | 1,024 elements | 2,190.8 | 763.7 | 2.87× faster |
| integer add | 1,024 elements, int64 | 1,105.0 | 383.4 | 2.88× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,310.0 | 800.0 | 2.89× faster |
| negative | 3 elements | 407.8 | 141.1 | 2.89× faster |
| abs | 3 elements | 414.1 | 143.0 | 2.90× faster |
| count nonzero | 1,024 elements | 1,060.0 | 366.0 | 2.90× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,450.0 | 2.90× faster |
| sqrt | 3 elements | 390.8 | 134.8 | 2.90× faster |
| absolute | 3 elements | 407.0 | 140.0 | 2.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| copy | 3 elements | 917.0 | 315.0 | 2.91× faster |
| integer operator.greater | 3 elements, int64 | 472.7 | 162.2 | 2.91× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,130.0 | 730.0 | 2.92× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,585.0 | 14,590.0 | 2.92× faster |
| linspace: retstep=True | 512 samples | 5,950.0 | 2,035.0 | 2.92× faster |
| integer operator.not equal | 3 elements, int64 | 470.5 | 160.7 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| integer operator.greater equal | 3 elements, int64 | 473.0 | 160.9 | 2.94× faster |
| linspace: dtype=bool | 512 samples | 7,465.0 | 2,535.0 | 2.94× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,120.0 | 380.0 | 2.95× faster |
| integer operator.less equal | 3 elements, int64 | 474.6 | 161.0 | 2.95× faster |
| flip | 3 elements | 495.5 | 168.0 | 2.95× faster |
| integer operator.equal | 3 elements, int64 | 486.7 | 165.0 | 2.95× faster |
| 2D vector absolute value | pre-existing rows | 411.5 | 139.5 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 2,000.0 | 2.95× faster |
| 3D vector absolute value | pre-existing rows | 414.3 | 140.1 | 2.96× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,550.0 | 2.97× faster |
| Output reuse: invert | 512 × 3, int64 | 1,220.0 | 410.0 | 2.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,500.0 | 4,200.0 | 2.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,550.0 | 4,200.0 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,900.0 | 4,300.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,140.0 | 380.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,050.0 | 4,300.0 | 3.03× faster |
| empty like | 1,024 elements | 512.0 | 168.5 | 3.04× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 220.0 | 3.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 881.5 | 289.3 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| integer operator.invert | 3 elements, int64 | 414.8 | 135.3 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 4,500.0 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 4,500.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| Output reuse: add | 8 × 3, float64 | 675.0 | 220.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 4,100.0 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 860.5 | 279.5 | 3.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,950.0 | 4,200.0 | 3.08× faster |
| Arguments: fromiter count | 512 Python integers | 8,965.0 | 2,905.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 4,500.0 | 3.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| Output reuse: subtract | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,700.0 | 4,100.0 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,585.0 | 3,090.0 | 3.10× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 8,718.5 | 2,807.0 | 3.11× faster |
| Output reuse: copysign | 8 × 3, float64 | 730.0 | 235.0 | 3.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.0 | 1,300.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,000.0 | 320.0 | 3.12× faster |
| arange | 3 elements | 429.2 | 137.1 | 3.13× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,210.0 | 2,295.0 | 3.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| Output reuse: clip | 8 × 3, float64 | 2,110.0 | 670.0 | 3.15× faster |
| frombuffer.offset | 1,024 elements | 568.0 | 180.0 | 3.16× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,010.0 | 320.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 778.0 | 246.0 | 3.16× faster |
| integer operator.add | 1,024 elements, int64 | 1,139.3 | 360.2 | 3.16× faster |
| diag | 32 elements | 1,515.5 | 479.0 | 3.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 4,450.0 | 3.17× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 934.0 | 294.5 | 3.17× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,190.0 | 690.0 | 3.17× faster |
| moveaxis | 1 × 3 | 4,167.0 | 1,310.5 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,050.0 | 1,900.0 | 3.18× faster |
| diag | 3 elements | 1,080.5 | 339.0 | 3.19× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 380.0 | 119.0 | 3.19× faster |
| integer operator.negative | 3 elements, int64 | 421.9 | 132.0 | 3.20× faster |
| Array method: prod | 3 elements | 737.5 | 230.5 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| array equal | 3 elements | 1,440.5 | 449.5 | 3.20× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| fliplr | 3 elements | 428.0 | 133.0 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 4,650.0 | 3.23× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 82,675.0 | 25,616.5 | 3.23× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,470.0 | 765.0 | 3.23× faster |
| Array method: all | 1,024 elements | 2,535.1 | 785.1 | 3.23× faster |
| sort | 3 elements, non-monotonic | 957.5 | 296.5 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,300.0 | 3,800.0 | 3.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| Output reuse: amin | 512 × 3, float64 | 15,900.0 | 4,910.0 | 3.24× faster |
| unique: return counts | 512 elements | 13,825.0 | 4,255.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,300.0 | 3.26× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,210.0 | 2,210.0 | 3.26× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,209.1 | 370.5 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,500.0 | 3.27× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,740.0 | 2,060.0 | 3.27× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 842.5 | 257.5 | 3.27× faster |
| fromiter | 1,024 elements | 17,757.0 | 5,426.5 | 3.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| array equiv | 3 elements | 1,899.5 | 576.0 | 3.30× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 902.0 | 273.0 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| frombuffer.offset | 3 elements | 595.5 | 180.0 | 3.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 4,000.0 | 3.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,600.0 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,170.0 | 650.0 | 3.34× faster |
| column stack | 3 elements | 2,233.5 | 669.0 | 3.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.0 | 4,400.0 | 3.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,350.0 | 1,900.0 | 3.34× faster |
| squeeze | 1 × 3 | 388.0 | 116.0 | 3.34× faster |
| bool | scalar 1,024 | 289.5 | 86.5 | 3.35× faster |
| Array method: min | 3 elements | 676.6 | 202.1 | 3.35× faster |
| Output reuse: sum | 512 × 3, float64 | 7,285.0 | 2,175.0 | 3.35× faster |
| 3D vector unary plus | pre-existing rows | 427.1 | 127.5 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,850.0 | 3.35× faster |
| random.rand | 3 elements | 675.5 | 201.5 | 3.35× faster |
| linspace: endpoint=False | 512 samples | 5,230.0 | 1,560.0 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,100.0 | 3,900.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,100.0 | 3,600.0 | 3.36× faster |
| bool | scalar 3 | 287.5 | 85.5 | 3.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,400.0 | 3.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,200.0 | 3.36× faster |
| vstack | 1,024 elements | 3,226.0 | 956.5 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 400.0 | 3.38× faster |
| vstack | 3 elements | 2,432.0 | 720.5 | 3.38× faster |
| integer operator.positive | 3 elements, int64 | 419.5 | 124.2 | 3.38× faster |
| take | 1,024 elements | 4,543.0 | 1,345.0 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,850.0 | 4,100.0 | 3.38× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,410.0 | 710.0 | 3.39× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,250.0 | 1,250.0 | 3.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,900.0 | 3.41× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,780.0 | 520.0 | 3.42× faster |
| Array method: max | 3 elements | 687.0 | 200.5 | 3.43× faster |
| 2D vector unary plus | pre-existing rows | 436.2 | 127.2 | 3.43× faster |
| reshape | 1,024 elements | 1,882.0 | 548.5 | 3.43× faster |
| Arguments: index range | 8 × 3, float64 | 2,300.0 | 670.0 | 3.43× faster |
| integer operator.absolute | 3 elements, int64 | 424.2 | 123.2 | 3.44× faster |
| Array method: sum | 1,024 elements | 968.1 | 280.2 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 3,700.0 | 3.46× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,300.0 | 3.46× faster |
| Output reuse: positive | 512 × 3, float64 | 970.0 | 280.0 | 3.46× faster |
| diff | 3 elements | 2,174.5 | 625.0 | 3.48× faster |
| Output reuse: greater equal | 8 × 3, float64 | 680.0 | 195.0 | 3.49× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,001.0 | 9,456.6 | 3.49× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 943.7 | 270.3 | 3.49× faster |
| Arguments: index range | 512 × 3, float64 | 29,505.0 | 8,450.0 | 3.49× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,600.0 | 3,600.0 | 3.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| eye | 32 × 32 | 1,691.0 | 481.0 | 3.52× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,400.0 | 7,500.0 | 3.52× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,270.0 | 360.0 | 3.53× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 62,574.5 | 17,731.5 | 3.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,725.0 | 770.0 | 3.54× faster |
| ix  | 1,024 elements | 2,124.3 | 599.0 | 3.55× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,100.0 | 5,100.0 | 3.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| ravel multi index | 3 elements | 1,099.5 | 308.5 | 3.56× faster |
| Array protocol: iter | 1,024 int64 elements | 32,906.0 | 9,231.5 | 3.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 10,700.0 | 3,000.0 | 3.57× faster |
| trace | 32 × 32 | 1,179.5 | 330.5 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,500.0 | 3,500.0 | 3.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,300.0 | 4,000.0 | 3.57× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,900.0 | 4,700.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,400.0 | 4,000.0 | 3.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector negation | pre-existing rows | 441.4 | 122.4 | 3.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,300.0 | 3.62× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,750.0 | 760.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,300.0 | 3,950.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,500.0 | 4,000.0 | 3.62× faster |
| isclose | 1,024 elements | 21,958.0 | 6,055.5 | 3.63× faster |
| distance | 1,024 elements | 2,649.2 | 729.5 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 969.1 | 266.8 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,350.0 | 3,400.0 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,018.6 | 279.9 | 3.64× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,007.8 | 276.9 | 3.64× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,850.0 | 1,880.0 | 3.64× faster |
| 2D vector negation | pre-existing rows | 444.8 | 121.7 | 3.65× faster |
| Arguments: searchsorted right | 8 elements | 1,060.0 | 290.0 | 3.66× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,515.0 | 960.0 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,010.2 | 275.9 | 3.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,100.0 | 3,570.0 | 3.67× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,690.0 | 460.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,011.8 | 275.0 | 3.68× faster |
| divmod | 3 elements | 1,178.1 | 319.8 | 3.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,800.0 | 1,300.0 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,017.8 | 275.5 | 3.69× faster |
| arange | 1,024 elements | 771.0 | 207.9 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| cumsum | 1,024 elements | 3,974.5 | 1,070.0 | 3.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,024.2 | 275.5 | 3.72× faster |
| trace | 1 × 3 | 1,268.5 | 341.0 | 3.72× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,720.0 | 730.0 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,013.8 | 271.7 | 3.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,029.9 | 275.3 | 3.74× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,160.0 | 310.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,500.0 | 2,000.0 | 3.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: amax | 512 × 3, float64 | 16,010.0 | 4,260.0 | 3.76× faster |
| allclose | 1,024 elements | 25,011.0 | 6,649.0 | 3.76× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,048.6 | 278.6 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,055.0 | 280.3 | 3.76× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,050.7 | 279.0 | 3.77× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,100.0 | 4,000.0 | 3.77× faster |
| Array method: any | 3 elements | 1,435.0 | 380.0 | 3.78× faster |
| eye | 2 × 2 | 1,416.5 | 375.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 450.0 | 3.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,750.0 | 6,800.0 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,060.1 | 279.9 | 3.79× faster |
| Output reuse: greater | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,680.0 | 970.0 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,061.4 | 279.5 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,250.0 | 855.0 | 3.80× faster |
| int64 | scalar 3 | 325.0 | 85.5 | 3.80× faster |
| broadcast arrays | 1,024 elements | 1,432.0 | 376.5 | 3.80× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,940.0 | 510.0 | 3.80× faster |
| broadcast arrays | 3 elements | 1,425.5 | 374.5 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,065.1 | 279.6 | 3.81× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| unique: return index | 512 elements | 16,405.0 | 4,300.0 | 3.82× faster |
| int64 | scalar 1,024 | 322.5 | 84.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,850.0 | 3,100.0 | 3.82× faster |
| intp | scalar 1,024 | 327.0 | 85.5 | 3.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,250.0 | 1,890.0 | 3.84× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 185.0 | 3.84× faster |
| ix  | 3 elements | 2,095.8 | 544.5 | 3.85× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 68,930.5 | 17,903.0 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,550.0 | 1,700.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,421.5 | 884.0 | 3.87× faster |
| intp | scalar 3 | 329.0 | 85.0 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 1,600.0 | 3.88× faster |
| diff | 1,024 elements | 2,722.0 | 701.5 | 3.88× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,445.0 | 630.0 | 3.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,500.0 | 4,250.0 | 3.88× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 180.0 | 3.89× faster |
| Output reuse: not equal | 8 × 3, float64 | 700.0 | 180.0 | 3.89× faster |
| broadcast to | 1,024 elements | 3,240.5 | 829.0 | 3.91× faster |
| expand dims | 3 elements | 1,719.5 | 439.5 | 3.91× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,735.0 | 1,210.0 | 3.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,300.0 | 3.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| Array protocol: iter | 3 int64 elements | 616.2 | 156.8 | 3.93× faster |
| stack | 1,024 elements | 3,211.2 | 815.6 | 3.94× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,600.0 | 3.94× faster |
| Output reuse: stack | 8 × 3, float64 | 2,680.0 | 680.0 | 3.94× faster |
| degrees | 1,024 elements | 2,080.7 | 525.7 | 3.96× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 2,002.5 | 504.0 | 3.97× faster |
| rad2deg | 1,024 elements | 2,067.3 | 519.2 | 3.98× faster |
| positive | 1,024 elements | 830.2 | 208.5 | 3.98× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,170.0 | 795.0 | 3.99× faster |
| Array protocol: contains | 1,024 int64 elements | 2,241.8 | 560.7 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,000.0 | 3,000.0 | 4.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: take clip | 8 × 3, float64 | 1,200.0 | 300.0 | 4.00× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,280.0 | 320.0 | 4.00× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,320.0 | 330.0 | 4.00× faster |
| rollaxis | 1 × 3 | 786.0 | 195.5 | 4.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,640.0 | 1,150.0 | 4.03× faster |
| determinant | 32 × 32 | 10,753.0 | 2,665.0 | 4.03× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,369.0 | 338.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,380.0 | 340.0 | 4.06× faster |
| cross | 1,024 × 3 | 25,718.0 | 6,302.1 | 4.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,300.0 | 4.12× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 65,702.0 | 15,917.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,500.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,450.0 | 4.14× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,858.0 | 448.5 | 4.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,050.0 | 1,700.0 | 4.15× faster |
| linalg.det | 32 × 32 | 11,060.0 | 2,660.3 | 4.16× faster |
| flatnonzero | 3 elements | 1,206.5 | 290.0 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,710.0 | 1,130.0 | 4.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 776.6 | 185.6 | 4.18× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,730.0 | 890.0 | 4.19× faster |
| copy | 1,024 elements | 1,671.0 | 398.5 | 4.19× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,500.0 | 4.20× faster |
| all | 1,024 elements | 2,983.7 | 709.8 | 4.20× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 769.3 | 183.0 | 4.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,605.0 | 855.0 | 4.22× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 10,119.5 | 2,395.0 | 4.23× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 784.0 | 185.2 | 4.23× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,100.0 | 5,900.0 | 4.25× faster |
| 2D vector addition | existing row, tuple as left operand | 781.5 | 183.6 | 4.26× faster |
| 2D vector addition | existing row, tuple as right operand | 784.6 | 184.1 | 4.26× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as left operand | 791.0 | 185.2 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as right operand | 799.6 | 187.1 | 4.27× faster |
| identity | 2 × 2 | 1,729.5 | 404.5 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 3D vector subtraction | existing row, tuple as right operand | 820.0 | 191.2 | 4.29× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 730.0 | 170.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,450.0 | 1,500.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| full | 3 elements | 859.5 | 199.5 | 4.31× faster |
| meshgrid | two 32-element vectors | 12,968.0 | 3,005.0 | 4.32× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,940.0 | 1,140.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 809.5 | 186.8 | 4.33× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 771.5 | 177.4 | 4.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 823.6 | 189.3 | 4.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 823.7 | 189.2 | 4.35× faster |
| isneginf | 1,024 elements | 2,604.0 | 598.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,100.0 | 1,400.0 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,790.0 | 410.0 | 4.37× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,600.0 | 5,400.0 | 4.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,200.0 | 4.38× faster |
| Output reuse: mean | 512 × 3, float64 | 10,150.0 | 2,320.0 | 4.38× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,840.0 | 420.0 | 4.38× faster |
| 3D vector addition | existing row, tuple as right operand | 818.7 | 186.8 | 4.38× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,200.0 | 730.0 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as left operand | 839.8 | 190.8 | 4.40× faster |
| where | 3 elements | 930.5 | 211.4 | 4.40× faster |
| full like | 3 elements | 1,147.0 | 260.5 | 4.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,400.0 | 540.0 | 4.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,825.0 | 410.0 | 4.45× faster |
| integer true divide | 3 elements, int64 | 988.3 | 221.3 | 4.47× faster |
| identity | 32 × 32 | 2,315.5 | 518.0 | 4.47× faster |
| integer positive | 1,024 elements, int64 | 910.1 | 203.4 | 4.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,250.0 | 4.48× faster |
| expand dims | 1,024 elements | 1,570.0 | 350.0 | 4.49× faster |
| fliplr | 1,024 elements | 725.0 | 161.5 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| in-place bitwise xor | 3 elements | 900.0 | 200.0 | 4.50× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,890.0 | 420.0 | 4.50× faster |
| 3D vector addition | existing row, tuple as left operand | 820.2 | 182.2 | 4.50× faster |
| integer divide | 3 elements, int64 | 996.9 | 221.4 | 4.50× faster |
| Output reuse: radians | 512 × 3, float64 | 2,680.0 | 590.0 | 4.54× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,775.0 | 1,705.0 | 4.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,460.0 | 320.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,420.0 | 310.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,040.0 | 2,190.0 | 4.58× faster |
| outer | 1,024 elements | 16,874.5 | 3,675.0 | 4.59× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,334.0 | 726.0 | 4.59× faster |
| interp.unordered | 3 elements | 1,030.0 | 223.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,550.0 | 1,200.0 | 4.62× faster |
| Output reuse: var | 512 × 3, float64 | 28,055.0 | 6,060.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,135.0 | 1,750.0 | 4.65× faster |
| take | 3 elements | 1,040.5 | 223.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 852.2 | 182.6 | 4.67× faster |
| stack | 3 elements | 2,432.8 | 520.7 | 4.67× faster |
| flatnonzero | 1,024 elements | 5,076.0 | 1,086.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| interp | 3 elements | 1,036.5 | 219.5 | 4.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,645.0 | 770.0 | 4.73× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,470.0 | 310.0 | 4.74× faster |
| moveaxis | 16 × 64 | 3,776.0 | 796.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| broadcast shapes | 3 elements | 1,497.0 | 312.0 | 4.80× faster |
| Array method: mean | 1,024 elements | 2,650.5 | 552.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,250.0 | 1,300.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,230.0 | 670.0 | 4.82× faster |
| Output reuse: std | 512 × 3, float64 | 29,250.0 | 6,055.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| matmul | 3 elements | 935.3 | 193.1 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| full like | 1,024 elements | 1,496.5 | 308.0 | 4.86× faster |
| nanmax | 1,024 elements, finite/NaN | 4,540.5 | 932.0 | 4.87× faster |
| Arguments: var correction | 512 × 3, float64 | 28,580.0 | 5,865.0 | 4.87× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,950.0 | 400.0 | 4.88× faster |
| full | 1,024 elements | 1,171.5 | 240.0 | 4.88× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,839.0 | 784.0 | 4.90× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,235.0 | 5,955.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,675.0 | 1,960.0 | 4.94× faster |
| vecdot | 3 elements | 832.0 | 168.5 | 4.94× faster |
| repeat | 3 elements | 1,124.0 | 227.5 | 4.94× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,515.0 | 710.0 | 4.95× faster |
| integer operator.positive | 1,024 elements, int64 | 949.7 | 191.7 | 4.95× faster |
| Arguments: unique equal nan | 512 elements | 13,840.0 | 2,790.0 | 4.96× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,420.0 | 685.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| searchsorted | 3 elements | 1,101.0 | 220.0 | 5.00× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,900.0 | 5,970.0 | 5.01× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,590.0 | 1,910.0 | 5.02× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,630.0 | 5,890.0 | 5.03× faster |
| Arguments: std correction | 512 × 3, float64 | 29,235.0 | 5,800.0 | 5.04× faster |
| broadcast shapes | 1,024 elements | 1,579.5 | 313.0 | 5.05× faster |
| nonzero | 1,024 elements | 4,915.5 | 973.5 | 5.05× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,975.0 | 5,735.0 | 5.05× faster |
| broadcast to | 3 elements | 3,495.0 | 691.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| argmax | 3 elements | 1,122.5 | 218.5 | 5.14× faster |
| hstack | 1,024 elements | 2,313.3 | 448.9 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| meshgrid | two 3-element vectors | 11,601.0 | 2,235.5 | 5.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,070.0 | 5,600.0 | 5.19× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Array protocol: repr | 1,024 int64 elements | 33,185.5 | 6,369.7 | 5.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,090.0 | 590.0 | 5.24× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 210.0 | 5.24× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,050.0 | 200.0 | 5.25× faster |
| fabs | 1,024 elements | 2,580.5 | 486.0 | 5.31× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,500.0 | 470.0 | 5.32× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,106.5 | 771.5 | 5.32× faster |
| argmin | 3 elements | 1,150.0 | 216.0 | 5.32× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| isposinf | 1,024 elements | 3,190.5 | 596.5 | 5.35× faster |
| integer operator.matmul | 3 elements, int64 | 913.2 | 170.6 | 5.35× faster |
| integer operator.true divide | 3 elements, int64 | 1,042.3 | 194.3 | 5.36× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,895.0 | 1,470.0 | 5.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 650.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 350.0 | 5.43× faster |
| indices | 32 × 32 | 3,865.0 | 711.0 | 5.44× faster |
| Arguments: take clip | 512 × 3, float64 | 6,320.0 | 1,160.0 | 5.45× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,635.0 | 480.0 | 5.49× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: stack | 512 × 3, float64 | 7,690.0 | 1,390.0 | 5.53× faster |
| array split | 1,024 elements | 7,351.5 | 1,319.0 | 5.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,415.0 | 790.0 | 5.59× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,500.0 | 800.0 | 5.62× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,445.0 | 1,140.0 | 5.65× faster |
| array split | 3 elements | 6,381.0 | 1,127.0 | 5.66× faster |
| split | 1,024 elements | 8,160.5 | 1,440.5 | 5.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,855.0 | 1,020.0 | 5.74× faster |
| argsort | 3 elements, non-monotonic | 1,274.0 | 221.5 | 5.75× faster |
| sum | 1,024 elements | 1,722.4 | 299.3 | 5.75× faster |
| 2D vector cross product | pre-existing rows | 488.2 | 84.8 | 5.76× faster |
| Array method: sum | 3 elements | 650.5 | 112.4 | 5.79× faster |
| split | 3 elements | 7,174.5 | 1,239.0 | 5.79× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,055.0 | 1,900.0 | 5.82× faster |
| interp | 1,024 elements | 8,026.0 | 1,370.0 | 5.86× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,635.0 | 960.0 | 5.87× faster |
| zeros like: dtype=bool | 8 elements | 1,240.0 | 210.0 | 5.90× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,460.0 | 585.0 | 5.91× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,725.0 | 12,555.0 | 5.95× faster |
| Output reuse: prod | 512 × 3, float64 | 6,495.0 | 1,085.0 | 5.99× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,550.0 | 760.0 | 5.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,560.0 | 760.0 | 6.00× faster |
| around | 3 elements | 1,127.5 | 186.5 | 6.05× faster |
| array | 1,024 elements | 36,171.5 | 5,918.3 | 6.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,670.0 | 1,090.0 | 6.12× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,595.0 | 11,855.0 | 6.12× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,845.0 | 790.0 | 6.13× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,540.0 | 250.0 | 6.16× faster |
| zeros like: dtype=float | 8 elements | 1,235.0 | 200.0 | 6.17× faster |
| argwhere | 1,024 elements | 7,197.1 | 1,162.4 | 6.19× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,420.0 | 2,005.0 | 6.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,500.0 | 400.0 | 6.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,765.0 | 9,045.0 | 6.28× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 210.0 | 6.29× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,314.5 | 209.0 | 6.29× faster |
| zeros like: dtype=int | 8 elements | 1,260.0 | 200.0 | 6.30× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,900.0 | 460.0 | 6.30× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,755.0 | 10,545.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,800.0 | 1,700.0 | 6.35× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,745.0 | 9,715.0 | 6.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,655.0 | 9,385.0 | 6.36× faster |
| deg2rad | 1,024 elements | 2,062.8 | 324.1 | 6.36× faster |
| Array method: all | 3 elements | 1,330.3 | 209.0 | 6.37× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,800.0 | 4,200.0 | 6.38× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,870.0 | 4,360.0 | 6.39× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,335.0 | 9,435.0 | 6.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,565.0 | 710.0 | 6.43× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,090.0 | 480.0 | 6.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 450.0 | 6.44× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,170.0 | 490.0 | 6.47× faster |
| zeros like: dtype=float | 512 elements | 1,440.0 | 220.0 | 6.55× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,525.0 | 8,295.0 | 6.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,990.0 | 9,260.0 | 6.59× faster |
| ravel multi index | 1,024 elements | 6,279.5 | 948.0 | 6.62× faster |
| zeros like: dtype=int | 512 elements | 1,460.0 | 220.0 | 6.64× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,980.0 | 750.0 | 6.64× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,655.0 | 9,125.0 | 6.65× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,150.0 | 10,540.0 | 6.66× faster |
| Array method: any | 1,024 elements | 2,437.5 | 366.0 | 6.66× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 300.0 | 6.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 300.0 | 6.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 300.0 | 6.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,070.0 | 160.0 | 6.69× faster |
| radians | 1,024 elements | 2,173.5 | 324.3 | 6.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: amin | 8 × 3, float64 | 2,230.0 | 330.0 | 6.76× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,760.0 | 260.0 | 6.77× faster |
| Array method: mean | 3 elements | 2,292.5 | 338.0 | 6.78× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,310.0 | 930.0 | 6.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,650.0 | 4,795.0 | 6.81× faster |
| operator.matmul | 3 elements | 1,070.0 | 156.0 | 6.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,520.0 | 2,830.0 | 6.90× faster |
| Output reuse: amax | 8 × 3, float64 | 2,210.0 | 320.0 | 6.91× faster |
| ones | 1,024 elements | 1,258.9 | 182.1 | 6.91× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,795.0 | 2,860.0 | 6.92× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,090.0 | 300.0 | 6.97× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,090.0 | 300.0 | 6.97× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,450.0 | 350.0 | 7.00× faster |
| Arguments: unique options | 512 elements | 33,275.0 | 4,730.0 | 7.03× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,600.0 | 4,200.0 | 7.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,940.0 | 8,455.0 | 7.09× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,980.0 | 420.0 | 7.10× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,935.0 | 690.0 | 7.15× faster |
| indices | 2 × 2 | 2,573.5 | 358.0 | 7.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,100.0 | 2,100.0 | 7.19× faster |
| inner | 3 elements | 895.5 | 124.5 | 7.19× faster |
| ones like | 3 elements | 1,354.0 | 187.0 | 7.24× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| prod | 3 elements | 1,393.5 | 192.0 | 7.26× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,670.0 | 230.0 | 7.26× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 313,680.0 | 42,990.0 | 7.30× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,055.0 | 690.0 | 7.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.38× faster |
| nansum | 1,024 elements, finite/NaN | 10,160.5 | 1,371.0 | 7.41× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,100.0 | 550.0 | 7.45× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,865.0 | 250.0 | 7.46× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,765.0 | 905.0 | 7.48× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,390.0 | 450.0 | 7.53× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 19,651.5 | 2,603.5 | 7.55× faster |
| isneginf | 3 elements | 1,469.5 | 194.5 | 7.56× faster |
| Output reuse: sum | 8 × 3, float64 | 2,040.0 | 270.0 | 7.56× faster |
| cumsum | 3 elements | 1,418.5 | 187.5 | 7.57× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,130.0 | 280.0 | 7.61× faster |
| Output reuse: prod | 8 × 3, float64 | 1,940.0 | 255.0 | 7.61× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,835.0 | 240.0 | 7.65× faster |
| zeros like | 1,024 elements | 1,423.5 | 185.4 | 7.68× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,305.0 | 2,766.0 | 7.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| round | 3 elements | 1,131.1 | 145.9 | 7.75× faster |
| ones | 3 elements | 943.2 | 120.7 | 7.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,700.0 | 600.0 | 7.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,490.0 | 700.0 | 7.84× faster |
| Arguments: interp period | 8 elements | 10,795.0 | 1,370.0 | 7.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,050.0 | 1,900.0 | 7.92× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,485.0 | 7,600.0 | 7.96× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,820.0 | 7,570.0 | 8.03× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,175.0 | 270.0 | 8.06× faster |
| ones like | 1,024 elements | 1,873.0 | 232.0 | 8.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,050.0 | 500.0 | 8.10× faster |
| mean | 1,024 elements | 3,196.5 | 394.5 | 8.10× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,440.0 | 670.0 | 8.12× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,385.0 | 7,420.0 | 8.14× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,773.5 | 3,164.5 | 8.14× faster |
| random.uniform | 3 elements | 2,011.0 | 246.0 | 8.17× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,640.0 | 200.0 | 8.20× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,300.0 | 7,460.0 | 8.22× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,052.5 | 249.5 | 8.23× faster |
| Output reuse: all | 8 × 3, float64 | 2,150.0 | 260.0 | 8.27× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 350.0 | 8.29× faster |
| hstack | 3 elements | 1,606.2 | 193.3 | 8.31× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,514.5 | 300.5 | 8.37× faster |
| dot | 3 elements | 693.0 | 82.4 | 8.41× faster |
| ptp | 3 elements | 2,456.0 | 290.0 | 8.47× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 600.0 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 600.0 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 170.0 | 8.53× faster |
| linspace | 1,024 elements | 6,280.4 | 736.3 | 8.53× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 12,409.5 | 1,452.5 | 8.54× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| clip | 3 elements | 2,030.8 | 235.7 | 8.62× faster |
| zeros like | 3 elements | 1,097.5 | 127.1 | 8.63× faster |
| any | 3 elements | 2,241.0 | 259.5 | 8.64× faster |
| Output reuse: take | 8 × 3, float64 | 1,900.0 | 220.0 | 8.64× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,060.0 | 6,715.0 | 8.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 600.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 600.0 | 8.67× faster |
| repeat | 1,024 elements | 7,637.5 | 873.5 | 8.74× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 2,337.5 | 267.0 | 8.75× faster |
| linspace: dtype=int64 | 8 samples | 6,590.0 | 750.0 | 8.79× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 16,194.0 | 1,835.5 | 8.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 600.0 | 8.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 600.0 | 8.83× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,480.0 | 620.0 | 8.84× faster |
| unique: return index | 8 elements | 5,660.0 | 640.0 | 8.84× faster |
| tile | 1,024 elements | 3,703.5 | 417.5 | 8.87× faster |
| Output reuse: any | 8 × 3, float64 | 2,220.0 | 250.0 | 8.88× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,221.5 | 249.0 | 8.92× faster |
| interp.periodic | 3 elements | 10,622.0 | 1,180.5 | 9.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 600.0 | 9.00× faster |
| 3D vector dot product | pre-existing rows | 742.1 | 82.4 | 9.01× faster |
| 2D vector dot product | pre-existing rows | 740.3 | 81.7 | 9.06× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,590.0 | 610.0 | 9.16× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 600.0 | 9.17× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,265.0 | 6,115.0 | 9.20× faster |
| outer | 3 elements | 2,289.0 | 248.5 | 9.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 800.0 | 9.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,700.0 | 400.0 | 9.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,700.0 | 400.0 | 9.25× faster |
| cumprod | 3 elements | 1,471.4 | 158.2 | 9.30× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,885.0 | 6,005.0 | 9.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 2,676.5 | 283.0 | 9.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 400.0 | 9.50× faster |
| amin | 3 elements | 1,287.6 | 135.3 | 9.52× faster |
| isposinf | 3 elements | 1,947.5 | 204.5 | 9.52× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,300.0 | 450.0 | 9.56× faster |
| linspace: dtype=float64 | 8 samples | 5,650.0 | 590.0 | 9.58× faster |
| amax | 3 elements | 1,294.5 | 134.4 | 9.63× faster |
| Output reuse: take | 512 × 3, float64 | 6,085.0 | 630.0 | 9.66× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| diagflat | 3 elements | 4,372.5 | 451.5 | 9.68× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 4,004.5 | 413.0 | 9.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 4,218.0 | 433.5 | 9.73× faster |
| var | 1,024 elements | 11,288.5 | 1,159.0 | 9.74× faster |
| std | 1,024 elements | 11,957.0 | 1,211.5 | 9.87× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,150.0 | 5,920.0 | 9.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| diagflat | 32 elements | 5,645.0 | 562.5 | 10.04× faster |
| sum | 3 elements | 1,375.7 | 135.1 | 10.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,445.0 | 2,080.0 | 10.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,300.0 | 700.0 | 10.43× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,090.0 | 200.0 | 10.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 650.0 | 10.46× faster |
| linspace: dtype=bool | 8 samples | 5,875.0 | 560.0 | 10.49× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,115.0 | 2,000.0 | 10.56× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,050.0 | 1,990.0 | 10.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,800.0 | 1,300.0 | 10.62× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,810.0 | 170.0 | 10.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,900.0 | 1,300.0 | 10.69× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,300.0 | 400.0 | 10.75× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,320.0 | 400.0 | 10.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,400.0 | 1,700.0 | 10.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 36,916.0 | 3,402.0 | 10.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,600.0 | 700.0 | 10.86× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,438.5 | 224.5 | 10.86× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,240.0 | 390.0 | 10.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 18,500.0 | 1,700.0 | 10.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.0 | 600.0 | 10.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,200.0 | 1,300.0 | 10.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,600.0 | 10.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,500.0 | 1,600.0 | 10.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 600.0 | 11.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,300.0 | 300.0 | 11.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 600.0 | 11.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,400.0 | 1,200.0 | 11.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 600.0 | 11.25× faster |
| 2D vector squared length | pre-existing rows | 803.4 | 70.8 | 11.35× faster |
| squared length | 3 elements | 807.0 | 71.1 | 11.35× faster |
| unique: axis=0, return counts | 512 × 2 | 231,820.0 | 20,325.0 | 11.41× faster |
| 3D vector squared length | pre-existing rows | 818.5 | 71.0 | 11.53× faster |
| Output reuse: all | 512 × 3, float64 | 9,690.0 | 840.0 | 11.54× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,320.0 | 200.0 | 11.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,375.0 | 290.0 | 11.64× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 600.0 | 11.67× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,500.0 | 2,350.0 | 11.70× faster |
| linspace: retstep=True | 8 samples | 5,050.0 | 430.0 | 11.74× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 4,063.5 | 345.5 | 11.76× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,600.0 | 220.0 | 11.82× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,550.0 | 2,500.0 | 11.82× faster |
| mean | 3 elements | 2,641.0 | 222.0 | 11.90× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,472.5 | 206.5 | 11.97× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,480.0 | 290.0 | 12.00× faster |
| linspace: endpoint=False | 8 samples | 4,740.0 | 390.0 | 12.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 1,200.0 | 12.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,700.0 | 1,200.0 | 12.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,850.0 | 1,200.0 | 12.37× faster |
| tile | 3 elements | 2,983.5 | 236.5 | 12.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,200.0 | 1,200.0 | 12.67× faster |
| unique: axis=0, return index | 512 × 2 | 252,080.0 | 19,770.0 | 12.75× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,540.0 | 275.0 | 12.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 400.0 | 13.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,290.0 | 1,325.0 | 13.05× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 272,000.0 | 20,820.0 | 13.06× faster |
| any | 1,024 elements | 3,345.0 | 255.5 | 13.09× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,355.0 | 2,335.0 | 13.43× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,640.0 | 270.0 | 13.48× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,708.5 | 713.0 | 13.62× faster |
| unravel index | 1,024 elements | 15,420.5 | 1,103.5 | 13.97× faster |
| all | 3 elements | 2,028.1 | 145.1 | 13.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,990.0 | 1,850.0 | 14.05× faster |
| distance | 3 elements | 1,961.6 | 137.1 | 14.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,900.0 | 900.0 | 14.33× faster |
| roll | 1,024 elements | 8,284.0 | 574.5 | 14.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,000.0 | 900.0 | 14.44× faster |
| linalg.norm | 3 elements | 1,376.4 | 94.6 | 14.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 900.0 | 14.56× faster |
| 3D vector distance | pre-existing rows | 2,064.1 | 140.1 | 14.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,300.0 | 900.0 | 14.78× faster |
| 2D vector distance | pre-existing rows | 2,045.8 | 138.1 | 14.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 900.0 | 14.89× faster |
| argwhere | 3 elements | 2,288.9 | 153.1 | 14.95× faster |
| 3D vector length (norm) | pre-existing rows | 1,421.8 | 94.2 | 15.09× faster |
| 2D vector length (norm) | pre-existing rows | 1,425.1 | 93.9 | 15.18× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,905.0 | 190.0 | 15.29× faster |
| 2D vector squared distance | pre-existing rows | 1,341.8 | 85.3 | 15.73× faster |
| 3D vector squared distance | pre-existing rows | 1,377.6 | 86.9 | 15.85× faster |
| squared distance | 3 elements | 1,368.2 | 86.2 | 15.87× faster |
| determinant | 3 × 3 | 2,916.5 | 183.1 | 15.93× faster |
| Output reuse: mean | 8 × 3, float64 | 4,470.0 | 280.0 | 15.96× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,515.0 | 220.0 | 15.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 900.0 | 16.00× faster |
| linalg.det | 3 × 3 | 2,933.3 | 182.6 | 16.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,600.0 | 900.0 | 16.22× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,153.5 | 372.5 | 16.52× faster |
| random.randint | 3 elements | 4,859.0 | 292.5 | 16.61× faster |
| normalize | 3 elements | 2,237.5 | 129.9 | 17.22× faster |
| Output reuse: var | 8 × 3, float64 | 10,760.0 | 620.0 | 17.35× faster |
| roll | 3 elements | 7,459.0 | 428.5 | 17.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,000.0 | 800.0 | 17.50× faster |
| Output reuse: std | 8 × 3, float64 | 11,510.0 | 650.0 | 17.71× faster |
| nanmax | 3 elements, finite/NaN | 2,921.5 | 164.0 | 17.81× faster |
| 3D vector normalization | pre-existing rows | 2,308.1 | 129.0 | 17.89× faster |
| Output reuse: any | 512 × 3, float64 | 9,120.0 | 505.0 | 18.06× faster |
| 2D vector normalization | pre-existing rows | 2,322.6 | 127.6 | 18.20× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,148.0 | 332.5 | 18.49× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,246.0 | 335.5 | 18.62× faster |
| nanmin | 3 elements, finite/NaN | 2,860.0 | 153.5 | 18.63× faster |
| unique: return counts | 8 elements | 10,310.0 | 550.0 | 18.75× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,215.0 | 740.0 | 19.21× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,555.0 | 235.0 | 19.38× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,534.0 | 231.0 | 19.63× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,800.0 | 700.0 | 19.71× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,800.0 | 700.0 | 19.71× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 877,676.0 | 43,991.5 | 19.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 600.0 | 20.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,120.0 | 785.0 | 20.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,350.0 | 600.0 | 20.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,400.0 | 600.0 | 20.67× faster |
| linspace | 3 elements | 5,185.0 | 250.7 | 20.68× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,645.0 | 270.0 | 20.91× faster |
| Arguments: unique equal nan | 8 elements | 9,615.0 | 450.0 | 21.37× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,100.0 | 700.0 | 21.57× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,020.0 | 880.0 | 21.61× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,065.0 | 510.0 | 21.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,000.0 | 550.0 | 21.82× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,500.0 | 700.0 | 22.14× faster |
| Arguments: var correction | 8 × 3, float64 | 10,630.0 | 460.0 | 23.11× faster |
| Arguments: unique options | 8 elements | 18,620.0 | 790.0 | 23.57× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,420.0 | 480.0 | 23.79× faster |
| Array protocol: contains | 3 int64 elements | 1,679.5 | 70.1 | 23.96× faster |
| nansum | 3 elements, finite/NaN | 4,290.5 | 172.5 | 24.87× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,960.0 | 420.0 | 26.10× faster |
| Arguments: std correction | 8 × 3, float64 | 11,340.0 | 430.0 | 26.37× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,485.0 | 420.0 | 27.35× faster |
| unique | 3 elements | 7,700.0 | 264.9 | 29.07× faster |
| isclose | 3 elements | 16,628.5 | 473.5 | 35.12× faster |
| std | 3 elements | 10,195.5 | 233.5 | 43.66× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,970.0 | 960.0 | 43.72× faster |
| unique: axis=0, return index | 8 × 2 | 33,265.0 | 670.0 | 49.65× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,245.0 | 920.0 | 54.61× faster |
| var | 3 elements | 9,341.5 | 160.5 | 58.20× faster |
| unique: axis=0, return counts | 8 × 2 | 39,770.0 | 670.0 | 59.36× faster |
| allclose | 3 elements | 18,900.0 | 292.5 | 64.62× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,236.0 | 321.0 | 94.19× faster |
| cross | 3 elements | 16,876.5 | 136.1 | 124.00× faster |
| 3D vector cross product | pre-existing rows | 18,781.0 | 139.3 | 134.82× faster |
| Array protocol: repr | 3 int64 elements | 22,120.0 | 104.1 | 212.49× faster |
| coplanar | 4 points | 22,580.5 | 70.0 | 322.58× faster |
| coplanar | 1,024 points | 1,369,317.0 | 2,100.0 | 652.06× faster |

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

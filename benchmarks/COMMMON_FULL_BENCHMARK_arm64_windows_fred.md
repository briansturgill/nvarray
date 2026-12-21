# nvarray common-path full benchmark (arm64, windows)

**Run started** 2026-12-21 11:06 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**4877 benchmark measurements** · **2437 NumPy comparisons**

nvarray faster than NumPy: **2100/2437**
Output reuse at or above 2.0× NumPy: **323/620**
Median nvarray vs NumPy: **2.35× faster** · Average nvarray vs NumPy: **3.78× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 26,182.5 | 925,178.0 | 35.34× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,258.6 | 76,584.8 | 9.27× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,278.7 | 76,505.8 | 9.24× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,234.1 | 73,628.3 | 8.94× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,241.3 | 54,113.3 | 6.57× slower |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,298.0 | 13,212.9 | 5.75× slower |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,298.4 | 13,211.7 | 5.75× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 9,309.5 | 49,185.7 | 5.28× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,329.2 | 43,167.8 | 5.18× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,327.8 | 43,132.7 | 5.18× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,330.1 | 43,094.4 | 5.17× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,343.2 | 43,148.0 | 5.17× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,340.5 | 43,110.6 | 5.17× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,326.5 | 42,955.7 | 5.16× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,871.7 | 17,948.8 | 4.64× slower |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 316.8 | 1,248.0 | 3.94× slower |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 317.3 | 1,239.7 | 3.91× slower |
| count nonzero **NumPy wins** | 16,384 values, packed bool | 775.5 | 2,981.8 | 3.85× slower |
| squared length **NumPy wins** | 16,384 values, packed bool | 776.3 | 2,968.7 | 3.82× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,798.3 | 14,271.0 | 3.76× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,802.3 | 13,974.0 | 3.68× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 5,130.3 | 17,331.1 | 3.38× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 5,136.9 | 17,342.0 | 3.38× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 5,146.9 | 17,179.3 | 3.34× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,800.6 | 12,226.7 | 3.22× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,491.8 | 17,595.9 | 3.20× slower |
| minimum **NumPy wins** | 1,024 elements | 481.1 | 1,486.6 | 3.09× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,809.9 | 17,827.3 | 3.07× slower |
| maximum **NumPy wins** | 1,024 elements | 487.7 | 1,472.3 | 3.02× slower |
| matrix norm: ord=nuc, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 15,875.0 | 47,715.0 | 3.01× slower |
| matrix norm: ord=-2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 15,685.0 | 46,955.0 | 2.99× slower |
| matrix norm: ord=2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 15,695.0 | 46,715.0 | 2.98× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,194.3 | 24,168.1 | 2.95× slower |
| 2D divide with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 102,933.0 | 297,897.0 | 2.89× slower |
| 2D divide with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 111,830.7 | 318,129.3 | 2.84× slower |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,312.5 | 30,632.8 | 2.71× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 119,681.3 | 320,074.7 | 2.67× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 882.0 | 2,307.0 | 2.62× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 887.9 | 2,272.7 | 2.56× slower |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,240.7 | 25,854.1 | 2.52× slower |
| fmax **NumPy wins** | 1,024 elements | 544.7 | 1,370.5 | 2.52× slower |
| Column-major output: logical not **NumPy wins** | 128 × 256, float64, transposed | 10,499.9 | 26,036.8 | 2.48× slower |
| 2D divide with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 119,886.0 | 296,973.7 | 2.48× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 120,308.7 | 296,946.0 | 2.47× slower |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 820.0 | 2,010.0 | 2.45× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 5,173.2 | 12,582.0 | 2.43× slower |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 820.0 | 1,990.0 | 2.43× slower |
| fmin.different **NumPy wins** | 1,024 elements | 509.0 | 1,218.8 | 2.39× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,584.5 | 20,251.8 | 2.36× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,606.9 | 20,281.7 | 2.36× slower |
| 2D clip with broadcast row **NumPy wins** | 35,937 × 3, float64, row bounds | 269,177.2 | 634,170.0 | 2.36× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 17,022.6 | 39,713.3 | 2.33× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,149.3 | 5,012.8 | 2.33× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 111,431.0 | 258,586.3 | 2.32× slower |
| rint **NumPy wins** | 1,024 elements | 445.2 | 1,029.8 | 2.31× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 15,943.0 | 36,827.0 | 2.31× slower |
| 2D divide with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,113.8 | 4,832.2 | 2.29× slower |
| 2D divide with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 1,979.8 | 4,499.2 | 2.27× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 941.4 | 2,091.0 | 2.22× slower |
| trunc **NumPy wins** | 1,024 elements | 451.2 | 996.0 | 2.21× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 941.0 | 2,055.5 | 2.18× slower |
| 2D add with broadcast row **NumPy wins** | 35,937 × 3, float64/int64 | 112,048.5 | 244,646.0 | 2.18× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,812.8 | 12,672.4 | 2.18× slower |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 314.7 | 680.0 | 2.16× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 112,273.5 | 240,594.8 | 2.14× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 5,122.3 | 10,812.5 | 2.11× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,311.7 | 4,864.5 | 2.10× slower |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 316.5 | 658.8 | 2.08× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 4,927.0 | 10,242.5 | 2.08× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 1,985.7 | 4,127.7 | 2.08× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,287.9 | 4,705.5 | 2.06× slower |
| right shift **NumPy wins** | 1,024 elements | 518.4 | 1,060.8 | 2.05× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,307.8 | 4,707.0 | 2.04× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 443.5 | 901.0 | 2.03× slower |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 612.0 | 1,242.7 | 2.03× slower |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 445.0 | 902.2 | 2.03× slower |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 19,175.2 | 38,750.8 | 2.02× slower |
| fmin **NumPy wins** | 1,024 elements | 535.5 | 1,078.5 | 2.01× slower |
| Column-major output: logical xor **NumPy wins** | 128 × 256, float64, transposed | 19,360.5 | 38,930.5 | 2.01× slower |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 102,693.5 | 201,521.8 | 1.96× slower |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 12,230.2 | 23,984.2 | 1.96× slower |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 12,238.3 | 23,967.0 | 1.96× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 539.3 | 1,046.7 | 1.94× slower |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 111,274.7 | 212,504.3 | 1.91× slower |
| linalg.norm **NumPy wins** | 8 × 6, float64, ord='nuc' | 12,896.8 | 24,502.3 | 1.90× slower |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 537.1 | 1,018.0 | 1.90× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 112,149.5 | 211,902.3 | 1.89× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 113,013.8 | 212,768.5 | 1.88× slower |
| 2D add with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 119,653.5 | 223,355.7 | 1.87× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 119,778.8 | 222,585.0 | 1.86× slower |
| 2D multiply with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 120,024.7 | 222,851.3 | 1.86× slower |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 534.4 | 984.8 | 1.84× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,472.0 | 4,550.8 | 1.84× slower |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 538.3 | 987.5 | 1.83× slower |
| Output reuse: left shift **Below 2.0×** | 512 × 3, int64 | 614.5 | 1,125.5 | 1.83× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 102,812.5 | 187,956.5 | 1.83× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 111,213.2 | 201,591.0 | 1.81× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 111,148.8 | 201,373.3 | 1.81× slower |
| 2D multiply with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 111,458.3 | 201,484.0 | 1.81× slower |
| 2D add with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 111,843.0 | 202,047.0 | 1.81× slower |
| 2D divide with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,502.7 | 4,519.0 | 1.81× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,102.8 | 3,778.2 | 1.80× slower |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 2,549.0 | 4,493.5 | 1.76× slower |
| 2D add with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 103,072.7 | 180,742.0 | 1.75× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 5,218.5 | 9,136.8 | 1.75× slower |
| 2D add with broadcast row **NumPy wins** | 512 × 3, float64/int64 | 2,258.0 | 3,952.0 | 1.75× slower |
| 2D multiply with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 103,205.8 | 180,501.8 | 1.75× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 102,932.7 | 179,781.0 | 1.75× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 103,115.3 | 179,949.5 | 1.75× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 103,685.0 | 180,213.5 | 1.74× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 103,917.0 | 180,529.5 | 1.74× slower |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 349.3 | 606.0 | 1.73× slower |
| Array method: max **NumPy wins** | 1,024 elements | 489.2 | 848.6 | 1.73× slower |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 13,225.2 | 22,833.0 | 1.73× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,591.0 | 16,457.8 | 1.72× slower |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 391.5 | 671.0 | 1.71× slower |
| Array method: min **NumPy wins** | 1,024 elements | 499.3 | 854.4 | 1.71× slower |
| 2D clip with broadcast row **NumPy wins** | 512 × 3, float64, row bounds | 5,439.8 | 9,294.7 | 1.71× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 103,261.5 | 175,571.0 | 1.70× slower |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 13,218.0 | 22,432.0 | 1.70× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,798.3 | 6,432.0 | 1.69× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 4,300.0 | 1.69× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 200,763.0 | 334,822.0 | 1.67× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 121,105.7 | 201,856.8 | 1.67× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 2,000.0 | 1.67× slower |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 787.0 | 1,309.5 | 1.66× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,702.2 | 26,109.5 | 1.66× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step -1 | 15,683.8 | 26,070.0 | 1.66× slower |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,685.2 | 26,046.3 | 1.66× slower |
| Output reuse: nanmax across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 15,702.5 | 26,071.0 | 1.66× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,915.5 | 3,125.0 | 1.63× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 426.1 | 694.7 | 1.63× slower |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 1,989.3 | 3,214.3 | 1.62× slower |
| Output reuse: copysign **Below 2.0×** | 512 × 3, float64 | 911.0 | 1,470.0 | 1.61× slower |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,918.5 | 3,060.0 | 1.59× slower |
| isfinite **NumPy wins** | 1,024 elements | 429.0 | 683.5 | 1.59× slower |
| multiply **NumPy wins** | 1,024 elements | 475.5 | 755.0 | 1.59× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,019.1 | 3,203.1 | 1.59× slower |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 2,547.5 | 4,038.8 | 1.59× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,900.0 | 1.58× slower |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,034.0 | 3,209.4 | 1.58× slower |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,036.3 | 3,209.4 | 1.58× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,143.8 | 3,346.5 | 1.56× slower |
| add **NumPy wins** | 1,024 elements | 484.0 | 752.6 | 1.55× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 144,407.5 | 223,707.0 | 1.55× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 1,981.5 | 3,048.5 | 1.54× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 1,985.0 | 3,050.0 | 1.54× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| integer operator.less equal **NumPy wins** | 1,024 elements, int64 | 444.7 | 681.3 | 1.53× slower |
| 2D add with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,045.5 | 3,133.7 | 1.53× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,565.4 | 13,083.5 | 1.53× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,250.0 | 3,419.5 | 1.52× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,260.3 | 3,434.7 | 1.52× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,018.4 | 3,048.4 | 1.51× slower |
| copysign **NumPy wins** | 1,024 elements | 719.5 | 1,086.0 | 1.51× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 4,300.0 | 1.51× slower |
| 2D multiply with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,097.5 | 3,161.8 | 1.51× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,425.6 | 12,610.1 | 1.50× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,128.0 | 3,177.8 | 1.49× slower |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,447.0 | 12,603.5 | 1.49× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,452.0 | 12,582.8 | 1.49× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,541.6 | 2,282.4 | 1.48× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 3,477.5 | 5,143.3 | 1.48× slower |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 761.7 | 1,123.7 | 1.48× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,153.5 | 3,176.6 | 1.48× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 8,741.3 | 12,891.7 | 1.47× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,154.7 | 3,177.3 | 1.47× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,157.4 | 3,175.8 | 1.47× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,157.0 | 3,175.0 | 1.47× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,157.8 | 3,175.8 | 1.47× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,158.6 | 3,175.8 | 1.47× slower |
| left shift **NumPy wins** | 1,024 elements | 501.2 | 737.2 | 1.47× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 8,757.7 | 12,878.8 | 1.47× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 8,758.5 | 12,869.2 | 1.47× slower |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 765.3 | 1,111.0 | 1.45× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,114.1 | 3,055.9 | 1.45× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,913.0 | 2,755.7 | 1.44× slower |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 532.0 | 764.8 | 1.44× slower |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 531.2 | 762.5 | 1.44× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,911.0 | 2,742.0 | 1.43× slower |
| 2D add with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 1,976.2 | 2,831.0 | 1.43× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 1,985.5 | 2,843.5 | 1.43× slower |
| 2D multiply with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 1,982.0 | 2,824.0 | 1.42× slower |
| logical xor **NumPy wins** | 1,024 elements | 912.1 | 1,295.7 | 1.42× slower |
| divmod **NumPy wins** | 1,024 elements | 7,853.5 | 11,147.0 | 1.42× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 2,075.5 | 2,941.3 | 1.42× slower |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,161.2 | 3,061.0 | 1.42× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,605.2 | 6,481.3 | 1.41× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 512.9 | 721.6 | 1.41× slower |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 144,339.5 | 202,139.8 | 1.40× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 3,500.0 | 1.40× slower |
| 2D multiply with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,468.0 | 3,444.3 | 1.40× slower |
| 2D add with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,482.0 | 3,446.8 | 1.39× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 145,463.5 | 201,691.5 | 1.39× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,815.1 | 8,019.2 | 1.38× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,317.2 | 3,182.8 | 1.37× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,323.4 | 3,185.2 | 1.37× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,323.4 | 3,182.0 | 1.37× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,325.4 | 3,182.8 | 1.37× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,324.2 | 3,178.9 | 1.37× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,328.9 | 3,183.6 | 1.37× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 5,899.8 | 8,016.0 | 1.36× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,013.8 | 2,732.0 | 1.36× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,492.2 | 10,052.0 | 1.34× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 237,836.5 | 318,073.5 | 1.34× slower |
| random.randint **NumPy wins** | 1,024 elements | 7,982.8 | 10,671.7 | 1.34× slower |
| logical not **NumPy wins** | 1,024 elements | 661.0 | 881.4 | 1.33× slower |
| isnan **NumPy wins** | 1,024 elements | 437.8 | 582.0 | 1.33× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,396.9 | 1,845.9 | 1.32× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,399.1 | 1,846.4 | 1.32× slower |
| logical and **NumPy wins** | 1,024 elements | 1,004.5 | 1,322.9 | 1.32× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,480.7 | 3,265.8 | 1.32× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 2,050.8 | 2,691.4 | 1.31× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 8,596.9 | 11,271.5 | 1.31× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,400.0 | 1.31× slower |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 855.0 | 1,112.5 | 1.30× slower |
| isinf **NumPy wins** | 1,024 elements | 431.0 | 560.0 | 1.30× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,071.9 | 11,780.9 | 1.30× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 8,561.7 | 11,117.5 | 1.30× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 8,568.9 | 11,123.8 | 1.30× slower |
| Output reuse: bitwise or **Below 2.0×** | 512 × 3, int64 | 611.5 | 791.0 | 1.29× slower |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 852.3 | 1,102.3 | 1.29× slower |
| Output reuse: bitwise xor **Below 2.0×** | 512 × 3, int64 | 613.3 | 792.3 | 1.29× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,521.5 | 11,006.4 | 1.29× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,413.9 | 1,823.4 | 1.29× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,590.3 | 11,070.0 | 1.29× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,591.8 | 11,062.5 | 1.29× slower |
| Output reuse: bitwise and **Below 2.0×** | 512 × 3, int64 | 614.0 | 790.5 | 1.29× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,993.4 | 11,555.5 | 1.28× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 13,756.3 | 17,524.2 | 1.27× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 716.4 | 910.2 | 1.27× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 644.9 | 813.7 | 1.26× slower |
| Arguments: divmod partial out **Below 2.0×** | 512 × 3, float64 | 13,370.0 | 16,805.0 | 1.26× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 13,965.2 | 17,547.7 | 1.26× slower |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 947.8 | 1,190.5 | 1.26× slower |
| round **NumPy wins** | 1,024 elements | 803.8 | 1,008.5 | 1.25× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 2,082.4 | 2,598.4 | 1.25× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,391.5 | 1,735.7 | 1.25× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 722.7 | 897.3 | 1.24× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,461.5 | 3,030.5 | 1.23× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 4,019.0 | 4,933.5 | 1.23× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,404.9 | 1,719.0 | 1.22× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 14,225.4 | 17,378.9 | 1.22× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 650.4 | 793.4 | 1.22× slower |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 12,760.2 | 15,489.5 | 1.21× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,696.5 | 11,735.2 | 1.21× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,170.0 | 2,620.0 | 1.21× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 13,566.0 | 16,355.9 | 1.21× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,521.9 | 11,475.0 | 1.21× slower |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,173.0 | 13,386.0 | 1.20× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 14,589.5 | 17,436.3 | 1.20× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,930.2 | 2,299.6 | 1.19× slower |
| around **NumPy wins** | 1,024 elements | 879.8 | 1,038.0 | 1.18× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,938.9 | 2,284.4 | 1.18× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| signbit **NumPy wins** | 1,024 elements | 415.0 | 485.8 | 1.17× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 413.1 | 481.5 | 1.17× slower |
| invert **NumPy wins** | 1,024 elements | 414.8 | 481.7 | 1.16× slower |
| bitwise not **NumPy wins** | 1,024 elements | 416.7 | 481.5 | 1.16× slower |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 16,822.6 | 19,397.6 | 1.15× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 718.8 | 827.7 | 1.15× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,807.8 | 10,091.4 | 1.15× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| in-place right shift **NumPy wins** | 1,024 elements | 700.0 | 800.0 | 1.14× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 721.1 | 819.5 | 1.14× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 28,347.5 | 32,069.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 3,500.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,499.9 | 1.13× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 13,914.1 | 15,675.0 | 1.13× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 721.5 | 812.5 | 1.13× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 722.7 | 809.4 | 1.12× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,450.0 | 1.11× slower |
| vecdot **NumPy wins** | 1,024 elements | 904.8 | 1,004.5 | 1.11× slower |
| Output reuse: floor divide **Below 2.0×** | 512 × 3, float64 | 12,492.7 | 13,853.0 | 1.11× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,400.0 | 1.10× slower |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 516.5 | 566.0 | 1.10× slower |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 398.0 | 432.5 | 1.09× slower |
| integer operator.invert **NumPy wins** | 1,024 elements, int64 | 431.0 | 467.8 | 1.09× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,300.0 | 1.08× slower |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 400.0 | 432.0 | 1.08× slower |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 397.8 | 429.5 | 1.08× slower |
| Strided predicates: isneginf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,316.9 | 10,007.3 | 1.07× slower |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,600.3 | 11,371.9 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 13,678.9 | 14,555.5 | 1.06× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 13,685.2 | 14,557.8 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 76.8 | 81.5 | 1.06× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 13,808.2 | 14,639.8 | 1.06× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 13,825.0 | 14,622.3 | 1.06× slower |
| linalg.norm **NumPy wins** | 32 × 64, float64, ord=2.5 | 16,929.2 | 17,860.5 | 1.06× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,929.6 | 11,521.1 | 1.05× slower |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,528.1 | 2,660.9 | 1.05× slower |
| true divide **NumPy wins** | 1,024 elements | 482.9 | 507.7 | 1.05× slower |
| divide **NumPy wins** | 1,024 elements | 482.3 | 507.0 | 1.05× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,341.0 | 1,403.1 | 1.05× slower |
| ptp **NumPy wins** | 1,024 elements | 1,611.3 | 1,684.8 | 1.05× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,011.7 | 9,368.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 14,000.0 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 19,999.9 | 20,700.0 | 1.04× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 6,500.0 | 6,700.1 | 1.03× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,783.0 | 6,979.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.8 | 79.0 | 1.03× slower |
| round.decimals **NumPy wins** | 1,024 elements | 2,092.0 | 2,151.0 | 1.03× slower |
| argmax **NumPy wins** | 1,024 elements | 1,208.5 | 1,242.5 | 1.03× slower |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,188.5 | 3,261.3 | 1.02× slower |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 335.5 | 343.0 | 1.02× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,350.0 | 20,799.9 | 1.02× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 5,200.0 | 1.02× slower |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 337.0 | 343.5 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,750.0 | 14,000.0 | 1.02× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,777.2 | 9,939.8 | 1.02× slower |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 206,997.0 | 210,333.2 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 6,827.9 | 6,927.2 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,829.9 | 6,923.4 | 1.01× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 14,312.9 | 14,482.0 | 1.01× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 14,324.6 | 14,477.0 | 1.01× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 14,326.2 | 14,458.6 | 1.01× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 14,318.4 | 14,435.2 | 1.01× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 6,750.0 | 6,800.0 | 1.01× slower |
| log10 **NumPy wins** | 1,024 elements | 4,697.2 | 4,729.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.1 | 51.3 | 1.00× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 418.2 | 419.6 | 1.00× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,700.8 | 6,722.2 | 1.00× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,199.9 | 5,200.0 | 1.00× slower |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,700.0 | same speed |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.1 | 51.1 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 342.5 | 342.5 | same speed |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 338.7 | 338.5 | 1.00× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 341.7 | 341.0 | 1.00× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,100.3 | 10,078.3 | 1.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 11,100.0 | 1.00× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 342.7 | 341.0 | 1.00× faster |
| integer abs | 1,024 elements, int64 | 421.8 | 419.7 | 1.01× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,664.5 | 2,650.8 | 1.01× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,481.3 | 5,440.3 | 1.01× faster |
| around.decimals | 1,024 elements | 2,137.0 | 2,117.5 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,121.5 | 7,044.5 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.1 | 9,100.0 | 1.01× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,515.8 | 5,455.4 | 1.01× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 13,627.0 | 13,462.1 | 1.01× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,639.3 | 8,507.7 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,900.0 | 1.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.1 | 8,650.0 | 1.02× faster |
| exp | 1,024 elements | 2,298.3 | 2,255.5 | 1.02× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,517.2 | 2,469.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 196.8 | 193.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,700.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,660.3 | 8,482.4 | 1.02× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,575.7 | 5,459.8 | 1.02× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 13,629.7 | 13,340.6 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,700.1 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,030.7 | 6,871.5 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,299.9 | 8,100.1 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 7,999.9 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,135.3 | 5,977.7 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,151.2 | 5,014.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,000.0 | 1.03× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,188.3 | 2,127.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 13,800.0 | 1.03× faster |
| sinh | 1,024 elements | 4,914.2 | 4,774.0 | 1.03× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,805.9 | 5,638.7 | 1.03× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,528.6 | 5,360.8 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,451.2 | 5,280.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,250.0 | 13,800.0 | 1.03× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 56,986.0 | 55,169.7 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,327.5 | 4,189.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.1 | 11,900.0 | 1.03× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,448.0 | 4,301.7 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,800.1 | 1.03× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,481.2 | 4,318.7 | 1.04× faster |
| Array method: transpose | 3 elements | 174.5 | 168.0 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,527.0 | 4,358.3 | 1.04× faster |
| Array method: tolist | 3 elements | 101.6 | 97.8 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,131.3 | 3,975.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,482.0 | 4,310.5 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 11,100.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 4,800.0 | 1.04× faster |
| log1p | 1,024 elements | 4,841.5 | 4,646.5 | 1.04× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,744.5 | 8,391.8 | 1.04× faster |
| integer less | 1,024 elements, int64 | 428.0 | 410.4 | 1.04× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,494.0 | 8,134.1 | 1.04× faster |
| Array method: tobytes | 3 elements | 81.4 | 77.8 | 1.05× faster |
| integer greater equal | 1,024 elements, int64 | 428.8 | 409.8 | 1.05× faster |
| arcsin | 1,024 elements | 4,222.0 | 4,033.5 | 1.05× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,514.8 | 10,042.2 | 1.05× faster |
| Array method: reshape | 1,024 elements | 137.5 | 131.2 | 1.05× faster |
| integer equal | 1,024 elements, int64 | 430.1 | 410.3 | 1.05× faster |
| Output reuse: logical xor **Below 2.0×** | 512 × 3, float64 | 1,576.8 | 1,502.5 | 1.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.1 | 8,000.1 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 105.0 | 100.0 | 1.05× faster |
| sin | 1,024 elements | 4,098.3 | 3,899.3 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,650.0 | 1.05× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,800.0 | 1.05× faster |
| arctan | 1,024 elements | 3,585.7 | 3,404.8 | 1.05× faster |
| integer greater | 1,024 elements, int64 | 432.6 | 410.4 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 10,900.0 | 1.06× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,280.0 | 2,160.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.1 | 8,900.1 | 1.06× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,509.2 | 13,721.5 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.1 | 8,700.1 | 1.06× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 705.5 | 666.0 | 1.06× faster |
| tan | 1,024 elements | 3,699.4 | 3,489.7 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,600.1 | 9,050.0 | 1.06× faster |
| log2 | 1,024 elements | 3,123.0 | 2,940.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.1 | 8,000.1 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 4,800.0 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 4,800.0 | 1.06× faster |
| log | 1,024 elements | 3,144.7 | 2,951.3 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,720.0 | 2,550.0 | 1.07× faster |
| integer operator.absolute | 1,024 elements, int64 | 430.3 | 400.6 | 1.07× faster |
| cos | 1,024 elements | 2,838.8 | 2,639.4 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 90.0 | 83.5 | 1.08× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,306.7 | 11,378.6 | 1.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,061.7 | 1,902.7 | 1.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,099.9 | 4,700.0 | 1.09× faster |
| arccos | 1,024 elements | 4,450.2 | 4,090.5 | 1.09× faster |
| expm1 | 1,024 elements | 3,024.8 | 2,766.0 | 1.09× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 13,621.1 | 12,451.6 | 1.09× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 13,636.7 | 12,403.1 | 1.10× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,332.0 | 3,028.1 | 1.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,057.8 | 1,867.2 | 1.10× faster |
| integer not equal | 1,024 elements, int64 | 453.0 | 410.4 | 1.10× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,257.5 | 1,136.5 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,923.5 | 44,996.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 93.0 | 83.5 | 1.11× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,030.6 | 9,899.5 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 100.0 | 1.11× faster |
| integer operator.equal | 1,024 elements, int64 | 445.6 | 398.0 | 1.12× faster |
| integer operator.greater equal | 1,024 elements, int64 | 445.6 | 397.7 | 1.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,800.8 | 3,392.2 | 1.12× faster |
| integer operator.less | 1,024 elements, int64 | 446.3 | 398.0 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,819.1 | 3,393.8 | 1.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,818.7 | 3,393.0 | 1.13× faster |
| sign | 1,024 elements | 947.0 | 839.1 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 4,499.9 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,078.3 | 48,580.8 | 1.13× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,530.0 | 2,230.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 4,400.0 | 1.14× faster |
| integer operator.greater | 1,024 elements, int64 | 453.1 | 398.3 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 208.3 | 182.4 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 136.2 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 2,000.0 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 2,000.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 176.3 | 153.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,867.0 | 10,285.0 | 1.15× faster |
| Output reuse: vecdot **Below 2.0×** | 512 × 3, float64 | 2,981.0 | 2,560.5 | 1.16× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,799.9 | 2,400.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 2,100.0 | 1.17× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,333.2 | 11,389.7 | 1.17× faster |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 790.2 | 674.3 | 1.17× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 1,908.6 | 1,625.4 | 1.17× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 12,157.8 | 10,346.8 | 1.18× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 369.0 | 313.5 | 1.18× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,299.9 | 3,650.0 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,685.9 | 3,124.2 | 1.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,300.0 | 10,400.0 | 1.18× faster |
| Array method: reshape | 3 elements | 137.4 | 116.1 | 1.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,700.0 | 10,700.0 | 1.19× faster |
| argmin | 1,024 elements | 1,216.2 | 1,024.3 | 1.19× faster |
| integer operator.not equal | 1,024 elements, int64 | 473.1 | 398.0 | 1.19× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 4,200.0 | 1.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,703.5 | 1,428.9 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,798.0 | 3,183.2 | 1.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,300.1 | 10,300.1 | 1.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 10,200.0 | 1.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,700.0 | 10,600.0 | 1.20× faster |
| amin | 1,024 elements | 963.8 | 803.8 | 1.20× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 374.5 | 312.3 | 1.20× faster |
| pow | 3 elements | 267.8 | 223.2 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Array method: ravel | 1,024 elements | 97.4 | 80.9 | 1.20× faster |
| hypot | 1,024 elements | 3,028.8 | 2,514.9 | 1.20× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 4,459.5 | 3,701.5 | 1.20× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 4,150.0 | 1.20× faster |
| amax | 1,024 elements | 968.4 | 803.6 | 1.21× faster |
| Array method: ravel | 3 elements | 97.5 | 80.9 | 1.21× faster |
| power | 3 elements | 269.4 | 223.2 | 1.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,250.0 | 10,100.0 | 1.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.1 | 10,300.0 | 1.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 10,350.0 | 1.22× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,960.2 | 4,072.3 | 1.22× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 381.2 | 312.8 | 1.22× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 381.5 | 312.2 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: cumsum **Below 2.0×** | 512 × 32, float64, transposed, axis 0 | 99,889.2 | 81,665.2 | 1.22× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 383.3 | 312.8 | 1.23× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 254.0 | 207.0 | 1.23× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,978.1 | 1,610.2 | 1.23× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,245.0 | 2,640.0 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,694.9 | 1,368.8 | 1.24× faster |
| subtract | 3 elements | 247.9 | 199.7 | 1.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,346.1 | 2,684.0 | 1.25× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 732.5 | 587.0 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 749.9 | 600.0 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,599.9 | 1.25× faster |
| multiply | 3 elements | 248.6 | 198.7 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out **Below 2.0×** | 512 × 4 × 3, float64 | 25,190.0 | 20,120.0 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 100.2 | 79.8 | 1.26× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,265.0 | 20,100.0 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,334.4 | 2,644.5 | 1.26× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 330.2 | 260.5 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,696.9 | 1,333.2 | 1.27× faster |
| add | 3 elements | 247.8 | 194.4 | 1.27× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,001,801.3 | 783,982.5 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,775.3 | 4,512.5 | 1.28× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 398.0 | 310.8 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,788.0 | 4,510.0 | 1.28× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,852.0 | 11,534.8 | 1.29× faster |
| sum function: axis=(0,2), dtype=float64, out **Below 2.0×** | 512 × 4 × 3, float64 | 25,905.0 | 20,075.0 | 1.29× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,675.8 | 2,069.4 | 1.29× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,093.7 | 19,366.3 | 1.30× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,359.8 | 1,049.0 | 1.30× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,483.3 | 39,703.7 | 1.30× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,040.0 | 20,070.0 | 1.30× faster |
| clip | 1,024 elements | 1,927.3 | 1,482.7 | 1.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 1,500.0 | 1.30× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 355.7 | 273.2 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,056.0 | 38,899.5 | 1.31× faster |
| mean method: axis=(0,2), dtype=float64, out **Below 2.0×** | 512 × 4 × 3, float64 | 26,520.0 | 20,140.0 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 9,100.0 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,400.0 | 9,400.1 | 1.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.1 | 7,100.1 | 1.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.1 | 7,400.0 | 1.32× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,700.0 | 7,314.8 | 1.33× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,137.7 | 19,707.3 | 1.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,550.0 | 7,200.0 | 1.33× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,004.5 | 3,772.0 | 1.33× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,943.8 | 35,381.8 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,720.0 | 20,130.0 | 1.33× faster |
| allclose | 128 × 128, strided float64, broadcast column | 53,023.0 | 39,918.0 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,100.0 | 9,100.0 | 1.33× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,517.2 | 1,139.5 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,351.5 | 1,012.6 | 1.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 9,350.0 | 1.34× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 287.3 | 214.8 | 1.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 7,399.9 | 1.34× faster |
| negative | 1,024 elements | 412.3 | 308.1 | 1.34× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 258.0 | 192.5 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out **Below 2.0×** | 512 × 4 × 3, float64 | 26,945.0 | 20,100.0 | 1.34× faster |
| bincount | 1,024 elements | 1,551.3 | 1,155.5 | 1.34× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,362.1 | 18,061.3 | 1.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 9,100.0 | 1.35× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.1 | 9,100.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,195.0 | 20,080.0 | 1.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,959.4 | 1,444.5 | 1.36× faster |
| Column-major output: add | 16 × 8, float64, transposed | 358.0 | 263.7 | 1.36× faster |
| zeros | 1,024 elements | 229.7 | 169.1 | 1.36× faster |
| float64 | scalar 1,024 | 107.2 | 78.8 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 8,800.0 | 1.36× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 8,800.0 | 1.36× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 344.5 | 251.5 | 1.37× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 359.3 | 262.3 | 1.37× faster |
| float64 | scalar 3 | 107.7 | 78.5 | 1.37× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 308.8 | 225.0 | 1.37× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,284.0 | 1,654.7 | 1.38× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 24,642.5 | 17,818.2 | 1.38× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 312.8 | 226.0 | 1.38× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,663.8 | 147,744.5 | 1.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,394.1 | 2,444.5 | 1.39× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,036.7 | 1,464.8 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,457.4 | 2,480.5 | 1.39× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 500.0 | 1.40× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 838.0 | 597.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,171.1 | 2,258.6 | 1.40× faster |
| squared length | 16,384 values, stepped bool | 5,069.7 | 3,608.3 | 1.41× faster |
| nvarray | 3 elements | 119.7 | 85.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,331.5 | 943.5 | 1.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,150.0 | 7,899.9 | 1.41× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 288.0 | 204.0 | 1.41× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,199.9 | 849.9 | 1.41× faster |
| sqrt | 1,024 elements | 608.1 | 429.5 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.1 | 7,200.1 | 1.42× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 311.0 | 219.5 | 1.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,153.1 | 2,224.2 | 1.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 1,550.0 | 1.42× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 302.7 | 213.2 | 1.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,800.1 | 7,600.0 | 1.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 7,599.9 | 1.42× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,392.6 | 2,379.7 | 1.43× faster |
| count nonzero | 1,024 elements | 576.0 | 404.0 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 504.9 | 354.1 | 1.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,850.0 | 6,900.0 | 1.43× faster |
| nvarray | 1,024 elements | 229.8 | 160.8 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 506.6 | 354.4 | 1.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 7,200.1 | 1.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,900.0 | 6,899.9 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,432.3 | 997.8 | 1.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 7,800.1 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,299.9 | 1,600.0 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,600.0 | 1.44× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 282.0 | 195.8 | 1.44× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 313.3 | 217.0 | 1.44× faster |
| Output reuse: bitwise and **Below 2.0×** | 8 × 3, int64 | 401.2 | 276.7 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,451.7 | 1,000.3 | 1.45× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 1,916.8 | 1,314.5 | 1.46× faster |
| iterable | 3 elements | 110.2 | 75.5 | 1.46× faster |
| zeros | 3 elements | 119.7 | 81.9 | 1.46× faster |
| true divide | 3 elements | 242.7 | 166.0 | 1.46× faster |
| floor | 1,024 elements | 407.1 | 278.4 | 1.46× faster |
| iterable | 1,024 elements | 109.7 | 75.0 | 1.46× faster |
| Output reuse: bitwise xor **Below 2.0×** | 8 × 3, int64 | 396.5 | 271.0 | 1.46× faster |
| Output reuse: bitwise or **Below 2.0×** | 8 × 3, int64 | 398.8 | 272.5 | 1.46× faster |
| remainder | 1,024 elements | 7,507.1 | 5,127.0 | 1.46× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 314.0 | 214.3 | 1.47× faster |
| 3D vector subtraction | pre-existing rows | 261.8 | 178.6 | 1.47× faster |
| empty | 3 elements | 120.3 | 82.0 | 1.47× faster |
| mod | 1,024 elements | 7,501.5 | 5,111.5 | 1.47× faster |
| divide | 3 elements | 242.6 | 165.3 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,908.6 | 1,299.6 | 1.47× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,419.1 | 1,646.1 | 1.47× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.5 | 176.9 | 1.47× faster |
| floor divide | 3 elements | 270.7 | 182.9 | 1.48× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 381.6 | 257.8 | 1.48× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 257.5 | 173.8 | 1.48× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 313.2 | 210.8 | 1.49× faster |
| 2D vector subtraction | pre-existing rows | 261.5 | 175.9 | 1.49× faster |
| 2D vector component-wise multiplication | pre-existing rows | 259.6 | 174.5 | 1.49× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 362.8 | 243.0 | 1.49× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,399.2 | 1,605.5 | 1.49× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 260.0 | 173.8 | 1.50× faster |
| in-place bitwise xor | 1,024 elements | 749.9 | 500.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| random.seed | seed value | 1,435.5 | 957.0 | 1.50× faster |
| ceil | 1,024 elements | 412.3 | 274.4 | 1.50× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,708.7 | 1,135.0 | 1.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,902.0 | 1,261.7 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,563.3 | 1,696.9 | 1.51× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 296.5 | 196.2 | 1.51× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,910.8 | 3,246.7 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 3D vector addition | pre-existing rows | 261.8 | 171.7 | 1.52× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 355.3 | 233.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,967.2 | 1,289.1 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,591.0 | 1,696.1 | 1.53× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 262.0 | 171.5 | 1.53× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 251.8 | 164.8 | 1.53× faster |
| logical or | 1,024 elements | 999.6 | 654.2 | 1.53× faster |
| Output reuse: logical and **Below 2.0×** | 512 × 3, float64 | 2,239.0 | 1,462.5 | 1.53× faster |
| sum method: axis=(0,2), dtype=float64, out **Below 2.0×** | 8 × 4 × 3, float64 | 980.0 | 640.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D vector addition | pre-existing rows | 261.4 | 170.2 | 1.54× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 277.0 | 180.2 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,610.9 | 1,696.9 | 1.54× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 364.2 | 236.5 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 385.5 | 249.2 | 1.55× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 243.8 | 157.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,499.6 | 1,612.5 | 1.55× faster |
| absolute | 1,024 elements | 413.9 | 266.5 | 1.55× faster |
| abs | 1,024 elements | 414.0 | 266.3 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,528.9 | 2,268.7 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,585.2 | 2,303.9 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,948.0 | 1,251.6 | 1.56× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,045.7 | 1,313.7 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 6,100.0 | 1.56× faster |
| interp.periodic | 1,024 elements | 25,464.5 | 16,294.5 | 1.56× faster |
| empty | 1,024 elements | 140.9 | 90.1 | 1.56× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 369.0 | 235.2 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 391.4 | 249.2 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,545.7 | 1,614.8 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,150.0 | 5,800.0 | 1.58× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 328.8 | 208.0 | 1.58× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 204.8 | 129.5 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,305.5 | 1,451.2 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 6,100.0 | 1.59× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,776.3 | 1,115.0 | 1.59× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 565.5 | 354.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,800.0 | 3,000.0 | 1.60× faster |
| frombuffer.writable | 3 elements | 168.8 | 105.5 | 1.60× faster |
| frombuffer.writable | 1,024 elements | 168.8 | 105.5 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,300.0 | 5,800.0 | 1.60× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,925.4 | 1,196.9 | 1.61× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,917.6 | 1,188.3 | 1.61× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,919.9 | 1,188.3 | 1.62× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,924.6 | 1,190.6 | 1.62× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,925.0 | 1,188.3 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,022.7 | 1,247.7 | 1.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,600.0 | 1.62× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 921.0 | 565.0 | 1.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,379.3 | 1,454.7 | 1.64× faster |
| integer add | 3 elements, int64 | 247.2 | 151.1 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 550.0 | 1.64× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,720.0 | 2,270.0 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,611.7 | 1,592.6 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 693.0 | 421.9 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| sqrt out **Below 2.0×** | 512 elements | 460.0 | 280.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,399.9 | 1.64× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 620.0 | 1.65× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 356.2 | 216.3 | 1.65× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 776.2 | 471.1 | 1.65× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 327.0 | 198.0 | 1.65× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 784.4 | 474.2 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,018.7 | 1,214.8 | 1.66× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,977.7 | 1,189.8 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| in-place mod | 3 elements | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,168.8 | 1,300.4 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 341.0 | 203.9 | 1.67× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 358.2 | 213.7 | 1.68× faster |
| sin out **Below 2.0×** | 8 elements | 285.0 | 170.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,550.0 | 1.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,324.2 | 3,164.1 | 1.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,328.1 | 3,162.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,399.9 | 3,200.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 3,200.0 | 1.69× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 396.0 | 234.5 | 1.69× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 298.5 | 176.5 | 1.69× faster |
| frombuffer | 3 elements | 169.2 | 100.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,800.0 | 1.69× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 354.3 | 209.0 | 1.70× faster |
| integer floor divide | 3 elements, int64 | 246.9 | 145.5 | 1.70× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 849.9 | 500.0 | 1.70× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,491.4 | 1,464.5 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,159.4 | 1,265.6 | 1.71× faster |
| frombuffer | 1,024 elements | 172.2 | 100.8 | 1.71× faster |
| Output reuse: left shift **Below 2.0×** | 8 × 3, int64 | 400.3 | 233.7 | 1.71× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 289.1 | 168.7 | 1.71× faster |
| fmin | 3 elements | 295.0 | 172.0 | 1.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 8,800.0 | 1.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 8,800.0 | 1.72× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 342.2 | 199.2 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,150.0 | 8,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,450.0 | 1.72× faster |
| count nonzero | 128 values, packed bool | 196.0 | 113.5 | 1.73× faster |
| less equal | 1,024 elements | 578.9 | 335.1 | 1.73× faster |
| integer add | 1,024 elements, int64 | 465.3 | 269.1 | 1.73× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,819.0 | 2,208.5 | 1.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,700.0 | 8,499.9 | 1.73× faster |
| ones | 1,024 elements | 717.1 | 414.5 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,777.7 | 1,605.5 | 1.73× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,575.0 | 17,070.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 295.3 | 170.3 | 1.73× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 295.3 | 170.3 | 1.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 8,700.1 | 1.74× faster |
| equal | 1,024 elements | 579.2 | 333.6 | 1.74× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 380.0 | 1.74× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 346.1 | 199.2 | 1.74× faster |
| greater equal | 1,024 elements | 582.6 | 335.3 | 1.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 14,800.0 | 8,500.1 | 1.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 14,800.0 | 8,499.9 | 1.74× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 3,441.8 | 1,975.8 | 1.74× faster |
| less | 1,024 elements | 580.8 | 333.0 | 1.74× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 314.0 | 180.0 | 1.74× faster |
| Output reuse: right shift **Below 2.0×** | 8 × 3, int64 | 395.5 | 226.7 | 1.74× faster |
| not equal | 1,024 elements | 580.6 | 332.4 | 1.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,850.0 | 8,499.9 | 1.75× faster |
| integer mod | 3 elements, int64 | 248.1 | 142.0 | 1.75× faster |
| integer remainder | 3 elements, int64 | 248.0 | 141.8 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 723.4 | 412.9 | 1.75× faster |
| greater | 1,024 elements | 583.8 | 333.0 | 1.75× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,017.2 | 1,718.5 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,777.7 | 1,582.0 | 1.76× faster |
| Column-major output: square | 16 × 8, float64, transposed | 329.0 | 187.3 | 1.76× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 353.2 | 201.0 | 1.76× faster |
| left shift | 3 elements | 249.5 | 141.9 | 1.76× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 824.2 | 468.7 | 1.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 710.0 | 1.76× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 274.7 | 156.0 | 1.76× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 820.3 | 465.6 | 1.76× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 501.0 | 284.3 | 1.76× faster |
| size | 3 elements | 181.7 | 103.0 | 1.76× faster |
| arcsinh | 3 elements | 280.0 | 158.7 | 1.76× faster |
| size | 1,024 elements | 181.2 | 102.7 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,605.5 | 1,474.6 | 1.77× faster |
| fmax | 3 elements | 301.5 | 170.5 | 1.77× faster |
| subtract | 1,024 elements | 477.4 | 269.8 | 1.77× faster |
| arcsin | 3 elements | 271.8 | 153.5 | 1.77× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 691.8 | 390.6 | 1.77× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,338.5 | 754.8 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,220.0 | 17,040.0 | 1.77× faster |
| sinh | 3 elements | 274.0 | 154.3 | 1.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 700.8 | 394.5 | 1.78× faster |
| arctan | 3 elements | 273.3 | 153.5 | 1.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 685.5 | 384.4 | 1.78× faster |
| square | 3 elements | 265.2 | 148.7 | 1.78× faster |
| 3D vector component-wise division | pre-existing rows | 256.3 | 143.7 | 1.78× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 287.0 | 160.8 | 1.78× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 630.0 | 352.5 | 1.79× faster |
| Arguments: empty like shape | 8 × 3, float64 | 256.7 | 143.5 | 1.79× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 290.8 | 162.5 | 1.79× faster |
| right shift | 3 elements | 249.0 | 138.9 | 1.79× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,353.9 | 1,311.7 | 1.79× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 302,660.3 | 168,400.0 | 1.80× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 334.7 | 186.0 | 1.80× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,568.4 | 1,427.3 | 1.80× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 292.3 | 162.2 | 1.80× faster |
| expm1 | 3 elements | 269.0 | 149.2 | 1.80× faster |
| Column-major output: less | 16 × 8, float64, transposed | 344.0 | 190.5 | 1.81× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 660.5 | 365.2 | 1.81× faster |
| fmin.different | 3 elements | 272.2 | 150.5 | 1.81× faster |
| log1p | 3 elements | 275.3 | 152.2 | 1.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 661.3 | 365.6 | 1.81× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 281.8 | 155.5 | 1.81× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 344.8 | 190.2 | 1.81× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 343.0 | 189.2 | 1.81× faster |
| 2D vector component-wise division | pre-existing rows | 256.1 | 141.2 | 1.81× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 712.5 | 390.2 | 1.83× faster |
| empty like | 3 elements | 210.2 | 115.0 | 1.83× faster |
| squared length | 128 values, packed bool | 196.0 | 107.2 | 1.83× faster |
| Array method: prod | 1,024 elements | 1,698.7 | 929.0 | 1.83× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 707.0 | 385.9 | 1.83× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 345.5 | 188.0 | 1.84× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 344.7 | 187.2 | 1.84× faster |
| exp | 3 elements | 267.5 | 145.2 | 1.84× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,779.6 | 2,050.7 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,404.3 | 1,303.9 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 939.8 | 508.3 | 1.85× faster |
| Array method: flatten | 3 elements | 165.8 | 89.6 | 1.85× faster |
| full | 1,024 elements | 673.0 | 363.5 | 1.85× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 784.0 | 423.4 | 1.85× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 838.5 | 452.5 | 1.85× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 783.6 | 422.7 | 1.85× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 460.9 | 248.4 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 699.2 | 376.6 | 1.86× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 396.5 | 213.5 | 1.86× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 794.1 | 427.0 | 1.86× faster |
| log10 | 3 elements | 271.8 | 146.0 | 1.86× faster |
| Output reuse: rint **Below 2.0×** | 8 × 3, float64 | 200.8 | 107.7 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,157.4 | 1,156.6 | 1.87× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 724.6 | 388.3 | 1.87× faster |
| unique: return counts | 512 elements | 7,170.0 | 3,840.0 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,910.9 | 3,163.3 | 1.87× faster |
| signbit | 3 elements | 265.5 | 142.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,545.3 | 1,893.0 | 1.87× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 675.8 | 360.2 | 1.88× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,209.4 | 1,177.5 | 1.88× faster |
| arctan2 | 3 elements | 267.0 | 142.0 | 1.88× faster |
| Array method: copy | 3 elements | 163.5 | 86.9 | 1.88× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 716.2 | 380.5 | 1.88× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 400.7 | 212.8 | 1.88× faster |
| isscalar | 3 elements | 443.5 | 235.5 | 1.88× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,259.3 | 7,570.7 | 1.88× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 356.0 | 189.0 | 1.88× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 715.8 | 380.0 | 1.88× faster |
| log2 | 3 elements | 268.8 | 142.5 | 1.89× faster |
| isfinite | 3 elements | 266.2 | 141.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 460.9 | 243.8 | 1.89× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 718.7 | 379.5 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,295.0 | 4,380.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,599.9 | 1,900.0 | 1.89× faster |
| log | 3 elements | 269.5 | 142.2 | 1.90× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 723.5 | 381.5 | 1.90× faster |
| isinf | 3 elements | 266.7 | 140.5 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,535.9 | 1,860.5 | 1.90× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 723.0 | 380.0 | 1.90× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 867.2 | 455.2 | 1.91× faster |
| unique | 1,024 elements | 12,306.5 | 6,457.4 | 1.91× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 814.1 | 427.0 | 1.91× faster |
| Array method: flatten | 1,024 elements | 336.3 | 176.3 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 962.7 | 504.5 | 1.91× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 252.0 | 132.0 | 1.91× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 205.7 | 107.7 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,142.2 | 1,121.1 | 1.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 241.9 | 126.4 | 1.91× faster |
| Array method: astype | 3 elements | 206.5 | 107.9 | 1.91× faster |
| isscalar | 1,024 elements | 445.2 | 232.5 | 1.91× faster |
| isnan | 3 elements | 271.0 | 141.5 | 1.92× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 728.3 | 380.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,450.0 | 1,800.0 | 1.92× faster |
| Array method: copy | 1,024 elements | 334.4 | 174.0 | 1.92× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 748.4 | 389.1 | 1.92× faster |
| 2D logical or with broadcast output **Below 2.0×** | 8 × 3, int64/int64, reversed inputs, strided output | 539.8 | 279.3 | 1.93× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,301.8 | 1,190.3 | 1.93× faster |
| linspace: dtype=float64 | 512 samples | 3,230.0 | 1,670.0 | 1.93× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 471.9 | 243.8 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| sum | 16,384 values, packed bool | 5,852.3 | 3,018.3 | 1.94× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 725.4 | 373.8 | 1.94× faster |
| integer operator.add | 1,024 elements, int64 | 480.4 | 247.1 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| ndim | 3 elements | 151.7 | 78.0 | 1.94× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 826.6 | 425.0 | 1.94× faster |
| logical and | 3 elements | 253.0 | 129.7 | 1.95× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 829.3 | 425.0 | 1.95× faster |
| ndim | 1,024 elements | 152.5 | 78.0 | 1.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,773.3 | 906.5 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 825.8 | 421.5 | 1.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 706.2 | 360.2 | 1.96× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 827.3 | 421.9 | 1.96× faster |
| square | 1,024 elements | 457.0 | 233.0 | 1.96× faster |
| where | 1,024 elements | 1,098.0 | 558.8 | 1.96× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 756.6 | 384.4 | 1.97× faster |
| nanmax | 1,024 elements, finite/NaN | 1,784.7 | 906.7 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,560.0 | 17,040.0 | 1.97× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,987.1 | 1,006.2 | 1.97× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 326.5 | 165.3 | 1.98× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,368.7 | 1,198.0 | 1.98× faster |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,979.7 | 1,000.8 | 1.98× faster |
| degrees | 3 elements | 228.6 | 115.5 | 1.98× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,374.6 | 1,198.4 | 1.98× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,374.2 | 1,197.7 | 1.98× faster |
| rad2deg | 3 elements | 229.2 | 115.6 | 1.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 677.7 | 341.4 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 248.2 | 125.0 | 1.99× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 7,499.9 | 1.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 7,499.9 | 1.99× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 533.5 | 268.5 | 1.99× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,377.0 | 1,195.3 | 1.99× faster |
| floor | 3 elements | 233.4 | 117.3 | 1.99× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 34,015.0 | 17,080.0 | 1.99× faster |
| radians | 3 elements | 227.6 | 114.2 | 1.99× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,373.4 | 1,188.3 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 719.5 | 360.2 | 2.00× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 333.2 | 166.8 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 655.5 | 328.1 | 2.00× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,585.5 | 1,293.7 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.0 | 155.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| deg2rad | 3 elements | 228.4 | 114.1 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,260.9 | 1,128.5 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,380.9 | 1,186.7 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 683.6 | 340.6 | 2.01× faster |
| rint | 3 elements | 259.0 | 129.0 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 685.9 | 341.4 | 2.01× faster |
| integer operator.power | 3 elements, int64 | 263.2 | 131.0 | 2.01× faster |
| integer operator.add | 3 elements, int64 | 261.1 | 129.9 | 2.01× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,734.4 | 1,360.2 | 2.01× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 440.3 | 219.0 | 2.01× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 540.6 | 268.8 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 687.1 | 341.4 | 2.01× faster |
| full like | 1,024 elements | 827.2 | 411.0 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 7,450.0 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 7,400.1 | 2.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,500.0 | 7,199.9 | 2.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,500.0 | 7,199.9 | 2.01× faster |
| operator.floordiv | 3 elements | 259.2 | 128.7 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,739.1 | 1,359.4 | 2.01× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 365,481.0 | 181,272.5 | 2.02× faster |
| fromiter | 3 elements | 382.5 | 189.7 | 2.02× faster |
| Output reuse: invert | 512 × 3, int64 | 411.5 | 204.0 | 2.02× faster |
| hypot | 3 elements | 251.1 | 124.4 | 2.02× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,046.7 | 7,452.5 | 2.02× faster |
| ceil | 3 elements | 230.9 | 114.3 | 2.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 659.8 | 326.6 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,980.9 | 978.1 | 2.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 7,100.1 | 2.03× faster |
| array | 3 elements | 218.4 | 107.5 | 2.03× faster |
| operator.divmod | 3 elements | 567.6 | 279.1 | 2.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 693.0 | 340.6 | 2.03× faster |
| integer operator.power | 1,024 elements, int64 | 1,306.7 | 641.9 | 2.04× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 442.3 | 217.2 | 2.04× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 541.0 | 265.6 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,302.7 | 1,618.0 | 2.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,500.0 | 7,100.1 | 2.04× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,171.5 | 1,059.5 | 2.05× faster |
| Output reuse: degrees | 8 × 3, float64 | 218.7 | 106.5 | 2.05× faster |
| Output reuse: amin | 512 × 3, float64 | 9,222.0 | 4,489.0 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 720.7 | 350.0 | 2.06× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 545.3 | 264.8 | 2.06× faster |
| concatenate | 3 elements | 421.8 | 204.8 | 2.06× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 545.7 | 264.8 | 2.06× faster |
| Column-major output: add | 16 × 8, int64, transposed | 356.8 | 173.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,125.0 | 3,930.0 | 2.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 541.4 | 261.7 | 2.07× faster |
| operator.left shift | 3 elements | 261.0 | 126.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,399.9 | 2,600.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,600.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,600.0 | 2.08× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,968.7 | 5,279.5 | 2.08× faster |
| copysign | 3 elements | 285.0 | 137.0 | 2.08× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 543.7 | 261.3 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 687.5 | 329.7 | 2.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,391.8 | 1,624.2 | 2.09× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 534.0 | 255.5 | 2.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 542.2 | 259.4 | 2.09× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 440.0 | 2.09× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 534.5 | 255.5 | 2.09× faster |
| bitwise not | 3 elements | 228.9 | 109.4 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 677.7 | 323.4 | 2.10× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 205.0 | 2.10× faster |
| operator.right shift | 3 elements | 261.6 | 124.6 | 2.10× faster |
| integer negative | 3 elements, int64 | 229.9 | 109.5 | 2.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 536.7 | 255.5 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,980.1 | 942.2 | 2.10× faster |
| invert | 3 elements | 229.5 | 109.2 | 2.10× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 723.0 | 343.7 | 2.10× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 789.5 | 375.2 | 2.10× faster |
| Output reuse: vecdot | 8 × 3, float64 | 518.3 | 246.3 | 2.10× faster |
| bitwise invert | 3 elements | 230.3 | 109.4 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 520.3 | 246.8 | 2.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,680.0 | 6,005.0 | 2.11× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,044.5 | 968.0 | 2.11× faster |
| integer negative | 1,024 elements, int64 | 403.5 | 191.0 | 2.11× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,127.2 | 533.5 | 2.11× faster |
| integer abs | 3 elements, int64 | 230.9 | 109.2 | 2.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 539.1 | 254.7 | 2.12× faster |
| shape | 1,024 elements | 165.8 | 78.3 | 2.12× faster |
| shape | 3 elements | 165.3 | 78.0 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 585.0 | 2.12× faster |
| result type | 1,024 elements | 143.4 | 67.6 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 704.3 | 332.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 545.3 | 257.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 544.5 | 256.6 | 2.12× faster |
| integer absolute | 3 elements, int64 | 232.5 | 109.5 | 2.12× faster |
| logical not | 3 elements | 230.3 | 108.4 | 2.12× faster |
| normalize | 1,024 elements | 1,915.8 | 901.6 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 544.9 | 256.3 | 2.13× faster |
| result type | 3 elements | 143.6 | 67.5 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 1,977.7 | 928.5 | 2.13× faster |
| arccos | 3 elements | 235.9 | 110.6 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,499.9 | 2.13× faster |
| integer power | 1,024 elements, int64 | 1,290.7 | 604.3 | 2.14× faster |
| empty like | 1,024 elements | 235.3 | 110.0 | 2.14× faster |
| trunc | 3 elements | 265.5 | 124.0 | 2.14× faster |
| Output reuse: logical not | 8 × 3, float64 | 210.5 | 98.2 | 2.14× faster |
| integer pow | 1,024 elements, int64 | 1,296.1 | 604.3 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 699.2 | 325.8 | 2.15× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,805.0 | 840.0 | 2.15× faster |
| integer subtract | 1,024 elements, int64 | 462.6 | 214.8 | 2.15× faster |
| where(condition): 1d | 8 elements | 280.0 | 130.0 | 2.15× faster |
| integer divmod | 3 elements, int64 | 568.8 | 263.8 | 2.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 687.1 | 318.0 | 2.16× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 303.7 | 140.5 | 2.16× faster |
| ones like | 1,024 elements | 969.5 | 448.2 | 2.16× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 441.8 | 204.2 | 2.16× faster |
| tan | 3 elements | 235.2 | 108.7 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,442.2 | 1,128.1 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 543.7 | 250.8 | 2.17× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 362.5 | 167.2 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,119.5 | 1,438.3 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 522.5 | 240.8 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,539.0 | 1,630.5 | 2.17× faster |
| Arguments: fromiter count | 8 Python integers | 479.2 | 220.5 | 2.17× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 667.3 | 307.0 | 2.17× faster |
| integer operator.remainder | 3 elements, int64 | 259.7 | 119.4 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 523.2 | 240.3 | 2.18× faster |
| cos | 3 elements | 232.8 | 106.8 | 2.18× faster |
| bitwise and | 1,024 elements | 464.7 | 213.1 | 2.18× faster |
| squared length | 128 values, stepped bool | 244.5 | 112.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,546.0 | 1,624.0 | 2.18× faster |
| sin | 3 elements | 238.4 | 109.1 | 2.19× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 582.7 | 266.5 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,448.3 | 1,576.3 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,443.8 | 1,573.0 | 2.19× faster |
| bitwise or | 1,024 elements | 469.8 | 214.2 | 2.19× faster |
| linalg.norm | 1,024 elements | 1,216.7 | 554.5 | 2.19× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 460.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 522.2 | 237.5 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,285.2 | 1,491.8 | 2.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 726.6 | 329.7 | 2.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 696.5 | 316.0 | 2.20× faster |
| bitwise xor | 1,024 elements | 470.9 | 213.5 | 2.21× faster |
| round.decimals | 3 elements | 1,462.8 | 663.2 | 2.21× faster |
| Output reuse: amax | 512 × 3, float64 | 9,249.0 | 4,190.2 | 2.21× faster |
| Output reuse: radians | 8 × 3, float64 | 219.7 | 99.5 | 2.21× faster |
| around.decimals | 3 elements | 1,488.7 | 674.0 | 2.21× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,251.2 | 6,903.3 | 2.21× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,450.0 | 1,560.0 | 2.21× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 559.7 | 253.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,137.1 | 965.6 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 526.3 | 237.5 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 544.5 | 245.3 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 751.2 | 338.3 | 2.22× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 371.9 | 167.2 | 2.22× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,061.0 | 7,218.7 | 2.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 339.5 | 152.5 | 2.23× faster |
| Arguments: astype dtype | 8 × 3, float64 | 232.0 | 104.0 | 2.23× faster |
| integer operator.negative | 1,024 elements, int64 | 416.4 | 185.9 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 533.5 | 238.0 | 2.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 687.5 | 306.6 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 750.0 | 334.4 | 2.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 731.2 | 325.8 | 2.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,654.0 | 1,628.0 | 2.24× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 547.3 | 243.8 | 2.24× faster |
| reshape | 1,024 elements | 450.5 | 200.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 799.9 | 2.25× faster |
| transpose | 1 × 3 | 285.0 | 126.5 | 2.25× faster |
| transpose | 16 × 64 | 286.2 | 127.0 | 2.25× faster |
| logical xor | 3 elements | 248.8 | 110.3 | 2.26× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,254.7 | 554.5 | 2.26× faster |
| Arguments: interp period | 512 elements | 10,705.0 | 4,730.0 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,247.3 | 1,434.4 | 2.26× faster |
| integer positive | 1,024 elements, int64 | 418.3 | 184.6 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 750.0 | 2.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 325.0 | 143.3 | 2.27× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 379.7 | 167.2 | 2.27× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 568.0 | 249.5 | 2.28× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 470.0 | 2.28× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,000.5 | 1,316.5 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,114.1 | 1,364.5 | 2.28× faster |
| positive | 3 elements | 229.6 | 100.6 | 2.28× faster |
| integer multiply | 1,024 elements, int64 | 761.1 | 332.6 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,083.2 | 910.2 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,113.7 | 1,360.2 | 2.29× faster |
| unravel index | 3 elements | 500.3 | 218.5 | 2.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,330.0 | 5,380.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.4 | 286.7 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.0 | 236.7 | 2.29× faster |
| integer positive | 3 elements, int64 | 231.1 | 100.7 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 740.6 | 322.7 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,082.8 | 907.4 | 2.30× faster |
| sqrt | 3 elements | 226.8 | 98.8 | 2.30× faster |
| maximum | 3 elements | 253.0 | 110.2 | 2.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 724.6 | 315.6 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,070.3 | 901.6 | 2.30× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 321.5 | 140.0 | 2.30× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,470.0 | 5,430.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 494.0 | 215.0 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,087.9 | 908.6 | 2.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 657.0 | 285.9 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 585.5 | 254.7 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,078.1 | 903.1 | 2.30× faster |
| linspace: retstep=True | 512 samples | 3,015.0 | 1,310.0 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 544.1 | 236.3 | 2.30× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 545.3 | 236.7 | 2.30× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 544.0 | 236.0 | 2.31× faster |
| sign | 3 elements | 234.4 | 101.6 | 2.31× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 586.7 | 254.3 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 495.0 | 214.5 | 2.31× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 716.4 | 310.2 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 784.8 | 339.8 | 2.31× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.9 | 236.7 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 547.3 | 236.7 | 2.31× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,306.5 | 2,727.2 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,083.0 | 3,494.8 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 494.5 | 213.8 | 2.31× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 303.0 | 131.0 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 587.9 | 253.9 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 684.4 | 295.3 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 538.7 | 232.4 | 2.32× faster |
| fabs | 3 elements | 265.8 | 114.5 | 2.32× faster |
| Array protocol: unpickle | 3 int64 elements | 1,953.3 | 841.1 | 2.32× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 546.5 | 235.2 | 2.32× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 527.5 | 227.0 | 2.32× faster |
| minimum | 3 elements | 253.2 | 108.8 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 236.7 | 2.33× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 567.5 | 243.5 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 548.8 | 235.2 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,347.3 | 1,005.5 | 2.33× faster |
| integer operator.subtract | 1,024 elements, int64 | 473.6 | 202.7 | 2.34× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 370,820.7 | 158,590.0 | 2.34× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,830.0 | 1,210.0 | 2.34× faster |
| Output reuse: add | 512 × 3, float64 | 580.8 | 248.3 | 2.34× faster |
| negative | 3 elements | 235.1 | 100.5 | 2.34× faster |
| logical or | 3 elements | 252.9 | 108.1 | 2.34× faster |
| concatenate | 1,024 elements | 879.5 | 375.7 | 2.34× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,282.0 | 23,583.8 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,348.8 | 1,001.2 | 2.35× faster |
| absolute | 3 elements | 237.5 | 101.1 | 2.35× faster |
| Arguments: tobytes order | 8 × 3, float64 | 245.7 | 104.5 | 2.35× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 538.3 | 228.9 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 595.3 | 253.1 | 2.35× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,409.0 | 6,124.5 | 2.35× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 638.3 | 271.1 | 2.35× faster |
| abs | 3 elements | 237.9 | 101.0 | 2.36× faster |
| arange | 1,024 elements | 445.2 | 188.9 | 2.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,599.9 | 2,800.0 | 2.36× faster |
| Output reuse: sign | 8 × 3, float64 | 217.0 | 92.0 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 237.6 | 100.7 | 2.36× faster |
| Output reuse: signbit | 8 × 3, float64 | 205.3 | 87.0 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 540.2 | 228.9 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 542.2 | 229.7 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,312.9 | 2.36× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,583.5 | 7,021.0 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 603.5 | 255.5 | 2.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 542.6 | 229.7 | 2.36× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 358.0 | 151.5 | 2.36× faster |
| 2D vector absolute value | pre-existing rows | 237.0 | 100.2 | 2.37× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,320.7 | 1,402.7 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 634.8 | 268.0 | 2.37× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 544.1 | 229.7 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 503.5 | 212.5 | 2.37× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 548.4 | 231.2 | 2.37× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 428.2 | 180.5 | 2.37× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,143.5 | 1,745.5 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 634.4 | 267.2 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 411,875.3 | 173,403.7 | 2.38× faster |
| count nonzero | 3 elements | 219.5 | 92.3 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 544.5 | 228.9 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 729.3 | 306.3 | 2.38× faster |
| integer minimum | 3 elements, int64 | 247.6 | 103.9 | 2.38× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 549.6 | 230.5 | 2.38× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 309.5 | 129.8 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 650.0 | 2.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 544.9 | 228.1 | 2.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,700.0 | 2.39× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 543.0 | 227.3 | 2.39× faster |
| integer maximum | 3 elements, int64 | 247.3 | 103.5 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,469.5 | 5,214.0 | 2.39× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 641.8 | 268.0 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 596.9 | 249.2 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 614.1 | 256.3 | 2.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 698.4 | 291.4 | 2.40× faster |
| bool | scalar 1,024 | 184.2 | 76.8 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.4 | 228.5 | 2.40× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 486.5 | 202.4 | 2.40× faster |
| bincount | 3 elements | 276.5 | 115.0 | 2.40× faster |
| Output reuse: subtract | 512 × 3, float64 | 579.3 | 240.8 | 2.41× faster |
| prod | 1,024 elements | 2,152.0 | 894.0 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 705.5 | 293.0 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,153.5 | 1,308.6 | 2.41× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 595.3 | 246.9 | 2.41× faster |
| Output reuse: multiply | 512 × 3, float64 | 581.8 | 241.3 | 2.41× faster |
| Output reuse: isfinite | 8 × 3, float64 | 211.0 | 87.5 | 2.41× faster |
| linspace: dtype=bool | 512 samples | 3,690.0 | 1,530.0 | 2.41× faster |
| Array protocol: pickle | 3 int64 elements | 3,113.2 | 1,290.4 | 2.41× faster |
| Output reuse: sqrt | 8 × 3, float64 | 201.7 | 83.5 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 602.0 | 249.2 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 424.1 | 175.5 | 2.42× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 490.9 | 202.9 | 2.42× faster |
| bool | scalar 3 | 186.5 | 77.0 | 2.42× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 400.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.4 | 225.8 | 2.43× faster |
| integer operator.multiply | 1,024 elements, int64 | 773.4 | 318.3 | 2.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.2 | 271.5 | 2.43× faster |
| frombuffer.offset | 1,024 elements | 334.5 | 137.5 | 2.43× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 704.7 | 289.5 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 635.5 | 260.9 | 2.44× faster |
| frombuffer.offset | 3 elements | 335.2 | 137.5 | 2.44× faster |
| operator.xor | 1,024 elements | 493.2 | 202.3 | 2.44× faster |
| Output reuse: isinf | 8 × 3, float64 | 211.7 | 86.8 | 2.44× faster |
| column stack | 1,024 elements | 2,243.8 | 919.5 | 2.44× faster |
| arange | 3 elements | 259.9 | 106.5 | 2.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 688.3 | 281.3 | 2.45× faster |
| Output reuse: concatenate | 8 × 3, float64 | 520.0 | 212.5 | 2.45× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 660.9 | 269.5 | 2.45× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 610.9 | 248.4 | 2.46× faster |
| linspace: dtype=int64 | 512 samples | 4,035.0 | 1,640.0 | 2.46× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 390.0 | 2.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 655.9 | 266.4 | 2.46× faster |
| reshape | 3 elements | 450.5 | 182.7 | 2.47× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 654.3 | 265.2 | 2.47× faster |
| Output reuse: isnan | 8 × 3, float64 | 211.0 | 85.5 | 2.47× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,009.0 | 408.2 | 2.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 338.7 | 137.0 | 2.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 2,400.0 | 2.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,600.0 | 2.48× faster |
| Output reuse: sum | 512 × 3, float64 | 4,075.0 | 1,641.0 | 2.48× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,420.5 | 12,248.5 | 2.48× faster |
| Array method: min | 3 elements | 373.3 | 150.3 | 2.48× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 811.8 | 325.8 | 2.49× faster |
| integer operator.invert | 3 elements, int64 | 242.0 | 97.1 | 2.49× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 639.1 | 256.3 | 2.49× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,207.8 | 885.2 | 2.49× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 535.9 | 214.8 | 2.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 688.3 | 275.8 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,215.2 | 887.5 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 639.8 | 256.3 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 244.2 | 97.8 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,211.3 | 884.0 | 2.50× faster |
| fliplr | 3 elements | 271.5 | 108.5 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,210.2 | 883.2 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,215.6 | 885.2 | 2.50× faster |
| isclose | 1,024 elements | 10,750.0 | 4,292.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,933.2 | 771.5 | 2.51× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 539.8 | 215.2 | 2.51× faster |
| fliplr | 1,024 elements | 273.2 | 108.7 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,223.8 | 884.0 | 2.52× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.5 | 155.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,194.9 | 871.1 | 2.52× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 387.5 | 153.5 | 2.52× faster |
| Output reuse: floor | 8 × 3, float64 | 206.5 | 81.8 | 2.52× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 559.7 | 221.5 | 2.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 546.9 | 216.4 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 546.9 | 216.4 | 2.53× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 545.3 | 215.6 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 521.7 | 206.0 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 520.0 | 205.2 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,599.9 | 2,600.0 | 2.54× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 550.0 | 216.4 | 2.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 641.0 | 251.6 | 2.55× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 643.4 | 252.3 | 2.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 749.2 | 293.7 | 2.55× faster |
| atleast 1d | 3 elements | 226.0 | 88.5 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 603.5 | 236.3 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 602.7 | 235.9 | 2.55× faster |
| Output reuse: ceil | 8 × 3, float64 | 205.7 | 80.5 | 2.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 639.5 | 250.0 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 603.9 | 235.9 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| Arguments: bincount weights | 8 elements | 359.7 | 140.5 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 700.4 | 273.4 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 605.5 | 236.3 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 532.8 | 207.8 | 2.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 549.2 | 214.1 | 2.57× faster |
| Output reuse: invert | 8 × 3, int64 | 205.5 | 80.0 | 2.57× faster |
| integer less equal | 3 elements, int64 | 247.9 | 96.5 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 534.0 | 207.8 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 608.6 | 236.7 | 2.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 699.9 | 2.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,545.0 | 600.0 | 2.58× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 611.7 | 237.5 | 2.58× faster |
| diagonal | 1 × 3 | 456.0 | 177.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 642.6 | 249.2 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 608.6 | 235.9 | 2.58× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,757.3 | 6,104.2 | 2.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,199.9 | 2,400.0 | 2.58× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 609.4 | 235.9 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 611.7 | 236.7 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 612.1 | 236.7 | 2.59× faster |
| Array method: all | 1,024 elements | 1,126.7 | 435.3 | 2.59× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.2 | 212.5 | 2.59× faster |
| Output reuse: hypot | 8 × 3, float64 | 405.0 | 156.0 | 2.60× faster |
| atleast 1d | 1,024 elements | 229.0 | 88.2 | 2.60× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 548.0 | 210.9 | 2.60× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 211.3 | 2.60× faster |
| integer equal | 3 elements, int64 | 247.7 | 95.3 | 2.60× faster |
| integer less | 3 elements, int64 | 248.0 | 95.4 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 615.6 | 236.7 | 2.60× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.8 | 211.7 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 532.0 | 204.3 | 2.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,999.9 | 2,300.0 | 2.61× faster |
| integer subtract | 3 elements, int64 | 246.2 | 94.3 | 2.61× faster |
| copy | 1,024 elements | 500.5 | 191.7 | 2.61× faster |
| integer pow | 3 elements, int64 | 246.9 | 94.5 | 2.61× faster |
| integer greater equal | 3 elements, int64 | 250.3 | 95.8 | 2.61× faster |
| integer power | 3 elements, int64 | 246.7 | 94.4 | 2.61× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 551.2 | 210.9 | 2.61× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.8 | 236.7 | 2.61× faster |
| integer greater | 3 elements, int64 | 250.0 | 95.6 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| take | 1,024 elements | 2,484.0 | 949.5 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 642.2 | 245.3 | 2.62× faster |
| array equal | 1,024 elements | 1,320.0 | 503.7 | 2.62× faster |
| Output reuse: positive | 8 × 3, float64 | 210.5 | 80.3 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 647.3 | 246.9 | 2.62× faster |
| Array method: max | 3 elements | 375.9 | 143.3 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 645.7 | 246.1 | 2.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 612.5 | 232.8 | 2.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 555.1 | 210.9 | 2.63× faster |
| integer operator.positive | 3 elements, int64 | 238.9 | 90.7 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 537.9 | 203.9 | 2.64× faster |
| Output reuse: negative | 8 × 3, float64 | 209.2 | 79.3 | 2.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,650.0 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 688.3 | 260.5 | 2.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: abs | 8 × 3, float64 | 209.7 | 79.3 | 2.64× faster |
| integer multiply | 3 elements, int64 | 248.9 | 94.1 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.1 | 2,600.0 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 651.2 | 245.3 | 2.65× faster |
| integer true divide | 1,024 elements, int64 | 1,669.1 | 628.4 | 2.66× faster |
| not equal | 3 elements | 255.5 | 96.1 | 2.66× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 440.0 | 2.66× faster |
| array equiv | 1,024 elements | 1,490.2 | 560.3 | 2.66× faster |
| bitwise and | 3 elements | 247.8 | 93.1 | 2.66× faster |
| bitwise or | 3 elements | 248.9 | 93.5 | 2.66× faster |
| in-place power | 1,024 elements | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,250.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,507.2 | 10,315.2 | 2.67× faster |
| less equal | 3 elements | 256.3 | 96.1 | 2.67× faster |
| bitwise xor | 3 elements | 250.8 | 94.0 | 2.67× faster |
| integer not equal | 3 elements, int64 | 254.7 | 95.4 | 2.67× faster |
| greater | 3 elements | 256.6 | 96.1 | 2.67× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 508.2 | 190.3 | 2.67× faster |
| integer divide | 1,024 elements, int64 | 1,677.0 | 627.9 | 2.67× faster |
| greater equal | 3 elements | 257.4 | 96.2 | 2.68× faster |
| equal | 3 elements | 257.3 | 96.1 | 2.68× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,464.5 | 545.8 | 2.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,650.0 | 2,100.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.1 | 2,600.0 | 2.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| int64 | scalar 1,024 | 202.5 | 75.0 | 2.70× faster |
| intp | scalar 1,024 | 202.5 | 75.0 | 2.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.2 | 189.7 | 2.70× faster |
| less | 3 elements | 259.1 | 95.9 | 2.70× faster |
| atleast 2d | 3 elements | 399.0 | 147.5 | 2.71× faster |
| nonzero | 3 elements | 388.2 | 143.5 | 2.71× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 508.9 | 188.1 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,840.0 | 680.0 | 2.71× faster |
| atleast 2d | 1,024 elements | 400.0 | 147.7 | 2.71× faster |
| Arguments: reshape copy | 512 × 3, float64 | 975.0 | 360.0 | 2.71× faster |
| int64 | scalar 3 | 203.3 | 75.0 | 2.71× faster |
| intp | scalar 3 | 203.3 | 75.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,468.4 | 909.4 | 2.71× faster |
| Output reuse: fmax | 8 × 3, float64 | 351.0 | 129.3 | 2.71× faster |
| 2D vector unary plus | pre-existing rows | 245.5 | 90.4 | 2.72× faster |
| unravel index | 1,024 elements | 1,919.3 | 706.2 | 2.72× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.7 | 187.1 | 2.72× faster |
| 3D vector unary plus | pre-existing rows | 247.0 | 90.5 | 2.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,490.6 | 912.1 | 2.73× faster |
| diagonal | 32 × 32 | 484.3 | 177.3 | 2.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 511.7 | 187.3 | 2.73× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 14,690.3 | 5,374.3 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 649.6 | 237.5 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 650.0 | 237.5 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,489.8 | 909.0 | 2.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 514.4 | 187.8 | 2.74× faster |
| diag | 32 elements | 966.5 | 352.8 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| integer operator.absolute | 3 elements, int64 | 251.5 | 91.4 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 646.1 | 234.4 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.1 | 2,500.0 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 651.2 | 235.9 | 2.76× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,706.1 | 617.7 | 2.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 533.5 | 192.9 | 2.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.9 | 191.9 | 2.77× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,496.5 | 902.3 | 2.77× faster |
| flip | 1,024 elements | 351.5 | 127.0 | 2.77× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 390.0 | 2.77× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,500.4 | 902.3 | 2.77× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 617.0 | 222.5 | 2.77× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,800.3 | 63,028.0 | 2.77× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 580.0 | 2.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 433.6 | 156.1 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 646.9 | 232.8 | 2.78× faster |
| flip | 3 elements | 351.7 | 126.5 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 648.4 | 233.2 | 2.78× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.4 | 182.4 | 2.78× faster |
| Output reuse: minimum | 8 × 3, float64 | 351.5 | 126.3 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 649.2 | 233.2 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.0 | 235.9 | 2.79× faster |
| 3D vector addition | indexed row, tuple as left operand | 526.9 | 189.0 | 2.79× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 1,010.0 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 650.8 | 232.8 | 2.80× faster |
| Output reuse: maximum | 8 × 3, float64 | 354.5 | 126.8 | 2.80× faster |
| matmul | 1,024 elements | 908.9 | 325.0 | 2.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 533.9 | 190.8 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| remainder | 3 elements | 270.1 | 96.4 | 2.80× faster |
| Output reuse: fmin | 8 × 3, float64 | 349.3 | 124.5 | 2.81× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,184.0 | 7,906.5 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,510.9 | 894.5 | 2.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.1 | 2,350.0 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.9 | 232.8 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 654.3 | 232.8 | 2.81× faster |
| 3D vector negation | pre-existing rows | 248.0 | 88.2 | 2.81× faster |
| mod | 3 elements | 270.6 | 96.2 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.9 | 232.0 | 2.82× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,058.8 | 1,083.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 849.9 | 2.82× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,943.5 | 1,042.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,516.4 | 890.2 | 2.83× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 577.7 | 204.3 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,512.1 | 888.3 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,510.5 | 887.5 | 2.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,050.0 | 2.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.7 | 188.1 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,513.7 | 887.5 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,516.4 | 888.3 | 2.83× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,947.6 | 1,392.3 | 2.84× faster |
| squeeze | 1 × 3 | 278.5 | 98.2 | 2.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 537.7 | 189.5 | 2.84× faster |
| allclose | 1,024 elements | 11,980.5 | 4,219.8 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,260.0 | 1,500.0 | 2.84× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 669.3 | 235.5 | 2.84× faster |
| sort | 3 elements, non-monotonic | 587.3 | 206.2 | 2.85× faster |
| Output reuse: add | 8 × 3, float64 | 344.8 | 121.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| Array method: sum | 1,024 elements | 573.3 | 200.1 | 2.87× faster |
| random.rand | 3 elements | 411.2 | 143.5 | 2.87× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 259.5 | 90.5 | 2.87× faster |
| Output reuse: divide | 8 × 3, float64 | 338.5 | 118.0 | 2.87× faster |
| 2D vector negation | pre-existing rows | 250.8 | 87.4 | 2.87× faster |
| Array method: prod | 3 elements | 450.7 | 157.0 | 2.87× faster |
| Output reuse: var | 512 × 3, float64 | 13,259.0 | 4,613.7 | 2.87× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,075.2 | 1,765.5 | 2.87× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.5 | 178.4 | 2.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,290.2 | 3,914.5 | 2.88× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 785.7 | 272.0 | 2.89× faster |
| eye | 32 × 32 | 1,008.7 | 349.0 | 2.89× faster |
| Output reuse: argmin | 8 × 3, float64 | 615.0 | 212.3 | 2.90× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,550.0 | 535.0 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,285.7 | 1,133.8 | 2.90× faster |
| eye | 2 × 2 | 716.7 | 247.0 | 2.90× faster |
| isneginf | 1,024 elements | 1,310.0 | 451.2 | 2.90× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,896.0 | 5,469.3 | 2.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 561.5 | 193.0 | 2.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,699.9 | 2,300.0 | 2.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,699.9 | 2,300.0 | 2.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,699.9 | 2,300.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 655.3 | 224.5 | 2.92× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 538.9 | 184.6 | 2.92× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,924.0 | 999.8 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 2,050.0 | 2.93× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 668.0 | 228.1 | 2.93× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 671.1 | 228.9 | 2.93× faster |
| diag | 3 elements | 745.5 | 254.0 | 2.94× faster |
| outer | 1,024 elements | 7,528.0 | 2,558.8 | 2.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 534.0 | 181.4 | 2.94× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 676.6 | 229.3 | 2.95× faster |
| Arguments: var correction | 512 × 3, float64 | 13,245.0 | 4,485.0 | 2.95× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,672.8 | 59,368.5 | 2.96× faster |
| Array method: astype | 1,024 elements | 634.7 | 214.1 | 2.96× faster |
| Array method: any | 3 elements | 748.8 | 252.5 | 2.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 681.3 | 229.7 | 2.97× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,706.6 | 911.3 | 2.97× faster |
| column stack | 3 elements | 1,283.2 | 432.0 | 2.97× faster |
| copy | 3 elements | 321.0 | 108.0 | 2.97× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.3 | 208.5 | 2.98× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,692.0 | 568.7 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,400.0 | 4,500.0 | 2.98× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,693.0 | 902.3 | 2.98× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,317.5 | 7,474.0 | 2.99× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,701.6 | 904.3 | 2.99× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,295.0 | 4,450.0 | 2.99× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,281.6 | 1,096.9 | 2.99× faster |
| Output reuse: multiply | 8 × 3, float64 | 344.5 | 115.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 676.0 | 225.5 | 3.00× faster |
| 2D vector subtraction | existing row, tuple as right operand | 417.5 | 139.2 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,697.7 | 899.2 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 699.9 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 701.2 | 233.6 | 3.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 345.5 | 115.0 | 3.00× faster |
| isclose | 128 × 128, strided int64, broadcast column | 51,283.2 | 17,016.0 | 3.01× faster |
| divmod | 3 elements | 574.9 | 190.7 | 3.01× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,698.0 | 894.9 | 3.01× faster |
| squared distance | 1,024 elements | 1,348.1 | 446.6 | 3.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 3,944.5 | 1,305.0 | 3.02× faster |
| Output reuse: fabs | 8 × 3, float64 | 234.3 | 77.5 | 3.02× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,690.0 | 558.7 | 3.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 421.7 | 138.7 | 3.04× faster |
| Arguments: index tuple | 512 × 3, float64 | 915.0 | 300.0 | 3.05× faster |
| matmul | 3 elements | 471.3 | 154.5 | 3.05× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,431.0 | 467.8 | 3.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 420.9 | 137.4 | 3.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 419.2 | 136.7 | 3.07× faster |
| Arguments: index tuple | 8 × 3, float64 | 895.5 | 291.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,600.0 | 3.08× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,725.5 | 559.3 | 3.09× faster |
| Output reuse: std | 512 × 3, float64 | 13,772.5 | 4,451.7 | 3.09× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,683.0 | 5,390.8 | 3.09× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,920.0 | 620.0 | 3.10× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,436.0 | 8,533.5 | 3.10× faster |
| 2D vector addition | existing row, tuple as left operand | 423.3 | 136.5 | 3.10× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,524.7 | 6,587.0 | 3.12× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,725.5 | 553.5 | 3.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,401.6 | 1,089.8 | 3.12× faster |
| 2D vector addition | existing row, tuple as right operand | 422.8 | 135.3 | 3.12× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 813.3 | 259.7 | 3.13× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.2 | 132.0 | 3.15× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.6 | 141.2 | 3.16× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,400.0 | 3.16× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,707.7 | 539.8 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,699.9 | 1,800.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| operator.xor | 3 elements | 262.9 | 82.9 | 3.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,450.0 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,927.7 | 921.9 | 3.18× faster |
| integer operator.bitwise or | 3 elements, int64 | 262.0 | 82.5 | 3.18× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 597.2 | 188.0 | 3.18× faster |
| integer operator.less equal | 3 elements, int64 | 264.4 | 83.2 | 3.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.2 | 140.3 | 3.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,750.0 | 4,320.0 | 3.18× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,743.5 | 547.3 | 3.19× faster |
| integer operator.subtract | 3 elements, int64 | 259.0 | 81.3 | 3.19× faster |
| 3D vector subtraction | existing row, tuple as left operand | 445.6 | 139.5 | 3.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 442.5 | 138.5 | 3.19× faster |
| integer operator.equal | 3 elements, int64 | 263.3 | 82.4 | 3.20× faster |
| repeat | 1,024 elements | 1,665.2 | 520.7 | 3.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| integer operator.less | 3 elements, int64 | 263.7 | 82.4 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,890.0 | 4,330.0 | 3.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,820.3 | 878.9 | 3.21× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,370.0 | 1,360.0 | 3.21× faster |
| integer operator.not equal | 3 elements, int64 | 264.9 | 82.4 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,824.2 | 878.1 | 3.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,946.1 | 915.6 | 3.22× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 831.2 | 258.2 | 3.22× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,827.0 | 878.1 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,823.4 | 875.8 | 3.22× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,833.2 | 878.5 | 3.23× faster |
| operator.matmul | 1,024 elements | 934.8 | 289.7 | 3.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 266.2 | 82.4 | 3.23× faster |
| Arguments: std correction | 512 × 3, float64 | 13,990.0 | 4,330.0 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,841.4 | 878.9 | 3.23× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.1 | 3,400.0 | 3.24× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 432.7 | 133.7 | 3.24× faster |
| 3D vector addition | existing row, tuple as left operand | 446.9 | 137.8 | 3.24× faster |
| integer operator.greater equal | 3 elements, int64 | 267.4 | 82.4 | 3.25× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 925.0 | 285.0 | 3.25× faster |
| diff | 3 elements | 1,296.5 | 399.3 | 3.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 716.8 | 220.3 | 3.25× faster |
| integer operator.multiply | 3 elements, int64 | 260.0 | 79.9 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 664.1 | 203.9 | 3.26× faster |
| integer true divide | 3 elements, int64 | 522.0 | 160.1 | 3.26× faster |
| integer operator.greater | 3 elements, int64 | 268.7 | 82.4 | 3.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 724.6 | 221.1 | 3.28× faster |
| Arguments: unique equal nan | 512 elements | 7,670.0 | 2,340.0 | 3.28× faster |
| integer divide | 3 elements, int64 | 525.9 | 160.3 | 3.28× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 647.2 | 197.2 | 3.28× faster |
| linalg.det | 32 × 32 | 6,397.1 | 1,945.2 | 3.29× faster |
| array equiv | 3 elements | 1,067.2 | 324.5 | 3.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,001.2 | 911.7 | 3.29× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 420.8 | 127.5 | 3.30× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,983.6 | 903.5 | 3.30× faster |
| 3D vector addition | existing row, tuple as right operand | 452.2 | 136.8 | 3.31× faster |
| Arguments: searchsorted right | 8 elements | 616.5 | 186.5 | 3.31× faster |
| determinant | 32 × 32 | 6,405.7 | 1,930.3 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,650.0 | 1,700.0 | 3.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,989.5 | 899.2 | 3.32× faster |
| trace | 32 × 32 | 727.8 | 218.5 | 3.33× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,123.7 | 937.2 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 150.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 449.9 | 3.33× faster |
| diff | 1,024 elements | 1,574.5 | 471.8 | 3.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,996.9 | 898.0 | 3.34× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,200.0 | 3.34× faster |
| cumprod | 1,024 elements | 4,272.4 | 1,277.2 | 3.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,977.3 | 590.6 | 3.35× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,712.7 | 511.2 | 3.35× faster |
| ravel multi index | 3 elements | 624.0 | 186.0 | 3.35× faster |
| rollaxis | 1 × 3 | 515.2 | 153.5 | 3.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| vstack | 1,024 elements | 1,860.0 | 554.0 | 3.36× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,709.3 | 507.3 | 3.37× faster |
| rollaxis | 16 × 64 | 515.7 | 153.0 | 3.37× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,225.0 | 660.0 | 3.37× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 436.6 | 129.5 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| dot | 1,024 elements | 813.5 | 240.0 | 3.39× faster |
| all | 1,024 elements | 1,551.4 | 457.6 | 3.39× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,865.0 | 550.0 | 3.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,989.1 | 881.2 | 3.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,993.0 | 881.3 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,992.6 | 880.9 | 3.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,997.3 | 879.7 | 3.41× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,001.6 | 880.5 | 3.41× faster |
| trace | 1 × 3 | 704.3 | 206.5 | 3.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,001.2 | 879.7 | 3.41× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,000.0 | 2,050.0 | 3.41× faster |
| array equal | 3 elements | 918.8 | 269.0 | 3.42× faster |
| positive | 1,024 elements | 630.0 | 184.3 | 3.42× faster |
| inner | 1,024 elements | 947.5 | 276.5 | 3.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 670.0 | 3.43× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 708.6 | 206.2 | 3.44× faster |
| broadcast arrays | 1,024 elements | 833.0 | 241.0 | 3.46× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,907.5 | 551.5 | 3.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 650.0 | 3.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,924.0 | 1,132.5 | 3.46× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 718.4 | 206.2 | 3.48× faster |
| ix  | 1,024 elements | 1,470.1 | 421.3 | 3.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,400.0 | 399.9 | 3.50× faster |
| integer operator.matmul | 3 elements, int64 | 475.4 | 135.7 | 3.50× faster |
| broadcast arrays | 3 elements | 842.8 | 240.3 | 3.51× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,800.7 | 1,081.8 | 3.51× faster |
| Arguments: astype dtype | 512 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| Output reuse: positive | 512 × 3, float64 | 744.5 | 211.5 | 3.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,963.7 | 556.2 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,172.7 | 896.9 | 3.54× faster |
| Output reuse: mean | 512 × 3, float64 | 5,323.5 | 1,498.3 | 3.55× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 611.3 | 171.9 | 3.56× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 610.5 | 171.5 | 3.56× faster |
| Arguments: take clip | 8 × 3, float64 | 674.0 | 188.5 | 3.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 630.0 | 3.58× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 240.0 | 3.58× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,400.0 | 2,900.0 | 3.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,400.0 | 2,900.0 | 3.59× faster |
| Output reuse: less | 8 × 3, float64 | 347.3 | 96.7 | 3.59× faster |
| identity | 32 × 32 | 1,344.0 | 374.2 | 3.59× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,350.0 | 1,210.0 | 3.60× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 185.9 | 51.6 | 3.60× faster |
| Array protocol: iter | 3 int64 elements | 389.6 | 108.1 | 3.60× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,685.8 | 2,958.3 | 3.61× faster |
| Output reuse: prod | 512 × 3, float64 | 3,809.7 | 1,054.0 | 3.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| vstack | 3 elements | 1,331.2 | 366.5 | 3.63× faster |
| ix  | 3 elements | 1,468.6 | 404.1 | 3.63× faster |
| Output reuse: greater equal | 8 × 3, float64 | 350.7 | 96.2 | 3.65× faster |
| Output reuse: greater | 8 × 3, float64 | 351.8 | 96.5 | 3.65× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 615.2 | 168.7 | 3.65× faster |
| Output reuse: equal | 8 × 3, float64 | 355.7 | 97.5 | 3.65× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 182.8 | 50.0 | 3.66× faster |
| Output reuse: less equal | 8 × 3, float64 | 355.8 | 97.3 | 3.66× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,337.7 | 55,767.0 | 3.66× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 189.1 | 51.6 | 3.66× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,385.0 | 650.0 | 3.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 352.5 | 96.0 | 3.67× faster |
| distance | 1,024 elements | 1,805.0 | 491.3 | 3.67× faster |
| flatnonzero | 3 elements | 736.0 | 199.8 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 610.2 | 165.6 | 3.68× faster |
| squared length | 1,024 elements | 849.1 | 230.3 | 3.69× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,292.2 | 892.2 | 3.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 500.0 | 3.70× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,208.7 | 326.3 | 3.70× faster |
| nonzero | 1,024 elements | 2,961.5 | 797.7 | 3.71× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 179.7 | 48.4 | 3.71× faster |
| full like | 3 elements | 644.3 | 173.5 | 3.71× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,139.0 | 1,652.8 | 3.71× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,834.5 | 2,641.8 | 3.72× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 628.5 | 168.8 | 3.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 620.0 | 3.73× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 714.0 | 191.5 | 3.73× faster |
| isposinf | 1,024 elements | 1,667.5 | 447.2 | 3.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 632.8 | 169.5 | 3.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 608.2 | 162.9 | 3.73× faster |
| cross | 1,024 × 3 | 16,644.5 | 4,457.8 | 3.73× faster |
| vecdot | 3 elements | 468.8 | 125.5 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 840.7 | 224.5 | 3.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,875.0 | 500.0 | 3.75× faster |
| interp.unordered | 3 elements | 647.0 | 172.5 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 624.6 | 166.4 | 3.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 189.1 | 50.0 | 3.78× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,535.0 | 1,460.0 | 3.79× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 619.1 | 163.3 | 3.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,362.9 | 885.2 | 3.80× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,232.2 | 1,114.0 | 3.80× faster |
| identity | 2 × 2 | 1,046.2 | 275.3 | 3.80× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,055.5 | 1,066.7 | 3.80× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 190.6 | 50.0 | 3.81× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 670.7 | 175.8 | 3.82× faster |
| Array protocol: iter | 1,024 int64 elements | 19,228.0 | 5,034.3 | 3.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,240.0 | 4,490.0 | 3.84× faster |
| full | 3 elements | 502.0 | 130.5 | 3.85× faster |
| where | 3 elements | 488.3 | 126.7 | 3.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,281.6 | 849.2 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 679.7 | 175.8 | 3.87× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,243.7 | 837.5 | 3.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| flatnonzero | 1,024 elements | 3,320.5 | 855.0 | 3.88× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,664.0 | 5,058.3 | 3.89× faster |
| interp | 3 elements | 642.8 | 164.5 | 3.91× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,720.0 | 1,463.3 | 3.91× faster |
| Arguments: full like shape | 8 × 3, float64 | 793.2 | 202.3 | 3.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,208.6 | 305.5 | 3.96× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 792.5 | 200.0 | 3.96× faster |
| Arguments: ones like shape | 8 × 3, float64 | 799.5 | 201.5 | 3.97× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,539.8 | 1,643.7 | 3.98× faster |
| Array protocol: repr | 1,024 int64 elements | 15,695.0 | 3,942.2 | 3.98× faster |
| Arguments: take wrap | 8 × 3, float64 | 703.3 | 176.0 | 4.00× faster |
| repeat | 3 elements | 567.7 | 142.0 | 4.00× faster |
| degrees | 1,024 elements | 1,199.8 | 300.1 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,199.9 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 699.9 | 4.00× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,032.8 | 10,989.0 | 4.01× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,230.5 | 307.0 | 4.01× faster |
| rad2deg | 1,024 elements | 1,202.1 | 299.9 | 4.01× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 425.2 | 105.5 | 4.03× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 428.5 | 106.3 | 4.03× faster |
| searchsorted | 3 elements | 605.3 | 150.0 | 4.04× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 720.0 | 4.04× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 459.8 | 113.7 | 4.04× faster |
| interp.unordered | 1,024 elements | 42,724.8 | 10,559.5 | 4.05× faster |
| integer operator.true divide | 3 elements, int64 | 548.3 | 135.5 | 4.05× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,461.0 | 360.5 | 4.05× faster |
| stack | 1,024 elements | 1,892.0 | 463.9 | 4.08× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,530.0 | 620.0 | 4.08× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,780.8 | 9,000.2 | 4.09× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 680.9 | 166.4 | 4.09× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 677.7 | 165.6 | 4.09× faster |
| operator.matmul | 3 elements | 488.0 | 118.8 | 4.11× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 537.5 | 130.3 | 4.13× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,145.0 | 12,125.7 | 4.14× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,280.0 | 309.5 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 699.9 | 4.14× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,312.2 | 14,540.0 | 4.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,248.0 | 782.4 | 4.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,253.9 | 783.6 | 4.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,215.6 | 292.2 | 4.16× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 370.0 | 4.19× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 720.7 | 171.2 | 4.21× faster |
| cumsum | 1,024 elements | 4,287.0 | 1,014.3 | 4.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,378.5 | 796.9 | 4.24× faster |
| take | 3 elements | 600.3 | 141.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,393.0 | 796.5 | 4.26× faster |
| Arguments: index range | 8 × 3, float64 | 1,210.2 | 284.0 | 4.26× faster |
| meshgrid | two 32-element vectors | 7,005.3 | 1,643.2 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,218.7 | 285.2 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,325.8 | 310.2 | 4.27× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 649.9 | 4.31× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,529.5 | 355.0 | 4.31× faster |
| broadcast shapes | 1,024 elements | 819.0 | 190.0 | 4.31× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,104.5 | 255.5 | 4.32× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,606.0 | 371.2 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,660.0 | 1,070.0 | 4.36× faster |
| Array protocol: contains | 1,024 int64 elements | 1,132.2 | 259.4 | 4.36× faster |
| broadcast shapes | 3 elements | 833.7 | 191.0 | 4.36× faster |
| hstack | 1,024 elements | 1,474.9 | 336.5 | 4.38× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,276.2 | 9,390.2 | 4.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,229.7 | 279.7 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| Array method: mean | 1,024 elements | 1,583.0 | 359.7 | 4.40× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,444.5 | 10,073.2 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 687.5 | 155.5 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,370.7 | 309.4 | 4.43× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 671.3 | 151.2 | 4.44× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,086.5 | 244.5 | 4.44× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,591.0 | 1,028.2 | 4.47× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 605.0 | 4.48× faster |
| 2D vector cross product | pre-existing rows | 315.3 | 70.1 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,654.2 | 1,029.2 | 4.52× faster |
| Array method: sum | 3 elements | 376.9 | 83.3 | 4.52× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,400.0 | 1,190.0 | 4.54× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,775.0 | 390.0 | 4.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,735.7 | 376.5 | 4.61× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.0 | 360.0 | 4.61× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,312.2 | 284.0 | 4.62× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,530.0 | 1,190.0 | 4.65× faster |
| around | 3 elements | 644.2 | 138.5 | 4.65× faster |
| nansum | 1,024 elements, finite/NaN | 4,427.5 | 951.8 | 4.65× faster |
| Array method: any | 1,024 elements | 1,211.2 | 259.8 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| moveaxis | 16 × 64 | 1,711.0 | 365.7 | 4.68× faster |
| argsort | 3 elements, non-monotonic | 758.2 | 161.3 | 4.70× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,845.0 | 5,920.0 | 4.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| moveaxis | 1 × 3 | 1,725.5 | 366.0 | 4.71× faster |
| ravel multi index | 1,024 elements | 3,664.5 | 776.7 | 4.72× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,875.2 | 9,220.7 | 4.76× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,428.3 | 1,347.3 | 4.77× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,395.0 | 6,520.0 | 4.82× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,660.8 | 344.8 | 4.82× faster |
| inner | 3 elements | 517.3 | 107.3 | 4.82× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 680.0 | 4.82× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 946.9 | 196.1 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 954.3 | 196.9 | 4.85× faster |
| Arguments: fromiter count | 512 Python integers | 7,040.0 | 1,450.0 | 4.86× faster |
| indices | 32 × 32 | 2,353.0 | 483.0 | 4.87× faster |
| argmin | 3 elements | 686.0 | 140.7 | 4.88× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,550.0 | 5,820.0 | 4.91× faster |
| broadcast to | 3 elements | 1,483.7 | 301.5 | 4.92× faster |
| broadcast to | 1,024 elements | 1,491.8 | 302.2 | 4.94× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 863.0 | 174.7 | 4.94× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,789.8 | 564.0 | 4.95× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 826.6 | 166.4 | 4.97× faster |
| sum | 1,024 elements | 1,072.7 | 215.4 | 4.98× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.8 | 80.3 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 400.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 822.7 | 164.5 | 5.00× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,825.0 | 6,560.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,443.8 | 287.9 | 5.01× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 164,052.2 | 32,611.3 | 5.03× faster |
| stack | 3 elements | 1,352.9 | 267.8 | 5.05× faster |
| argmax | 3 elements | 688.8 | 136.2 | 5.06× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,438.7 | 282.5 | 5.09× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,910.0 | 570.0 | 5.11× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,442.0 | 282.0 | 5.11× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,635.0 | 5,180.0 | 5.14× faster |
| fromiter | 1,024 elements | 13,603.5 | 2,640.3 | 5.15× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,710.0 | 5,170.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 860.2 | 166.4 | 5.17× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 145.0 | 5.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 857.4 | 165.6 | 5.18× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,601.5 | 309.0 | 5.18× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,230.0 | 430.0 | 5.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,205.0 | 425.0 | 5.19× faster |
| zeros like | 1,024 elements | 873.4 | 168.1 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,599.9 | 500.0 | 5.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 410.0 | 5.22× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,550.0 | 1,060.0 | 5.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 400.0 | 5.25× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,995.0 | 5,140.0 | 5.25× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,960.0 | 5,130.0 | 5.26× faster |
| array | 1,024 elements | 21,031.5 | 3,963.0 | 5.31× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,840.0 | 4,660.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,599.9 | 299.9 | 5.33× faster |
| argwhere | 1,024 elements | 3,947.2 | 735.3 | 5.37× faster |
| dot | 3 elements | 383.3 | 71.4 | 5.37× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,000.0 | 4,655.0 | 5.37× faster |
| 3D vector dot product | pre-existing rows | 383.0 | 71.3 | 5.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,150.0 | 400.0 | 5.38× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,304.7 | 1,171.0 | 5.38× faster |
| Output reuse: round | 8 × 3, float64 | 591.3 | 109.5 | 5.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 390.0 | 5.41× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,859.7 | 343.5 | 5.41× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 410.0 | 5.44× faster |
| 2D vector dot product | pre-existing rows | 384.8 | 70.2 | 5.48× faster |
| expand dims | 1,024 elements | 1,040.3 | 189.7 | 5.48× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,842.7 | 1,794.0 | 5.49× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,831.5 | 516.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 855.5 | 155.5 | 5.50× faster |
| Output reuse: stack | 8 × 3, float64 | 1,565.7 | 283.7 | 5.52× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,520.0 | 4,620.0 | 5.52× faster |
| interp | 1,024 elements | 4,816.3 | 870.0 | 5.54× faster |
| expand dims | 3 elements | 1,053.0 | 189.7 | 5.55× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 135.0 | 5.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 861.7 | 154.7 | 5.57× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,700.0 | 4,610.0 | 5.57× faster |
| unique: return index | 512 elements | 13,095.0 | 2,345.0 | 5.58× faster |
| fabs | 1,024 elements | 1,542.3 | 276.0 | 5.59× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,740.0 | 310.0 | 5.61× faster |
| Array method: mean | 3 elements | 1,370.5 | 243.5 | 5.63× faster |
| round | 3 elements | 600.8 | 105.9 | 5.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,765.0 | 310.0 | 5.69× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,360.0 | 590.0 | 5.69× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,309.2 | 578.5 | 5.72× faster |
| split | 3 elements | 3,734.5 | 650.0 | 5.75× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,220.0 | 560.0 | 5.75× faster |
| meshgrid | two 3-element vectors | 6,444.7 | 1,119.8 | 5.76× faster |
| split | 1,024 elements | 4,338.5 | 753.2 | 5.76× faster |
| array split | 3 elements | 3,261.8 | 565.8 | 5.76× faster |
| Output reuse: stack | 512 × 3, float64 | 4,443.3 | 770.5 | 5.77× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 130.0 | 5.77× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 442.2 | 76.6 | 5.77× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 442.2 | 76.6 | 5.77× faster |
| array split | 1,024 elements | 3,929.3 | 679.2 | 5.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,205.0 | 380.0 | 5.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 310.0 | 5.81× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 445.3 | 76.6 | 5.81× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 443.7 | 75.8 | 5.85× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 994.5 | 169.5 | 5.87× faster |
| ones like | 3 elements | 769.3 | 131.0 | 5.87× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,389.5 | 405.8 | 5.89× faster |
| diagflat | 32 elements | 2,606.8 | 442.7 | 5.89× faster |
| Output reuse: amin | 8 × 3, float64 | 1,235.5 | 209.7 | 5.89× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 442.2 | 75.0 | 5.90× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 443.7 | 75.0 | 5.92× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 441.5 | 74.5 | 5.93× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 446.2 | 75.0 | 5.95× faster |
| radians | 1,024 elements | 1,193.8 | 200.5 | 5.95× faster |
| deg2rad | 1,024 elements | 1,198.7 | 200.3 | 5.98× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,054.0 | 176.0 | 5.99× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 599.9 | 100.0 | 6.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,850.8 | 1,640.3 | 6.01× faster |
| Output reuse: amax | 8 × 3, float64 | 1,228.5 | 203.2 | 6.05× faster |
| random.uniform | 3 elements | 1,110.3 | 183.3 | 6.06× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,322.3 | 3,006.0 | 6.10× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,061.2 | 173.8 | 6.11× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 498,474.0 | 81,475.2 | 6.12× faster |
| ones | 3 elements | 526.7 | 86.0 | 6.12× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,474.7 | 2,361.2 | 6.13× faster |
| mean | 1,024 elements | 1,814.0 | 293.8 | 6.17× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,462.3 | 235.5 | 6.21× faster |
| Arguments: interp period | 8 elements | 5,705.3 | 907.0 | 6.29× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,267.5 | 199.7 | 6.35× faster |
| cumsum | 3 elements | 911.0 | 143.2 | 6.36× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,213.3 | 190.6 | 6.37× faster |
| isneginf | 3 elements | 887.0 | 139.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: logical xor | 8 × 3, float64 | 861.5 | 132.0 | 6.53× faster |
| outer | 3 elements | 1,175.7 | 179.7 | 6.54× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,728.3 | 24,680.5 | 6.55× faster |
| Arguments: take clip | 512 × 3, float64 | 3,685.0 | 560.0 | 6.58× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,585.0 | 390.0 | 6.63× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,734.2 | 261.5 | 6.63× faster |
| Output reuse: logical and | 8 × 3, float64 | 863.7 | 130.0 | 6.64× faster |
| diagflat | 3 elements | 2,293.0 | 343.7 | 6.67× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,540.0 | 380.0 | 6.68× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,445.0 | 2,310.0 | 6.69× faster |
| 3D vector squared length | pre-existing rows | 415.3 | 61.9 | 6.71× faster |
| squared length | 3 elements | 418.6 | 61.9 | 6.76× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,448.2 | 1,986.2 | 6.77× faster |
| Output reuse: radians | 512 × 3, float64 | 1,607.0 | 237.0 | 6.78× faster |
| tile | 1,024 elements | 2,120.5 | 310.8 | 6.82× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,188.5 | 173.7 | 6.84× faster |
| 2D vector squared length | pre-existing rows | 416.6 | 60.5 | 6.89× faster |
| linspace: dtype=int64 | 8 samples | 3,170.0 | 460.0 | 6.89× faster |
| hstack | 3 elements | 972.4 | 141.1 | 6.89× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,786.0 | 257.8 | 6.93× faster |
| unique: return index | 8 elements | 2,705.0 | 390.0 | 6.94× faster |
| Output reuse: sum | 8 × 3, float64 | 1,140.2 | 164.2 | 6.94× faster |
| clip | 3 elements | 1,168.9 | 168.3 | 6.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| interp.periodic | 3 elements | 5,650.0 | 806.0 | 7.01× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 559.0 | 79.3 | 7.05× faster |
| Output reuse: prod | 8 × 3, float64 | 1,111.0 | 156.8 | 7.09× faster |
| ptp | 3 elements | 1,387.2 | 195.0 | 7.11× faster |
| Arguments: index memoryview | 8 × 3, float64 | 888.0 | 124.5 | 7.13× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,202.7 | 168.3 | 7.15× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,800.1 | 1,650.0 | 7.15× faster |
| prod | 3 elements | 901.0 | 125.0 | 7.21× faster |
| cumprod | 3 elements | 814.3 | 112.9 | 7.21× faster |
| any | 3 elements | 1,195.0 | 165.0 | 7.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,450.0 | 200.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,450.0 | 200.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,761.0 | 1,471.7 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 185,970.0 | 25,355.0 | 7.33× faster |
| zeros like | 3 elements | 680.0 | 92.6 | 7.34× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,876.0 | 4,041.5 | 7.39× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,321.8 | 178.5 | 7.41× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,474.0 | 198.8 | 7.41× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| indices | 2 × 2 | 1,566.0 | 208.3 | 7.52× faster |
| var | 1,024 elements | 5,539.5 | 735.0 | 7.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,800.0 | 1,550.0 | 7.61× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,930.0 | 2,730.0 | 7.67× faster |
| linspace: dtype=float64 | 8 samples | 2,760.0 | 360.0 | 7.67× faster |
| Output reuse: logical or | 8 × 3, float64 | 860.3 | 112.0 | 7.68× faster |
| std | 1,024 elements | 5,882.2 | 764.0 | 7.70× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 49,111.0 | 6,378.7 | 7.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,111.0 | 144.0 | 7.72× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,087.5 | 139.5 | 7.80× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 317,919.3 | 40,180.3 | 7.91× faster |
| isposinf | 3 elements | 1,080.5 | 136.0 | 7.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,285.0 | 1,670.0 | 7.96× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,335.0 | 167.8 | 7.96× faster |
| Array method: all | 3 elements | 641.8 | 80.6 | 7.96× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| Arguments: unique options | 512 elements | 20,575.0 | 2,540.0 | 8.10× faster |
| Output reuse: all | 8 × 3, float64 | 1,145.7 | 141.0 | 8.13× faster |
| Output reuse: any | 8 × 3, float64 | 1,150.5 | 141.5 | 8.13× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 160.0 | 8.19× faster |
| linspace: dtype=bool | 8 samples | 2,970.0 | 360.0 | 8.25× faster |
| amin | 3 elements | 847.1 | 101.6 | 8.34× faster |
| amax | 3 elements | 845.7 | 101.4 | 8.34× faster |
| sum | 128 values, packed bool | 1,256.0 | 150.2 | 8.36× faster |
| Output reuse: take | 8 × 3, float64 | 992.0 | 118.3 | 8.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 450.0 | 8.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| linspace: endpoint=False | 8 samples | 2,380.0 | 280.0 | 8.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 140.0 | 8.57× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 550.0 | 8.60× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,035.5 | 119.5 | 8.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 749.9 | 8.67× faster |
| 3D vector squared distance | pre-existing rows | 662.0 | 74.8 | 8.85× faster |
| linspace | 1,024 elements | 3,135.3 | 353.7 | 8.86× faster |
| linspace: retstep=True | 8 samples | 2,575.0 | 290.0 | 8.88× faster |
| sum | 3 elements | 864.7 | 97.1 | 8.91× faster |
| roll | 1,024 elements | 3,871.5 | 433.5 | 8.93× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,595.3 | 178.0 | 8.96× faster |
| squared distance | 3 elements | 671.8 | 74.9 | 8.97× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,278.8 | 253.5 | 8.99× faster |
| Output reuse: take | 512 × 3, float64 | 3,396.5 | 373.2 | 9.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,672.7 | 183.6 | 9.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 700.0 | 9.21× faster |
| 2D vector squared distance | pre-existing rows | 660.9 | 71.6 | 9.23× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,724.2 | 183.6 | 9.39× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,710.0 | 182.0 | 9.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 500.0 | 9.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 500.0 | 9.40× faster |
| Output reuse: clip | 8 × 3, float64 | 1,197.5 | 127.0 | 9.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| distance | 3 elements | 1,082.2 | 113.9 | 9.50× faster |
| 3D vector distance | pre-existing rows | 1,074.1 | 112.6 | 9.54× faster |
| Output reuse: any | 512 × 3, float64 | 4,294.0 | 447.5 | 9.60× faster |
| any | 1,024 elements | 1,639.5 | 170.5 | 9.62× faster |
| 2D vector distance | pre-existing rows | 1,081.0 | 112.2 | 9.63× faster |
| random.randint | 3 elements | 2,332.7 | 240.3 | 9.71× faster |
| 3D vector length (norm) | pre-existing rows | 770.1 | 79.3 | 9.71× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,062.0 | 212.2 | 9.72× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,240.0 | 230.0 | 9.74× faster |
| linalg.norm | 3 elements | 776.4 | 79.1 | 9.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.1 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.1 | 700.0 | 9.86× faster |
| 2D vector length (norm) | pre-existing rows | 772.5 | 77.4 | 9.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,999.9 | 700.0 | 10.00× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,210.0 | 220.0 | 10.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 829.5 | 82.0 | 10.12× faster |
| all | 3 elements | 1,055.7 | 104.2 | 10.13× faster |
| determinant | 3 × 3 | 1,377.6 | 135.9 | 10.14× faster |
| linalg.det | 3 × 3 | 1,409.4 | 138.7 | 10.16× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,683.3 | 165.3 | 10.18× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,673.2 | 163.5 | 10.23× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,890.0 | 770.0 | 10.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,679.3 | 161.7 | 10.39× faster |
| Output reuse: all | 512 × 3, float64 | 4,643.0 | 440.7 | 10.54× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,668.0 | 157.5 | 10.59× faster |
| mean | 3 elements | 1,591.8 | 149.0 | 10.68× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,320.3 | 1,100.0 | 11.20× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,885.5 | 433.3 | 11.28× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,112.7 | 1,578.2 | 11.48× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,870.5 | 945.0 | 11.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,818.2 | 158.0 | 11.51× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,267.6 | 196.1 | 11.56× faster |
| tile | 3 elements | 1,666.3 | 143.5 | 11.61× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,277.7 | 196.1 | 11.61× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,331.0 | 114.5 | 11.62× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 130.0 | 11.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,000.0 | 500.0 | 12.00× faster |
| argwhere | 3 elements | 1,327.5 | 109.4 | 12.13× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,779.0 | 229.0 | 12.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,040.8 | 165.8 | 12.31× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,024.3 | 83.0 | 12.34× faster |
| Output reuse: var | 8 × 3, float64 | 5,131.8 | 408.0 | 12.58× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 104,337.7 | 8,280.3 | 12.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,141.4 | 168.8 | 12.69× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,760.0 | 910.0 | 12.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 200.0 | 13.00× faster |
| Output reuse: mean | 8 × 3, float64 | 2,202.2 | 168.7 | 13.05× faster |
| normalize | 3 elements | 1,202.5 | 91.3 | 13.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,599.9 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,599.9 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,599.9 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.1 | 500.0 | 13.20× faster |
| nanmin | 3 elements, finite/NaN | 1,634.5 | 123.5 | 13.23× faster |
| unique: return counts | 8 elements | 4,770.0 | 360.0 | 13.25× faster |
| nanmax | 3 elements, finite/NaN | 1,638.0 | 122.0 | 13.43× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,399.9 | 400.0 | 13.50× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,251.4 | 165.8 | 13.58× faster |
| 3D vector normalization | pre-existing rows | 1,233.8 | 90.8 | 13.59× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,910.0 | 140.0 | 13.64× faster |
| linspace | 3 elements | 2,424.2 | 174.7 | 13.88× faster |
| 2D vector normalization | pre-existing rows | 1,235.6 | 88.8 | 13.91× faster |
| Output reuse: std | 8 × 3, float64 | 5,420.2 | 389.5 | 13.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,599.9 | 400.0 | 14.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| roll | 3 elements | 3,588.5 | 253.7 | 14.14× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,425.0 | 590.0 | 14.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 400.0 | 14.38× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,950.0 | 400.0 | 14.88× faster |
| Array protocol: contains | 3 int64 elements | 895.1 | 59.8 | 14.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,999.9 | 400.0 | 15.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| unique: axis=0, return counts | 512 × 2 | 136,155.0 | 9,065.0 | 15.02× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,069.5 | 462.3 | 15.29× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,199.9 | 400.0 | 15.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,608.5 | 167.5 | 15.57× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,274.0 | 328.2 | 16.07× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,255.0 | 445.0 | 16.30× faster |
| unique: axis=0, return index | 512 × 2 | 147,380.0 | 9,030.0 | 16.32× faster |
| Arguments: var correction | 8 × 3, float64 | 5,215.2 | 316.5 | 16.48× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,965.0 | 9,370.0 | 16.86× faster |
| Arguments: unique equal nan | 8 elements | 4,532.5 | 260.5 | 17.40× faster |
| nansum | 3 elements, finite/NaN | 2,245.3 | 123.7 | 18.15× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,165.5 | 284.0 | 18.19× faster |
| Arguments: unique options | 8 elements | 8,157.8 | 447.0 | 18.25× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,586.3 | 292.0 | 19.13× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,034.0 | 207.2 | 19.47× faster |
| Arguments: std correction | 8 × 3, float64 | 5,545.2 | 284.0 | 19.53× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,482.2 | 279.5 | 19.61× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,925.8 | 197.0 | 19.93× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,450.5 | 119.8 | 20.45× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,107.8 | 444.7 | 24.98× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,507.5 | 927.5 | 26.42× faster |
| unique | 3 elements | 4,500.0 | 164.7 | 27.32× faster |
| std | 3 elements | 4,970.8 | 157.5 | 31.56× faster |
| isclose | 3 elements | 8,099.7 | 256.0 | 31.64× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,052.7 | 527.2 | 32.35× faster |
| unique: axis=0, return index | 8 × 2 | 14,065.0 | 390.0 | 36.06× faster |
| var | 3 elements | 4,717.3 | 129.7 | 36.37× faster |
| unique: axis=0, return counts | 8 × 2 | 15,935.0 | 435.0 | 36.63× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,525.0 | 530.0 | 36.84× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 64,485.5 | 1,487.0 | 43.37× faster |
| allclose | 3 elements | 9,234.8 | 182.5 | 50.60× faster |
| cross | 3 elements | 9,765.5 | 95.8 | 101.94× faster |
| 3D vector cross product | pre-existing rows | 9,855.5 | 96.4 | 102.24× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,971.2 | 192.5 | 114.14× faster |
| Array protocol: repr | 3 int64 elements | 11,257.0 | 86.6 | 129.99× faster |
| coplanar | 4 points | 12,298.7 | 66.7 | 184.39× faster |
| coplanar | 1,024 points | 737,161.3 | 993.7 | 741.83× faster |
| get vector math | Python setting | — | 54.6 | — |
| set vector math | Python setting | — | 52.9 | — |
| vector math | Python setting | — | 842.6 | — |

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

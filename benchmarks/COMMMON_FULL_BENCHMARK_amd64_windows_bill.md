# nvarray common-path full benchmark (amd64, windows)

**Run started** 2026-12-21 11:00 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**4877 benchmark measurements** · **2437 NumPy comparisons**

nvarray faster than NumPy: **2168/2437**
Output reuse at or above 2.0× NumPy: **382/620**
Median nvarray vs NumPy: **2.85× faster** · Average nvarray vs NumPy: **4.73× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| linalg.norm **NumPy wins** | 24 × 18, float64, ord='nuc' | 41,094.2 | 969,573.7 | 23.59× slower |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,488.3 | 49,180.5 | 10.96× slower |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,495.7 | 49,121.9 | 10.93× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,873.0 | 117,912.4 | 9.93× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,885.5 | 117,438.2 | 9.88× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 14,999.3 | 119,091.0 | 7.94× slower |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,865.3 | 91,747.9 | 7.73× slower |
| squared length **NumPy wins** | 16,384 values, packed bool | 829.0 | 5,470.8 | 6.60× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,199.3 | 53,873.0 | 6.57× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,432.6 | 54,687.1 | 6.49× slower |
| count nonzero **NumPy wins** | 16,384 values, packed bool | 824.8 | 5,290.3 | 6.41× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,568.3 | 53,516.3 | 6.25× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,390.2 | 52,267.5 | 6.23× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,382.5 | 51,387.9 | 6.13× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,303.5 | 50,881.9 | 6.13× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 13,932.5 | 78,190.8 | 5.61× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 177,297.5 | 958,250.0 | 5.40× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 11,718.0 | 52,041.0 | 4.44× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 7,341.3 | 31,688.3 | 4.32× slower |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 508.3 | 2,014.3 | 3.96× slower |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 493.2 | 1,948.8 | 3.95× slower |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 517.5 | 1,996.3 | 3.86× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 164,440.5 | 633,068.7 | 3.85× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 170,064.0 | 646,578.3 | 3.80× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 17,600.0 | 63,342.2 | 3.60× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,694.2 | 12,654.0 | 3.43× slower |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 566.2 | 1,903.2 | 3.36× slower |
| 2D divide with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 165,433.8 | 549,234.2 | 3.32× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 6,251.0 | 20,489.8 | 3.28× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,775.3 | 11,955.2 | 3.17× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 10,285.4 | 32,063.9 | 3.12× slower |
| 2D divide with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 180,335.3 | 551,168.5 | 3.06× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,427.2 | 28,285.7 | 3.00× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 151,387.2 | 452,871.5 | 2.99× slower |
| maximum **NumPy wins** | 1,024 elements | 801.6 | 2,359.6 | 2.94× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 12,321.1 | 35,836.3 | 2.91× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 9,791.0 | 28,424.7 | 2.90× slower |
| minimum **NumPy wins** | 1,024 elements | 817.7 | 2,346.8 | 2.87× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 151,953.0 | 435,972.0 | 2.87× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,482.3 | 9,692.5 | 2.78× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 13,084.2 | 35,766.8 | 2.73× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,944.5 | 5,015.6 | 2.58× slower |
| ceil **NumPy wins** | 1,024 elements | 735.9 | 1,886.3 | 2.56× slower |
| floor **NumPy wins** | 1,024 elements | 727.7 | 1,864.5 | 2.56× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 7,327.2 | 18,675.4 | 2.55× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 174,514.0 | 427,529.0 | 2.45× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 386,829.7 | 936,621.5 | 2.42× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,043.8 | 4,939.8 | 2.42× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,966.5 | 9,577.5 | 2.41× slower |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 165,476.5 | 396,835.3 | 2.40× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 169,382.0 | 405,986.5 | 2.40× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 178,791.2 | 427,604.3 | 2.39× slower |
| rint **NumPy wins** | 1,024 elements | 796.5 | 1,900.7 | 2.39× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 156,297.8 | 370,790.5 | 2.37× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 155,998.0 | 369,545.7 | 2.37× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 140,737.5 | 333,054.5 | 2.37× slower |
| 2D add with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 153,667.5 | 362,774.5 | 2.36× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 152,481.7 | 359,864.5 | 2.36× slower |
| 2D add with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 169,214.0 | 397,958.5 | 2.35× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 167,832.0 | 394,141.5 | 2.35× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 139,938.3 | 328,141.5 | 2.34× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 152,265.8 | 351,235.5 | 2.31× slower |
| 2D multiply with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 162,342.5 | 373,693.8 | 2.30× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 23,152.5 | 53,148.0 | 2.30× slower |
| 2D multiply with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 152,938.8 | 346,209.5 | 2.26× slower |
| 2D add with broadcast row **NumPy wins** | 35,937 × 3, float64/int64 | 163,384.0 | 369,812.3 | 2.26× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,880.5 | 8,697.7 | 2.24× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 157,246.5 | 352,215.0 | 2.24× slower |
| fmin **NumPy wins** | 1,024 elements | 926.8 | 2,069.2 | 2.23× slower |
| 2D divide with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 3,829.5 | 8,496.0 | 2.22× slower |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 184,601.2 | 405,957.8 | 2.20× slower |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 199,785.8 | 439,060.3 | 2.20× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 157,435.8 | 345,815.2 | 2.20× slower |
| fmin.different **NumPy wins** | 1,024 elements | 933.0 | 2,028.5 | 2.17× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,377.8 | 7,306.8 | 2.16× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,817.4 | 19,071.5 | 2.16× slower |
| fmax **NumPy wins** | 1,024 elements | 967.5 | 2,072.5 | 2.14× slower |
| 2D divide with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 4,328.5 | 9,145.2 | 2.11× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,898.4 | 8,224.6 | 2.11× slower |
| matrix norm: ord=-2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 27,175.0 | 57,145.0 | 2.10× slower |
| matrix norm: ord=2, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 27,560.0 | 57,565.0 | 2.09× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,899.2 | 8,140.6 | 2.09× slower |
| 2D divide with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 4,050.0 | 8,400.2 | 2.07× slower |
| matrix norm: ord=nuc, axis=(1,2) **NumPy wins** | 2 × 8 × 8, float64 | 28,360.0 | 58,415.0 | 2.06× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 10,282.6 | 21,087.4 | 2.05× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 6,176.3 | 12,426.9 | 2.01× slower |
| trunc **NumPy wins** | 1,024 elements | 769.8 | 1,548.7 | 2.01× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 734.7 | 1,468.0 | 2.00× slower |
| 2D divide with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 391,989.7 | 777,450.0 | 1.98× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 8,875.2 | 17,496.8 | 1.97× slower |
| add **NumPy wins** | 1,024 elements | 781.9 | 1,510.6 | 1.93× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 10,290.5 | 19,754.9 | 1.92× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 3,574.5 | 6,859.2 | 1.92× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,858.0 | 16,482.0 | 1.86× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,897.8 | 16,450.6 | 1.85× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,594.5 | 6,508.6 | 1.81× slower |
| 2D add with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,799.5 | 6,861.5 | 1.81× slower |
| 2D multiply with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,782.7 | 6,825.3 | 1.80× slower |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 700.2 | 1,258.3 | 1.80× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 11,600.2 | 20,837.0 | 1.80× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,473.4 | 6,092.2 | 1.75× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,701.5 | 6,414.5 | 1.73× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,739.5 | 6,432.0 | 1.72× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 8,973.3 | 15,411.1 | 1.72× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,193.4 | 7,181.6 | 1.71× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 8,292.0 | 14,189.5 | 1.71× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 9,022.3 | 15,422.8 | 1.71× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,531.6 | 6,003.5 | 1.70× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,559.8 | 6,042.2 | 1.70× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,569.0 | 6,043.0 | 1.69× slower |
| 2D multiply with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,661.2 | 6,161.0 | 1.68× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,517.6 | 5,914.1 | 1.68× slower |
| inner **NumPy wins** | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,198.0 | 27,158.0 | 1.68× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,580.2 | 5,991.0 | 1.67× slower |
| 2D add with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,796.5 | 6,345.5 | 1.67× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,073.8 | 3,429.7 | 1.65× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,174.6 | 6,884.4 | 1.65× slower |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,780.1 | 6,189.8 | 1.64× slower |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,692.7 | 6,021.0 | 1.63× slower |
| Output reuse: 2D add with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,410.3 | 5,552.0 | 1.63× slower |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,818.0 | 6,196.1 | 1.62× slower |
| inner **NumPy wins** | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 122,156.5 | 197,186.0 | 1.61× slower |
| argmax **NumPy wins** | 1,024 elements | 1,323.2 | 2,129.2 | 1.61× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 10,011.2 | 16,066.1 | 1.60× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,491.8 | 5,597.7 | 1.60× slower |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 4,152.0 | 6,631.8 | 1.60× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,371.5 | 5,384.5 | 1.60× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,052.7 | 6,443.7 | 1.59× slower |
| 2D add with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 3,679.5 | 5,826.2 | 1.58× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,514.8 | 5,565.2 | 1.58× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,496.5 | 5,526.6 | 1.58× slower |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 1,470.0 | 2,320.0 | 1.58× slower |
| vecdot **NumPy wins** | 1,024 elements | 986.5 | 1,554.5 | 1.58× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,826.8 | 6,023.5 | 1.57× slower |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,879.5 | 6,097.2 | 1.57× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 2,151.6 | 3,378.1 | 1.57× slower |
| 2D multiply with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 399,169.0 | 626,334.0 | 1.57× slower |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 31,377.2 | 49,119.2 | 1.57× slower |
| Array method: max **NumPy wins** | 1,024 elements | 880.6 | 1,373.6 | 1.56× slower |
| Output reuse: 2D multiply with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,384.2 | 5,272.8 | 1.56× slower |
| multiply **NumPy wins** | 1,024 elements | 774.6 | 1,204.3 | 1.55× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,522.3 | 5,441.0 | 1.54× slower |
| 2D add with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 402,308.7 | 620,059.2 | 1.54× slower |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,099.2 | 1,692.2 | 1.54× slower |
| 2D multiply with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 3,622.0 | 5,570.5 | 1.54× slower |
| Array method: min **NumPy wins** | 1,024 elements | 885.3 | 1,360.1 | 1.54× slower |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,089.1 | 1,669.5 | 1.53× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,592.8 | 5,505.3 | 1.53× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,301.5 | 5,049.8 | 1.53× slower |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,490.0 | 2,270.0 | 1.52× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 30,662.8 | 46,584.6 | 1.52× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,435.2 | 5,205.7 | 1.52× slower |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,393.7 | 30,885.8 | 1.51× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 3,450.7 | 5,197.5 | 1.51× slower |
| isfinite **NumPy wins** | 1,024 elements | 718.0 | 1,074.5 | 1.50× slower |
| Column-major output: logical not **NumPy wins** | 128 × 256, float64, transposed | 20,634.3 | 30,845.7 | 1.49× slower |
| 2D add with broadcast row **NumPy wins** | 512 × 3, float64/int64 | 4,167.2 | 6,222.5 | 1.49× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,247.7 | 6,278.1 | 1.48× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 15,459.1 | 22,365.2 | 1.45× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,078.1 | 5,780.9 | 1.42× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 9,915.0 | 14,030.7 | 1.42× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 9,366.8 | 13,118.9 | 1.40× slower |
| interp **NumPy wins** | 128 × 128, strided float64 queries, 2 samples | 96,343.7 | 134,932.3 | 1.40× slower |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 1,311.8 | 1,835.5 | 1.40× slower |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,118.7 | 1,542.2 | 1.38× slower |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,135.5 | 1,564.1 | 1.38× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 3,339.5 | 4,539.0 | 1.36× slower |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,111.3 | 1,500.4 | 1.35× slower |
| in-place mod **NumPy wins** | 1,024 elements | 8,000.1 | 10,700.1 | 1.34× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 366,767.0 | 485,251.7 | 1.32× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,307.4 | 5,631.6 | 1.31× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 10,031.3 | 12,914.7 | 1.29× slower |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 1,380.0 | 1,775.0 | 1.29× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 3,541.0 | 4,534.8 | 1.28× slower |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 1,380.0 | 1,767.3 | 1.28× slower |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 1,389.3 | 1,775.5 | 1.28× slower |
| searchsorted **NumPy wins** | 1,024 elements | 15,219.0 | 18,995.5 | 1.25× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 21,360.2 | 26,475.8 | 1.24× slower |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,165.2 | 6,387.9 | 1.24× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 3,598.4 | 4,439.8 | 1.23× slower |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 5,189.1 | 6,396.9 | 1.23× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 11,944.5 | 14,704.7 | 1.23× slower |
| argmin **NumPy wins** | 1,024 elements | 1,366.5 | 1,681.7 | 1.23× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 951,252.2 | 1,162,741.8 | 1.22× slower |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 31,120.0 | 38,023.2 | 1.22× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 21,756.3 | 26,557.0 | 1.22× slower |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 1,261.2 | 1,529.3 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,199.9 | 6,300.0 | 1.21× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 6,299.9 | 1.21× slower |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 733.5 | 884.5 | 1.21× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 4,900.0 | 1.20× slower |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 22,059.1 | 26,337.2 | 1.19× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 22,312.9 | 26,570.7 | 1.19× slower |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 738.3 | 876.3 | 1.19× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 22,264.8 | 26,424.6 | 1.19× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,250.0 | 6,200.0 | 1.18× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 6,399.9 | 1.17× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 22,380.6 | 26,206.4 | 1.17× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 4,900.0 | 1.17× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 5,000.0 | 1.16× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 16,739.5 | 19,451.2 | 1.16× slower |
| 2D clip with broadcast row **NumPy wins** | 35,937 × 3, float64, row bounds | 758,966.7 | 872,036.8 | 1.15× slower |
| Arguments: divmod partial out **Below 2.0×** | 512 × 3, float64 | 17,605.0 | 20,185.0 | 1.15× slower |
| round **NumPy wins** | 1,024 elements | 1,639.3 | 1,872.8 | 1.14× slower |
| linalg.norm **NumPy wins** | 8 × 6, float64, ord='nuc' | 23,555.5 | 26,640.2 | 1.13× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 6,700.3 | 7,564.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,450.0 | 4,999.9 | 1.12× slower |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 1,431.7 | 1,604.0 | 1.12× slower |
| not equal **NumPy wins** | 1,024 elements | 698.6 | 782.2 | 1.12× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,570.0 | 5,100.0 | 1.12× slower |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 516.0 | 574.0 | 1.11× slower |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 41,353.4 | 45,765.4 | 1.11× slower |
| Column-major output: logical xor **NumPy wins** | 128 × 256, float64, transposed | 41,289.4 | 45,626.2 | 1.11× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 19,554.0 | 21,580.2 | 1.10× slower |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 21,828.5 | 23,881.5 | 1.09× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 21,628.9 | 23,416.4 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 21,378.5 | 23,131.2 | 1.08× slower |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 586.0 | 632.5 | 1.08× slower |
| equal **NumPy wins** | 1,024 elements | 795.8 | 858.9 | 1.08× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 8,002.3 | 8,629.0 | 1.08× slower |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 529.2 | 570.2 | 1.08× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 21,621.9 | 23,270.3 | 1.08× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,579.5 | 2,775.2 | 1.08× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 18,348.6 | 19,729.7 | 1.08× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 18,455.9 | 19,830.9 | 1.07× slower |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 529.0 | 567.7 | 1.07× slower |
| around **NumPy wins** | 1,024 elements | 1,778.0 | 1,897.2 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 85.5 | 91.0 | 1.06× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 7,992.5 | 8,480.4 | 1.06× slower |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 530.7 | 561.8 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 86.5 | 91.5 | 1.06× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 8,057.3 | 8,480.6 | 1.05× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 18,537.6 | 19,495.4 | 1.05× slower |
| divmod **NumPy wins** | 1,024 elements | 15,275.5 | 16,059.0 | 1.05× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 22,248.8 | 23,343.0 | 1.05× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,850.0 | 18,700.0 | 1.05× slower |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 830.5 | 869.8 | 1.05× slower |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 529.2 | 554.0 | 1.05× slower |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 3,136.5 | 3,275.8 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,395.7 | 1,457.4 | 1.04× slower |
| dot **NumPy wins** | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,066.2 | 15,717.3 | 1.04× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,600.0 | 15,200.0 | 1.04× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,068.3 | 8,395.3 | 1.04× slower |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,306.8 | 7,600.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.3 | 86.5 | 1.04× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,398.0 | 1,451.2 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 6,299.9 | 1.03× slower |
| isnan **NumPy wins** | 1,024 elements | 669.0 | 688.3 | 1.03× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 3,599.9 | 3,700.0 | 1.03× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 22,390.6 | 23,010.9 | 1.03× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 21,477.0 | 21,976.2 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 86.8 | 88.5 | 1.02× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 75,805.0 | 77,130.0 | 1.02× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,000.0 | 18,300.0 | 1.02× slower |
| logical and **NumPy wins** | 1,024 elements | 1,560.7 | 1,586.4 | 1.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 6,299.9 | 1.02× slower |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 10,242.2 | 10,394.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.9 | 1.01× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 25,800.0 | 26,000.0 | 1.01× slower |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 12,129.5 | 12,204.0 | 1.01× slower |
| Output reuse: logical xor **Below 2.0×** | 512 × 3, float64 | 3,115.0 | 3,133.0 | 1.01× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 53,600.1 | 53,899.9 | 1.01× slower |
| around.decimals **NumPy wins** | 1,024 elements | 4,135.5 | 4,157.2 | 1.01× slower |
| arcsin **NumPy wins** | 1,024 elements | 6,472.5 | 6,486.3 | 1.00× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 17,790.3 | 17,792.9 | 1.00× slower |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 3,600.0 | same speed |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 5,000.0 | same speed |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 5,000.0 | same speed |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 15,200.0 | same speed |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 21,649.6 | 21,649.2 | 1.00× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 18,909.4 | 18,899.8 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 53.4 | 53.3 | 1.00× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 18,146.3 | 18,109.1 | 1.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,750.0 | 25,650.0 | 1.00× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,076.2 | 8,033.3 | 1.01× faster |
| exp | 1,024 elements | 5,151.3 | 5,120.2 | 1.01× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 41,885.0 | 41,624.7 | 1.01× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,402.0 | 1,393.0 | 1.01× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,452.7 | 12,370.4 | 1.01× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,369.9 | 4,338.3 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,100.0 | 13,000.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,499.9 | 19,300.0 | 1.01× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 4,445.7 | 4,396.9 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,362.5 | 10,245.3 | 1.01× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,900.5 | 4,829.0 | 1.01× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 6,399.9 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,399.9 | 6,299.9 | 1.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,650.0 | 15,400.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 24,200.0 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,950.0 | 1.02× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,237.3 | 9,066.7 | 1.02× faster |
| log1p | 1,024 elements | 7,194.7 | 7,053.2 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 9,518.3 | 9,330.3 | 1.02× faster |
| random.rand | 1,024 elements | 7,288.8 | 7,140.8 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 26,032.2 | 25,478.5 | 1.02× faster |
| round.decimals | 1,024 elements | 4,122.2 | 4,031.8 | 1.02× faster |
| pow | 1,024 elements | 17,799.5 | 17,378.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,500.0 | 54,099.9 | 1.03× faster |
| Array method: tobytes | 3 elements | 101.2 | 98.6 | 1.03× faster |
| Output reuse: sin **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 179,054.5 | 174,277.0 | 1.03× faster |
| sin out **Below 2.0×** | 512 elements | 2,930.0 | 2,850.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,450.0 | 12,100.0 | 1.03× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,715.2 | 3,608.6 | 1.03× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 11,920.2 | 11,573.5 | 1.03× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 29,407.0 | 28,549.7 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,550.0 | 16,049.9 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 15,700.0 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 7,853.7 | 7,592.3 | 1.03× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 77,545.0 | 74,915.0 | 1.04× faster |
| power | 1,024 elements | 17,817.0 | 17,212.5 | 1.04× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,100.0 | 2,990.0 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,900.1 | 24,900.0 | 1.04× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,402.3 | 1,347.7 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 17,200.0 | 1.04× faster |
| arcsinh | 1,024 elements | 17,679.7 | 16,981.2 | 1.04× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,642.7 | 22,703.6 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,399.9 | 16,700.0 | 1.04× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,448.0 | 1,389.5 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 18,862.0 | 18,062.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 15,800.0 | 1.04× faster |
| sinh | 1,024 elements | 8,288.3 | 7,934.5 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,295.7 | 5,058.0 | 1.05× faster |
| log2 | 1,024 elements | 8,782.0 | 8,371.8 | 1.05× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 581.7 | 554.5 | 1.05× faster |
| Output reuse: left shift **Below 2.0×** | 512 × 3, int64 | 1,393.2 | 1,327.5 | 1.05× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,250.0 | 5,000.0 | 1.05× faster |
| log | 1,024 elements | 5,469.3 | 5,197.2 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 19,000.0 | 18,050.0 | 1.05× faster |
| arctan2 | 1,024 elements | 14,969.5 | 14,218.0 | 1.05× faster |
| expm1 | 1,024 elements | 6,013.5 | 5,703.0 | 1.05× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 18,121.0 | 17,180.9 | 1.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 3,600.0 | 1.06× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 3,600.0 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,000.0 | 16,100.0 | 1.06× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,587.7 | 1,502.3 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.1 | 8,699.9 | 1.06× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 16,074.7 | 15,199.0 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 247.6 | 233.9 | 1.06× faster |
| arccos | 1,024 elements | 6,670.5 | 6,301.0 | 1.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 5,000.0 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,200.0 | 20,000.0 | 1.06× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,840.7 | 9,281.2 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,450.0 | 8,900.1 | 1.06× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,512.0 | 8,953.9 | 1.06× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,408.6 | 1,321.1 | 1.07× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,650.5 | 6,224.3 | 1.07× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,300.0 | 8,700.0 | 1.07× faster |
| log10 | 1,024 elements | 5,867.2 | 5,470.7 | 1.07× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,349.9 | 19,900.0 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 4,000.0 | 1.07× faster |
| tan | 1,024 elements | 6,380.0 | 5,924.6 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,800.0 | 9,100.1 | 1.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,900.0 | 1.08× faster |
| divide | 1,024 elements | 1,128.4 | 1,046.5 | 1.08× faster |
| Column-major output: square | 128 × 256, float64, transposed | 9,781.7 | 9,070.7 | 1.08× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,548.0 | 8,843.5 | 1.08× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,623.0 | 1,501.5 | 1.08× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,540.0 | 3,270.0 | 1.08× faster |
| integer divmod | 1,024 elements, int64 | 9,300.9 | 8,588.2 | 1.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,899.9 | 3,600.0 | 1.08× faster |
| bincount | 1,024 elements | 1,473.0 | 1,359.7 | 1.08× faster |
| arctan | 1,024 elements | 5,846.2 | 5,384.0 | 1.09× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,678.3 | 8,883.5 | 1.09× faster |
| operator.divmod | 1,024 elements | 9,417.3 | 8,626.5 | 1.09× faster |
| Arguments: asarray copy | 8 × 3, float64 | 139.2 | 127.3 | 1.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,100.0 | 8,299.9 | 1.10× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 30,663.3 | 27,878.1 | 1.10× faster |
| logical not | 1,024 elements | 1,212.7 | 1,101.8 | 1.10× faster |
| hypot | 1,024 elements | 5,732.3 | 5,205.2 | 1.10× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 855.8 | 775.8 | 1.10× faster |
| true divide | 1,024 elements | 1,004.3 | 909.7 | 1.10× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 21,529.3 | 19,499.2 | 1.10× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 859.5 | 776.5 | 1.11× faster |
| Array method: tolist | 1,024 elements | 17,058.0 | 15,366.0 | 1.11× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,550.0 | 9,500.0 | 1.11× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,395.3 | 1,249.6 | 1.12× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 7,495.3 | 6,707.7 | 1.12× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,500.1 | 8,500.1 | 1.12× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 14,744.0 | 13,109.7 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| floor divide | 1,024 elements | 15,072.5 | 13,366.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,848.7 | 79,662.7 | 1.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,865.0 | 74,350.0 | 1.13× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,440.2 | 1,276.6 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 8,499.9 | 1.13× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 83,650.0 | 73,805.0 | 1.13× faster |
| cos | 1,024 elements | 4,315.6 | 3,786.5 | 1.14× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 859.5 | 754.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,418.3 | 67,527.2 | 1.15× faster |
| isinf | 1,024 elements | 704.2 | 613.3 | 1.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 25,700.0 | 22,200.1 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,900.0 | 1.16× faster |
| Array method: tolist | 3 elements | 140.2 | 121.0 | 1.16× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,199.9 | 6,200.0 | 1.16× faster |
| Output reuse: vecdot **Below 2.0×** | 512 × 3, float64 | 6,694.3 | 5,756.7 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,049.9 | 900.0 | 1.17× faster |
| ptp | 1,024 elements | 2,897.2 | 2,476.5 | 1.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,999.9 | 18,800.0 | 1.17× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 22,115.2 | 18,896.9 | 1.17× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 22,486.3 | 19,202.0 | 1.17× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 21,156.6 | 18,050.8 | 1.17× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 30,696.6 | 26,187.8 | 1.17× faster |
| sin | 1,024 elements | 4,305.4 | 3,669.7 | 1.17× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 22,513.7 | 19,187.1 | 1.17× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 817.5 | 694.5 | 1.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,250.0 | 18,900.0 | 1.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,749.9 | 19,300.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 147.5 | 125.0 | 1.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,650.0 | 5,600.0 | 1.19× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 725.5 | 610.2 | 1.19× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 825.5 | 694.0 | 1.19× faster |
| Output reuse: floor divide **Below 2.0×** | 512 × 3, float64 | 22,684.5 | 19,019.0 | 1.19× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 118,594.2 | 99,296.0 | 1.19× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,434.0 | 58,833.0 | 1.20× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 21,810.2 | 18,185.2 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: reshape | 1,024 elements | 214.2 | 178.2 | 1.20× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,674.1 | 14,703.5 | 1.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,599.9 | 18,800.0 | 1.20× faster |
| Output reuse: argmin **Below 2.0×** | 512 × 3, float64 | 5,907.7 | 4,913.5 | 1.20× faster |
| greater | 1,024 elements | 897.7 | 746.5 | 1.20× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,020.8 | 2,511.8 | 1.20× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,116.0 | 3,420.3 | 1.20× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 22,927.0 | 19,018.0 | 1.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,250.0 | 18,400.0 | 1.21× faster |
| Array protocol: reversed | 3 int64 elements | 356.9 | 294.8 | 1.21× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 22,821.9 | 18,748.0 | 1.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,700.0 | 21,100.0 | 1.22× faster |
| sign | 1,024 elements | 1,564.1 | 1,281.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 146.0 | 119.5 | 1.22× faster |
| less | 1,024 elements | 745.9 | 610.3 | 1.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,399.2 | 4,417.2 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,637.1 | 4,605.5 | 1.22× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 22,962.9 | 18,754.7 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 226.0 | 184.5 | 1.22× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,797.1 | 3,097.3 | 1.23× faster |
| amin | 1,024 elements | 1,556.8 | 1,268.4 | 1.23× faster |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 58,774.5 | 47,868.8 | 1.23× faster |
| integer equal | 1,024 elements, int64 | 744.5 | 606.1 | 1.23× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,500.0 | 1.23× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| amax | 1,024 elements | 1,603.3 | 1,301.8 | 1.23× faster |
| Array method: transpose | 3 elements | 258.3 | 209.0 | 1.24× faster |
| sqrt | 1,024 elements | 1,172.0 | 948.1 | 1.24× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 22,056.6 | 17,814.5 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,300.0 | 7,500.0 | 1.24× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,079.8 | 46,027.5 | 1.24× faster |
| integer greater | 1,024 elements, int64 | 788.7 | 634.3 | 1.24× faster |
| copysign | 1,024 elements | 2,856.8 | 2,291.7 | 1.25× faster |
| integer not equal | 1,024 elements, int64 | 764.5 | 613.1 | 1.25× faster |
| Array method: transpose | 1,024 elements | 256.3 | 204.5 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,260.8 | 11,375.8 | 1.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,700.0 | 14,100.0 | 1.26× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 21,373.4 | 17,005.1 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,211.5 | 11,293.2 | 1.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,705.9 | 4,523.0 | 1.26× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 22,028.1 | 17,415.2 | 1.26× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,551.2 | 3,597.3 | 1.27× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,952.0 | 10,231.5 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,250.0 | 7,299.9 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,484.8 | 4,314.1 | 1.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 20,800.0 | 16,300.0 | 1.28× faster |
| clip | 1,024 elements | 2,754.3 | 2,147.5 | 1.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,100.0 | 14,100.0 | 1.28× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,459.4 | 3,468.4 | 1.29× faster |
| random.uniform | 1,024 elements | 9,365.0 | 7,261.5 | 1.29× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 4,667.6 | 3,589.5 | 1.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,901.7 | 1,461.3 | 1.30× faster |
| integer less | 1,024 elements, int64 | 788.4 | 603.3 | 1.31× faster |
| integer less equal | 1,024 elements, int64 | 790.3 | 604.0 | 1.31× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 4,394.1 | 3,357.8 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,049.9 | 800.0 | 1.31× faster |
| squared length | 16,384 values, stepped bool | 7,213.5 | 5,488.7 | 1.31× faster |
| Output reuse: argmax **Below 2.0×** | 512 × 3, float64 | 6,295.5 | 4,789.8 | 1.31× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,805.0 | 5,160.0 | 1.32× faster |
| integer greater equal | 1,024 elements, int64 | 801.7 | 607.8 | 1.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,700.0 | 19,400.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 3,600.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 2,700.0 | 1.33× faster |
| signbit | 1,024 elements | 702.7 | 526.7 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 177.0 | 132.5 | 1.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,209.2 | 1,651.5 | 1.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 23,150.0 | 17,300.0 | 1.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,350.0 | 15,200.0 | 1.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,900.0 | 17,100.0 | 1.34× faster |
| negative | 1,024 elements | 702.8 | 523.0 | 1.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,050.0 | 14,900.0 | 1.35× faster |
| Array method: reshape | 3 elements | 214.3 | 158.8 | 1.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 3,100.0 | 1.35× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 22,036.3 | 16,242.6 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,100.0 | 6,700.0 | 1.36× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 23,443.3 | 17,254.9 | 1.36× faster |
| Output reuse: bitwise and **Below 2.0×** | 512 × 3, int64 | 1,439.0 | 1,058.5 | 1.36× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 120,177.3 | 88,308.3 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 3,600.0 | 1.36× faster |
| logical xor | 1,024 elements | 2,097.2 | 1,540.1 | 1.36× faster |
| greater equal | 1,024 elements | 769.3 | 564.8 | 1.36× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 8,322.5 | 6,094.8 | 1.37× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 4,705.5 | 3,435.9 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,505.9 | 2,559.8 | 1.37× faster |
| Output reuse: bitwise xor **Below 2.0×** | 512 × 3, int64 | 1,444.0 | 1,054.0 | 1.37× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 15,769.0 | 11,485.0 | 1.37× faster |
| Output reuse: cumsum **Below 2.0×** | 512 × 32, float64, transposed, axis 0 | 42,893.0 | 31,232.5 | 1.37× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,294.0 | 1,668.5 | 1.37× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 129,600.2 | 94,215.2 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,500.0 | 6,900.1 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,193.2 | 1,588.8 | 1.38× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 4,337.1 | 3,136.7 | 1.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,583.6 | 3,301.2 | 1.39× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 834.2 | 600.2 | 1.39× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 18,279.3 | 13,131.6 | 1.39× faster |
| less equal | 1,024 elements | 705.6 | 506.0 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,549.6 | 2,536.7 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Column-major output: add | 128 × 256, int64, transposed | 19,342.7 | 13,794.8 | 1.40× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 4,706.6 | 3,356.6 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 7,945.0 | 5,659.5 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,489.1 | 2,482.0 | 1.41× faster |
| sqrt out **Below 2.0×** | 512 elements | 830.0 | 590.0 | 1.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 23,100.0 | 16,400.0 | 1.41× faster |
| integer operator.not equal | 1,024 elements, int64 | 826.9 | 586.5 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,499.9 | 3,900.0 | 1.41× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 6,151.6 | 4,360.5 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,400.0 | 3,800.0 | 1.42× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,383.3 | 11,517.2 | 1.42× faster |
| Output reuse: bitwise or **Below 2.0×** | 512 × 3, int64 | 1,501.0 | 1,054.2 | 1.42× faster |
| integer operator.less | 1,024 elements, int64 | 845.7 | 593.7 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,699.9 | 4,000.0 | 1.42× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,532,566.0 | 1,074,377.7 | 1.43× faster |
| pow | 3 elements | 470.8 | 329.6 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 8,077.9 | 5,652.2 | 1.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,700.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,800.0 | 17,950.0 | 1.44× faster |
| float64 | scalar 3 | 141.7 | 98.5 | 1.44× faster |
| float64 | scalar 1,024 | 141.5 | 98.3 | 1.44× faster |
| integer operator.equal | 1,024 elements, int64 | 847.9 | 588.9 | 1.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,800.0 | 6,799.9 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,399.9 | 1.44× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 26,455.9 | 18,344.2 | 1.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,100.1 | 7,000.1 | 1.44× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 26,634.4 | 18,428.4 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,550.0 | 15,600.0 | 1.45× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 25,350.9 | 17,521.3 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,100.0 | 13,200.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 3,800.0 | 1.45× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,050.0 | 15,200.0 | 1.45× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 3,020.0 | 2,080.0 | 1.45× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 23,398.3 | 16,096.3 | 1.45× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 736.8 | 505.8 | 1.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,200.0 | 7,000.1 | 1.46× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,542.2 | 3,109.0 | 1.46× faster |
| Array method: prod | 1,024 elements | 2,036.5 | 1,393.5 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,300.1 | 15,250.0 | 1.46× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 22,000.1 | 15,000.0 | 1.47× faster |
| power | 3 elements | 483.9 | 329.5 | 1.47× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 450.3 | 305.2 | 1.48× faster |
| integer operator.greater | 1,024 elements, int64 | 871.1 | 590.2 | 1.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,200.0 | 6,900.1 | 1.48× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 4,659.8 | 3,143.4 | 1.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,700.0 | 12,600.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,900.0 | 3,300.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,920.7 | 2,630.9 | 1.49× faster |
| Output reuse: nanmax across rows **Below 2.0×** | 512 × 64, float64 | 59,629.3 | 39,984.2 | 1.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,950.0 | 1.49× faster |
| integer operator.greater equal | 1,024 elements, int64 | 886.6 | 592.5 | 1.50× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,843.3 | 9,915.8 | 1.50× faster |
| integer minimum | 1,024 elements, int64 | 806.3 | 537.9 | 1.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,199.9 | 12,800.1 | 1.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,350.0 | 16,900.0 | 1.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 29,300.0 | 19,500.0 | 1.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,200.0 | 19,400.0 | 1.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,650.0 | 17,000.0 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,100.1 | 15,300.0 | 1.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 29,350.0 | 19,400.0 | 1.51× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 598.2 | 394.5 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,450.0 | 14,800.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 25,800.0 | 17,000.0 | 1.52× faster |
| integer operator.less equal | 1,024 elements, int64 | 891.2 | 586.8 | 1.52× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 614.5 | 404.2 | 1.52× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,036.3 | 3,969.0 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,271.1 | 3,464.1 | 1.52× faster |
| random.seed | seed value | 1,436.5 | 943.8 | 1.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,700.0 | 16,800.0 | 1.53× faster |
| right shift | 1,024 elements | 1,891.7 | 1,235.8 | 1.53× faster |
| subtract | 3 elements | 428.8 | 280.1 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 3,200.0 | 1.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,200.0 | 17,100.0 | 1.53× faster |
| multiply | 3 elements | 430.5 | 279.8 | 1.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,850.0 | 16,800.0 | 1.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,968.4 | 2,576.6 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,700.0 | 3,700.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,099.9 | 3,300.0 | 1.55× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 456.7 | 294.5 | 1.55× faster |
| integer maximum | 1,024 elements, int64 | 825.8 | 530.5 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,298.8 | 3,401.2 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,329.3 | 2,134.4 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,298.4 | 3,393.0 | 1.56× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 546.3 | 349.8 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 4,158.2 | 2,641.8 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,199.9 | 3,300.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,050.0 | 14,550.1 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,599.9 | 2,900.0 | 1.59× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,460.0 | 920.0 | 1.59× faster |
| Output reuse: logical and **Below 2.0×** | 512 × 3, float64 | 4,668.3 | 2,940.5 | 1.59× faster |
| add | 3 elements | 432.3 | 271.7 | 1.59× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,348.0 | 17,174.5 | 1.59× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 4,875.4 | 3,057.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.1 | 4,200.0 | 1.60× faster |
| Output reuse: cumprod **Below 2.0×** | 512 × 32, float64, packed, axis 0 | 34,625.3 | 21,663.2 | 1.60× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 514.7 | 322.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,213.7 | 2,006.6 | 1.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,991.0 | 2,491.0 | 1.60× faster |
| iterable | 3 elements | 131.5 | 82.0 | 1.60× faster |
| Array method: ravel | 1,024 elements | 148.4 | 92.4 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 625.2 | 386.8 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,350.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,400.0 | 1.62× faster |
| abs | 1,024 elements | 723.4 | 447.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,650.0 | 4,100.0 | 1.62× faster |
| iterable | 1,024 elements | 132.0 | 81.3 | 1.62× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,995.0 | 1,840.0 | 1.63× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 651.0 | 399.5 | 1.63× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 594.0 | 364.5 | 1.63× faster |
| bitwise invert | 1,024 elements | 1,048.4 | 643.2 | 1.63× faster |
| Array method: ravel | 3 elements | 149.7 | 91.7 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 442,039.5 | 270,597.0 | 1.63× faster |
| invert | 1,024 elements | 1,048.8 | 641.2 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,307.0 | 3,240.2 | 1.64× faster |
| random.randint | 1,024 elements | 12,405.5 | 7,536.0 | 1.65× faster |
| Column-major output: add | 16 × 8, float64, transposed | 611.8 | 370.3 | 1.65× faster |
| bitwise not | 1,024 elements | 1,051.3 | 635.3 | 1.65× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,826.7 | 1,705.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,550.0 | 3,950.0 | 1.66× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 545.7 | 328.3 | 1.66× faster |
| Output reuse: copysign **Below 2.0×** | 512 × 3, float64 | 3,832.5 | 2,299.7 | 1.67× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 900.0 | 1.67× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,350.0 | 810.0 | 1.67× faster |
| floor divide | 3 elements | 464.9 | 277.9 | 1.67× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 674.3 | 402.8 | 1.67× faster |
| operator.right shift | 1,024 elements | 2,039.2 | 1,217.1 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 488.0 | 290.3 | 1.68× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,359.0 | 807.5 | 1.68× faster |
| absolute | 1,024 elements | 740.4 | 438.6 | 1.69× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 544.7 | 322.3 | 1.69× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 544.8 | 321.8 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,950.0 | 4,100.0 | 1.70× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 666.3 | 393.0 | 1.70× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 516.0 | 304.0 | 1.70× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,191.3 | 700.5 | 1.70× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 628.9 | 369.5 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,350.0 | 10,700.1 | 1.71× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 517.8 | 301.7 | 1.72× faster |
| nvarray | 3 elements | 190.0 | 110.5 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,099.9 | 12,250.0 | 1.72× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,965.5 | 1,141.0 | 1.72× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 526.5 | 305.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,025.4 | 3,489.5 | 1.73× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 541.0 | 312.8 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,390.6 | 3,692.2 | 1.73× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,900.0 | 3,400.0 | 1.74× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 514.2 | 295.8 | 1.74× faster |
| linalg.norm | 1,024 elements | 1,486.1 | 854.2 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,800.0 | 10,200.0 | 1.75× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 456.2 | 260.7 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,042.6 | 3,437.5 | 1.76× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 462.0 | 262.5 | 1.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 1,726.0 | 977.7 | 1.77× faster |
| divide | 3 elements | 455.5 | 258.0 | 1.77× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,018.7 | 575.5 | 1.77× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 402,697.7 | 227,357.3 | 1.77× faster |
| true divide | 3 elements | 410.2 | 231.4 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,799.9 | 10,600.0 | 1.77× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 5,585.2 | 3,148.4 | 1.77× faster |
| interp.periodic | 1,024 elements | 50,705.8 | 28,543.7 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 899.9 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 640.6 | 360.2 | 1.78× faster |
| integer operator.invert | 1,024 elements, int64 | 1,065.9 | 598.6 | 1.78× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,341.4 | 3,559.8 | 1.78× faster |
| integer divide | 1,024 elements, int64 | 2,583.7 | 1,448.4 | 1.78× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,525.0 | 3,650.0 | 1.79× faster |
| integer absolute | 1,024 elements, int64 | 1,078.2 | 600.9 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,768.7 | 3,768.4 | 1.80× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 444.2 | 247.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 3,000.0 | 1.80× faster |
| integer true divide | 1,024 elements, int64 | 2,599.7 | 1,441.8 | 1.80× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 704.8 | 390.3 | 1.81× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 507.8 | 281.0 | 1.81× faster |
| integer abs | 1,024 elements, int64 | 1,073.7 | 593.8 | 1.81× faster |
| unique | 1,024 elements | 14,989.5 | 8,289.1 | 1.81× faster |
| Column-major output: less | 16 × 8, float64, transposed | 498.8 | 275.5 | 1.81× faster |
| Output reuse: bitwise xor **Below 2.0×** | 8 × 3, int64 | 685.5 | 378.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 2,700.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 2,700.0 | 1.81× faster |
| isscalar | 3 elements | 683.0 | 374.2 | 1.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,099.2 | 2,245.7 | 1.83× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 520.2 | 284.8 | 1.83× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 520.7 | 283.8 | 1.83× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,077.0 | 583.7 | 1.85× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 572.5 | 309.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,482.4 | 1,878.9 | 1.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,799.9 | 1.86× faster |
| 3D vector component-wise multiplication | pre-existing rows | 512.6 | 276.0 | 1.86× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 6,302.7 | 3,392.2 | 1.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 444.9 | 239.4 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,935.0 | 6,960.0 | 1.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,646.7 | 1,422.3 | 1.86× faster |
| 3D vector subtraction | pre-existing rows | 508.9 | 273.2 | 1.86× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 662.0 | 355.0 | 1.86× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 672.7 | 360.5 | 1.87× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 16,966.3 | 9,092.2 | 1.87× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 596.5 | 319.0 | 1.87× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,500.5 | 1,336.2 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.1 | 4,200.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,399.9 | 1,800.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| zeros | 3 elements | 190.4 | 100.8 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,799.9 | 1.89× faster |
| normalize | 1,024 elements | 3,070.2 | 1,624.7 | 1.89× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 22,442.5 | 11,874.2 | 1.89× faster |
| 2D vector subtraction | pre-existing rows | 508.0 | 268.7 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,805.5 | 2,541.8 | 1.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,654.7 | 1,932.0 | 1.89× faster |
| zeros | 1,024 elements | 327.2 | 172.8 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,495.0 | 7,115.0 | 1.90× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 1,000.0 | 1.90× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 455,973.0 | 239,931.3 | 1.90× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,152.0 | 605.5 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,800.0 | 5,150.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 5,300.0 | 1.91× faster |
| empty | 3 elements | 186.2 | 97.7 | 1.91× faster |
| 2D vector component-wise multiplication | pre-existing rows | 517.8 | 271.5 | 1.91× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,200.0 | 1.91× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 567.0 | 297.0 | 1.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,750.0 | 13,450.0 | 1.91× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 710.5 | 369.7 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,250.0 | 15,200.0 | 1.92× faster |
| size | 3 elements | 244.5 | 127.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,000.0 | 4,150.0 | 1.93× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 457.0 | 237.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| size | 1,024 elements | 244.2 | 126.5 | 1.93× faster |
| Arguments: empty like shape | 8 × 3, float64 | 431.8 | 223.5 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,264.1 | 3,239.1 | 1.93× faster |
| left shift | 1,024 elements | 1,646.7 | 851.3 | 1.93× faster |
| subtract | 1,024 elements | 773.9 | 399.9 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 3,100.0 | 1.94× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,961.1 | 3,590.6 | 1.94× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 528,112.0 | 271,986.3 | 1.94× faster |
| mod | 1,024 elements | 14,962.0 | 7,703.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,599.9 | 1,850.0 | 1.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,500.0 | 13,100.0 | 1.95× faster |
| remainder | 1,024 elements | 14,843.0 | 7,623.7 | 1.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,500.0 | 13,600.1 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,845.3 | 1,973.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| fmax | 3 elements | 501.8 | 257.2 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,831.2 | 4,012.1 | 1.95× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,110.2 | 2,104.8 | 1.95× faster |
| Output reuse: bitwise and **Below 2.0×** | 8 × 3, int64 | 714.5 | 365.2 | 1.96× faster |
| prod | 1,024 elements | 2,364.0 | 1,208.3 | 1.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,800.0 | 15,200.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,200.0 | 5,199.9 | 1.96× faster |
| 2D vector addition | pre-existing rows | 512.9 | 261.3 | 1.96× faster |
| 3D vector addition | pre-existing rows | 521.1 | 265.4 | 1.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,350.0 | 13,400.0 | 1.97× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 545.7 | 277.5 | 1.97× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 546.8 | 277.7 | 1.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,000.0 | 13,200.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,891.8 | 4,004.7 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,250.0 | 5,200.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.1 | 3,600.0 | 1.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,650.0 | 13,000.0 | 1.97× faster |
| Output reuse: nanmin across strided rows **Below 2.0×** | 512 × 64, float64, step 2 | 85,559.5 | 43,346.2 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,899.9 | 4,000.0 | 1.97× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 574.5 | 290.0 | 1.98× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 6,252.0 | 3,154.7 | 1.98× faster |
| nvarray | 1,024 elements | 327.0 | 164.5 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 761.3 | 382.4 | 1.99× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,209.4 | 2,113.3 | 1.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,000.1 | 4,000.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 529.5 | 264.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 605.5 | 302.0 | 2.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 733.0 | 364.3 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,945.7 | 1,956.3 | 2.02× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 89,686.0 | 44,430.2 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,299.9 | 4,100.0 | 2.02× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,531.0 | 1,250.0 | 2.02× faster |
| isscalar | 1,024 elements | 667.2 | 329.5 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,220.7 | 2,577.5 | 2.03× faster |
| Output reuse: floor divide | 8 × 3, float64 | 905.0 | 446.8 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,299.9 | 3,600.0 | 2.03× faster |
| frombuffer.writable | 3 elements | 272.5 | 134.3 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 4,014.1 | 1,971.9 | 2.04× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 580.5 | 284.2 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,287.5 | 2,586.8 | 2.04× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 747.7 | 364.8 | 2.05× faster |
| integer remainder | 3 elements, int64 | 438.8 | 214.0 | 2.05× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,200.0 | 3,500.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,085.9 | 1,985.5 | 2.06× faster |
| array equal | 1,024 elements | 2,053.0 | 997.3 | 2.06× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 612.1 | 296.9 | 2.06× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,170.1 | 2,022.0 | 2.06× faster |
| integer add | 3 elements, int64 | 427.4 | 207.2 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,100.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,499.9 | 2.07× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,043.2 | 3,406.8 | 2.07× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 462.3 | 223.2 | 2.07× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,411.2 | 3,577.2 | 2.07× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 600.5 | 289.8 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,783.6 | 2,787.1 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,758.6 | 2,293.0 | 2.08× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 465.3 | 224.2 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,780.5 | 3,747.3 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 740.6 | 356.2 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,250.0 | 2.08× faster |
| Arguments: transpose axes | 512 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 606.3 | 291.0 | 2.08× faster |
| Output reuse: abs | 512 × 3, float64 | 814.5 | 390.8 | 2.08× faster |
| arcsinh | 3 elements | 462.3 | 221.5 | 2.09× faster |
| integer mod | 3 elements, int64 | 439.9 | 210.5 | 2.09× faster |
| matmul | 1,024 elements | 1,012.1 | 484.1 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,922.3 | 1,875.0 | 2.09× faster |
| frombuffer.writable | 1,024 elements | 273.0 | 130.5 | 2.09× faster |
| fmin | 3 elements | 519.5 | 248.3 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,874.6 | 1,851.6 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,119.9 | 1,962.1 | 2.10× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,076.6 | 3,369.9 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 359.2 | 171.0 | 2.10× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 82,335.2 | 39,110.3 | 2.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,950.0 | 1,400.0 | 2.11× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 9,237.8 | 4,376.2 | 2.11× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 617.8 | 292.0 | 2.12× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 475.0 | 224.5 | 2.12× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,070.0 | 1,920.0 | 2.12× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,494.0 | 704.5 | 2.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,535.9 | 722.7 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,450.0 | 3,500.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.1 | 3,100.0 | 2.13× faster |
| Arguments: empty like shape | 512 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,880.0 | 2,750.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,790.6 | 3,173.8 | 2.14× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 898.0 | 419.7 | 2.14× faster |
| operator.left shift | 1,024 elements | 1,699.8 | 793.3 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 700.0 | 2.14× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 429,778.5 | 200,108.2 | 2.15× faster |
| empty | 1,024 elements | 235.1 | 109.4 | 2.15× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 633.0 | 294.2 | 2.15× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 21,857.2 | 10,149.0 | 2.15× faster |
| frombuffer | 3 elements | 284.5 | 131.5 | 2.16× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,538.7 | 710.9 | 2.16× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,850.5 | 853.8 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,854.7 | 855.5 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,867.0 | 857.5 | 2.18× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,570.0 | 720.0 | 2.18× faster |
| count nonzero | 128 values, packed bool | 256.3 | 117.5 | 2.18× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,521.9 | 696.9 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| Output reuse: sin | 8 × 3, float64 | 456.7 | 208.5 | 2.19× faster |
| left shift | 3 elements | 426.1 | 194.5 | 2.19× faster |
| sin out | 8 elements | 440.0 | 200.0 | 2.20× faster |
| in-place floor divide | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 525.5 | 238.8 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,968.5 | 2,707.7 | 2.20× faster |
| sqrt out | 8 elements | 420.0 | 190.0 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 5,033.3 | 2,272.3 | 2.22× faster |
| integer floor divide | 3 elements, int64 | 446.7 | 201.6 | 2.22× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,987.5 | 896.8 | 2.22× faster |
| Output reuse: tan | 8 × 3, float64 | 496.0 | 223.5 | 2.22× faster |
| isinf | 3 elements | 398.8 | 179.7 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,814.5 | 1,717.2 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,822.3 | 1,719.9 | 2.22× faster |
| arcsin | 3 elements | 435.7 | 195.8 | 2.23× faster |
| isnan | 3 elements | 401.3 | 180.3 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,628.1 | 1,627.0 | 2.23× faster |
| log10 | 3 elements | 433.7 | 194.3 | 2.23× faster |
| Output reuse: cos | 8 × 3, float64 | 461.8 | 206.8 | 2.23× faster |
| arctan | 3 elements | 412.2 | 184.3 | 2.24× faster |
| frombuffer | 1,024 elements | 285.2 | 127.3 | 2.24× faster |
| signbit | 3 elements | 423.0 | 188.8 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,557.8 | 1,587.1 | 2.24× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 91,105.0 | 40,518.3 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| log1p | 3 elements | 419.7 | 186.5 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,605.9 | 1,602.3 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,157.0 | 514.1 | 2.25× faster |
| exp | 3 elements | 430.3 | 191.0 | 2.25× faster |
| square | 3 elements | 421.7 | 187.0 | 2.26× faster |
| 3D vector component-wise division | pre-existing rows | 500.2 | 221.7 | 2.26× faster |
| expm1 | 3 elements | 432.8 | 191.5 | 2.26× faster |
| log2 | 3 elements | 428.5 | 189.5 | 2.26× faster |
| right shift | 3 elements | 418.8 | 185.0 | 2.26× faster |
| Array method: astype | 1,024 elements | 1,007.7 | 444.9 | 2.27× faster |
| where(condition): 2d | 512 × 2 | 6,620.0 | 2,920.0 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,091.0 | 2,685.8 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,496.1 | 1,541.4 | 2.27× faster |
| empty like | 3 elements | 314.3 | 138.5 | 2.27× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 21,462.5 | 9,452.8 | 2.27× faster |
| cumprod | 1,024 elements | 5,017.4 | 2,203.8 | 2.28× faster |
| sinh | 3 elements | 447.0 | 196.3 | 2.28× faster |
| log | 3 elements | 436.3 | 191.2 | 2.28× faster |
| Output reuse: floor | 8 × 3, float64 | 359.5 | 157.5 | 2.28× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 20,578.3 | 8,993.8 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,658.2 | 724.2 | 2.29× faster |
| isfinite | 3 elements | 412.5 | 180.0 | 2.29× faster |
| Arguments: transpose axes | 8 × 3, float64 | 506.8 | 221.0 | 2.29× faster |
| fmin.different | 3 elements | 485.7 | 211.5 | 2.30× faster |
| integer multiply | 1,024 elements, int64 | 1,087.7 | 473.4 | 2.30× faster |
| 2D vector component-wise division | pre-existing rows | 496.9 | 216.2 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: add | 512 × 3, float64 | 898.3 | 390.5 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,607.4 | 1,567.2 | 2.30× faster |
| dot | 1,024 elements | 834.4 | 362.0 | 2.30× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 622.5 | 270.0 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,685.9 | 731.2 | 2.31× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,305.5 | 9,176.8 | 2.32× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 670.3 | 288.5 | 2.32× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,398.5 | 2,323.5 | 2.32× faster |
| Output reuse: left shift | 8 × 3, int64 | 734.0 | 315.8 | 2.32× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,087.9 | 2,188.3 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,391.8 | 597.7 | 2.33× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 514.7 | 221.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,631.6 | 1,559.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,043.7 | 3,022.3 | 2.33× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,771.2 | 1,617.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| where(condition): 1d | 8 elements | 420.0 | 180.0 | 2.33× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,727.0 | 2,025.5 | 2.33× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 616.0 | 263.7 | 2.34× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,451.2 | 621.1 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,007.8 | 1,710.9 | 2.34× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,099.9 | 2,600.0 | 2.35× faster |
| square | 1,024 elements | 749.2 | 319.3 | 2.35× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,521.7 | 648.2 | 2.35× faster |
| clip | 64 × 64, int64, broadcast array bounds | 12,121.8 | 5,157.3 | 2.35× faster |
| floor | 3 elements | 412.7 | 175.5 | 2.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 379.2 | 161.2 | 2.35× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,469.2 | 8,700.8 | 2.35× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 33,045.2 | 14,043.0 | 2.35× faster |
| Array method: flatten | 3 elements | 276.6 | 117.3 | 2.36× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,171.9 | 496.5 | 2.36× faster |
| logical or | 1,024 elements | 1,537.0 | 650.8 | 2.36× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 562.0 | 237.8 | 2.36× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,515.0 | 640.0 | 2.37× faster |
| fromiter | 3 elements | 713.2 | 301.0 | 2.37× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 696.3 | 293.7 | 2.37× faster |
| Output reuse: subtract | 512 × 3, float64 | 916.7 | 386.5 | 2.37× faster |
| deg2rad | 3 elements | 395.2 | 166.5 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| array equiv | 1,024 elements | 2,547.7 | 1,072.2 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,709.4 | 1,560.9 | 2.38× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 455.5 | 191.5 | 2.38× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 680.5 | 285.2 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,685.2 | 705.5 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,712.1 | 714.8 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 358.0 | 149.3 | 2.40× faster |
| Output reuse: ceil | 8 × 3, float64 | 361.0 | 150.5 | 2.40× faster |
| rad2deg | 3 elements | 390.9 | 162.9 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| integer negative | 1,024 elements, int64 | 688.8 | 286.4 | 2.41× faster |
| Output reuse: multiply | 512 × 3, float64 | 942.2 | 390.3 | 2.41× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,460.2 | 2,674.2 | 2.42× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 475.2 | 196.7 | 2.42× faster |
| Output reuse: right shift | 8 × 3, int64 | 723.0 | 299.2 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,686.3 | 1,525.0 | 2.42× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,137.5 | 470.3 | 2.42× faster |
| where(condition): 2d | 8 × 2 | 750.0 | 310.0 | 2.42× faster |
| Arguments: bincount weights | 512 elements | 1,210.0 | 500.0 | 2.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,477.7 | 2,262.5 | 2.42× faster |
| Array protocol: pickle | 3 int64 elements | 5,885.8 | 2,426.4 | 2.43× faster |
| Array protocol: unpickle | 3 int64 elements | 3,691.3 | 1,520.0 | 2.43× faster |
| degrees | 3 elements | 397.9 | 163.7 | 2.43× faster |
| ceil | 3 elements | 403.5 | 166.0 | 2.43× faster |
| Arguments: fromiter count | 8 Python integers | 791.3 | 325.5 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,141.4 | 469.5 | 2.43× faster |
| isclose | 128 × 128, strided float64, broadcast column | 70,375.0 | 28,930.0 | 2.43× faster |
| column stack | 1,024 elements | 3,222.8 | 1,323.7 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,880.9 | 1,593.0 | 2.44× faster |
| squeeze | 1 × 16 × 64 | 366.0 | 150.2 | 2.44× faster |
| around.decimals | 3 elements | 2,736.5 | 1,122.8 | 2.44× faster |
| ndim | 3 elements | 212.2 | 87.0 | 2.44× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,150.0 | 1,290.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,555.1 | 2,274.2 | 2.44× faster |
| ndim | 1,024 elements | 212.2 | 86.8 | 2.44× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,504.8 | 614.5 | 2.45× faster |
| Array method: copy | 3 elements | 277.7 | 113.3 | 2.45× faster |
| radians | 3 elements | 398.6 | 162.5 | 2.45× faster |
| Column-major output: square | 16 × 8, float64, transposed | 611.0 | 249.0 | 2.45× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,139.5 | 463.3 | 2.46× faster |
| allclose | 128 × 128, strided float64, broadcast column | 72,212.3 | 29,327.0 | 2.46× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.8 | 457.0 | 2.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,944.9 | 1,600.8 | 2.46× faster |
| linspace: dtype=int64 | 512 samples | 8,160.0 | 3,310.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| hypot | 3 elements | 454.3 | 184.1 | 2.47× faster |
| arctan2 | 3 elements | 535.3 | 216.4 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,056.6 | 1,639.8 | 2.47× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,100.0 | 2,060.0 | 2.48× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 29,029.0 | 11,725.0 | 2.48× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 210.0 | 2.48× faster |
| Arguments: astype dtype | 8 × 3, float64 | 388.0 | 156.5 | 2.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 2,500.0 | 2.48× faster |
| interp.unordered | 1,024 elements | 39,068.0 | 15,741.5 | 2.48× faster |
| integer operator.power | 1,024 elements, int64 | 2,245.2 | 902.1 | 2.49× faster |
| Array method: astype | 3 elements | 373.9 | 149.7 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,514.5 | 605.9 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 600.0 | 2.50× faster |
| logical and | 3 elements | 435.4 | 173.5 | 2.51× faster |
| squared length | 128 values, packed bool | 256.0 | 102.0 | 2.51× faster |
| Output reuse: square | 8 × 3, float64 | 348.5 | 138.7 | 2.51× faster |
| inner | 1,024 elements | 1,070.5 | 426.0 | 2.51× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,880.1 | 2,339.1 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,969.5 | 1,577.3 | 2.52× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 559.2 | 222.0 | 2.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,938.3 | 1,562.5 | 2.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,549.6 | 4,976.6 | 2.52× faster |
| squared distance | 1,024 elements | 1,925.0 | 762.9 | 2.52× faster |
| transpose | 16 × 64 | 397.0 | 157.3 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,924.6 | 1,553.1 | 2.53× faster |
| integer power | 1,024 elements, int64 | 2,129.0 | 841.2 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,073.3 | 423.0 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,951.6 | 1,553.5 | 2.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,141.0 | 448.4 | 2.54× faster |
| Output reuse: sign | 8 × 3, float64 | 363.5 | 142.7 | 2.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 5,224.2 | 2,050.0 | 2.55× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 952.2 | 373.3 | 2.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,182.4 | 461.7 | 2.56× faster |
| reshape | 1,024 elements | 713.0 | 278.2 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,418.4 | 553.1 | 2.56× faster |
| round.decimals | 3 elements | 2,699.7 | 1,051.5 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 770.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,558.2 | 605.9 | 2.57× faster |
| integer pow | 1,024 elements, int64 | 2,152.9 | 836.1 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 916.7 | 355.5 | 2.58× faster |
| Output reuse: sqrt | 8 × 3, float64 | 390.5 | 151.2 | 2.58× faster |
| bitwise invert | 3 elements | 395.3 | 152.9 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,384.0 | 535.2 | 2.59× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,547.3 | 597.7 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,862.5 | 1,491.4 | 2.59× faster |
| operator.matmul | 1,024 elements | 1,005.0 | 387.5 | 2.59× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,691.8 | 652.3 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,497.3 | 577.3 | 2.59× faster |
| invert | 3 elements | 396.8 | 152.9 | 2.60× faster |
| integer negative | 3 elements, int64 | 399.4 | 153.8 | 2.60× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 46,993.5 | 18,092.0 | 2.60× faster |
| integer operator.add | 3 elements, int64 | 474.0 | 182.4 | 2.60× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,204.0 | 463.3 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,451.2 | 557.8 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,569.1 | 1,755.5 | 2.60× faster |
| copysign | 3 elements | 495.2 | 190.2 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,503.5 | 577.3 | 2.60× faster |
| Arguments: tobytes order | 8 × 3, float64 | 414.2 | 159.0 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,502.0 | 576.2 | 2.61× faster |
| bitwise not | 3 elements | 399.1 | 152.9 | 2.61× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,090.2 | 417.2 | 2.61× faster |
| Output reuse: radians | 8 × 3, float64 | 368.8 | 141.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,525.0 | 1,729.7 | 2.62× faster |
| integer operator.power | 3 elements, int64 | 469.6 | 179.3 | 2.62× faster |
| fabs | 3 elements | 406.0 | 155.0 | 2.62× faster |
| integer operator.remainder | 3 elements, int64 | 483.6 | 184.5 | 2.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,165.2 | 444.5 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,573.0 | 600.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,402.7 | 534.4 | 2.62× faster |
| minimum | 3 elements | 432.4 | 164.4 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,430.1 | 543.4 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,389.1 | 527.3 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 937.5 | 355.5 | 2.64× faster |
| shape | 3 elements | 222.5 | 84.3 | 2.64× faster |
| shape | 1,024 elements | 227.0 | 86.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,509.8 | 1,328.5 | 2.64× faster |
| Arguments: interp period | 512 elements | 22,035.0 | 8,340.0 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,897.7 | 1,475.0 | 2.64× faster |
| atleast 1d | 1,024 elements | 269.8 | 102.0 | 2.65× faster |
| linspace: dtype=float64 | 512 samples | 6,510.0 | 2,460.0 | 2.65× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,162.1 | 439.1 | 2.65× faster |
| maximum | 3 elements | 433.0 | 163.6 | 2.65× faster |
| count nonzero | 1,024 elements | 986.0 | 371.8 | 2.65× faster |
| atleast 2d | 1,024 elements | 512.0 | 192.8 | 2.66× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,560.2 | 1,715.6 | 2.66× faster |
| count nonzero | 3 elements | 294.3 | 110.7 | 2.66× faster |
| transpose | 1 × 3 | 411.7 | 154.8 | 2.66× faster |
| result type | 3 elements | 215.7 | 81.1 | 2.66× faster |
| Column-major output: add | 16 × 8, int64, transposed | 709.8 | 266.7 | 2.66× faster |
| empty like | 1,024 elements | 357.5 | 134.3 | 2.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| rint | 3 elements | 435.0 | 163.0 | 2.67× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 658.0 | 246.5 | 2.67× faster |
| operator.floordiv | 3 elements | 496.9 | 186.0 | 2.67× faster |
| Output reuse: logical not | 8 × 3, float64 | 354.0 | 132.5 | 2.67× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,080.0 | 404.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,090.2 | 407.8 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,621.5 | 1,728.1 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,548.8 | 1,326.6 | 2.68× faster |
| result type | 1,024 elements | 216.8 | 81.0 | 2.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,050.0 | 1,513.0 | 2.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,212.8 | 453.0 | 2.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 14,264.5 | 5,318.8 | 2.68× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 13,708.2 | 5,111.0 | 2.68× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,327.0 | 494.5 | 2.68× faster |
| squared length | 1,024 elements | 945.6 | 352.1 | 2.69× faster |
| integer operator.negative | 1,024 elements, int64 | 745.6 | 277.5 | 2.69× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,035.5 | 4,104.5 | 2.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,302.0 | 484.0 | 2.69× faster |
| atleast 1d | 3 elements | 274.5 | 102.0 | 2.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,394.1 | 516.8 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 956.5 | 354.5 | 2.70× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,350.0 | 500.0 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 872.3 | 322.5 | 2.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,031.5 | 381.0 | 2.71× faster |
| logical not | 3 elements | 397.5 | 146.6 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 444.0 | 163.5 | 2.72× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,200.0 | 441.8 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,279.7 | 471.1 | 2.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,452.0 | 2,740.2 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,498.4 | 550.8 | 2.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 523.4 | 192.2 | 2.72× faster |
| concatenate | 3 elements | 722.0 | 265.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| arccos | 3 elements | 408.8 | 149.5 | 2.73× faster |
| Array method: copy | 1,024 elements | 515.0 | 188.3 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 937.0 | 342.5 | 2.74× faster |
| Arguments: searchsorted right | 512 elements | 1,150.0 | 420.0 | 2.74× faster |
| unique: return counts | 512 elements | 13,575.0 | 4,950.0 | 2.74× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,462.5 | 532.8 | 2.74× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 594.7 | 216.5 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.1 | 2,400.0 | 2.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,205.9 | 438.3 | 2.75× faster |
| isclose | 128 × 128, strided int64, broadcast column | 71,620.0 | 26,019.7 | 2.75× faster |
| operator.right shift | 3 elements | 472.0 | 171.3 | 2.76× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,370.7 | 496.9 | 2.76× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 32,340.0 | 11,703.3 | 2.76× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 930.8 | 336.5 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,519.5 | 549.2 | 2.77× faster |
| integer add | 1,024 elements, int64 | 1,128.1 | 407.6 | 2.77× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,420.0 | 513.0 | 2.77× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,332.4 | 481.3 | 2.77× faster |
| Output reuse: isfinite | 8 × 3, float64 | 358.5 | 129.5 | 2.77× faster |
| operator.left shift | 3 elements | 472.7 | 170.6 | 2.77× faster |
| squared length | 128 values, stepped bool | 308.3 | 111.0 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,999.9 | 1,800.0 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| sin | 3 elements | 398.2 | 143.3 | 2.78× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,324.6 | 476.6 | 2.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,354.3 | 486.7 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,569.9 | 564.1 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,271.9 | 1,891.8 | 2.79× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.8 | 466.4 | 2.79× faster |
| sum | 16,384 values, packed bool | 14,520.2 | 5,202.8 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.1 | 2,400.0 | 2.79× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 524.2 | 187.5 | 2.80× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,519.8 | 543.5 | 2.80× faster |
| trunc | 3 elements | 416.8 | 149.0 | 2.80× faster |
| atleast 2d | 3 elements | 507.8 | 181.5 | 2.80× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,900.5 | 678.8 | 2.80× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,704.2 | 607.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,050.0 | 1,800.0 | 2.81× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,120.3 | 399.2 | 2.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,035.5 | 368.0 | 2.81× faster |
| Output reuse: maximum | 8 × 3, float64 | 601.0 | 213.5 | 2.81× faster |
| cos | 3 elements | 399.0 | 141.6 | 2.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 866.2 | 307.3 | 2.82× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 3,020.0 | 1,070.0 | 2.82× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,523.0 | 538.3 | 2.83× faster |
| Output reuse: remainder | 8 × 3, float64 | 968.3 | 342.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,120.3 | 395.3 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,160.9 | 409.4 | 2.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,361.3 | 479.7 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,529.3 | 538.3 | 2.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,157.0 | 407.0 | 2.84× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,542.2 | 1,244.5 | 2.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,394.5 | 489.8 | 2.85× faster |
| diagonal | 1 × 3 | 763.0 | 267.5 | 2.85× faster |
| integer absolute | 3 elements, int64 | 386.1 | 135.3 | 2.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,729.3 | 605.5 | 2.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,000.0 | 4,200.0 | 2.86× faster |
| reshape | 3 elements | 733.2 | 256.5 | 2.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,337.5 | 467.2 | 2.86× faster |
| sqrt | 3 elements | 392.0 | 136.8 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,562.1 | 1,242.2 | 2.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,335.2 | 465.6 | 2.87× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,045.3 | 3,153.0 | 2.87× faster |
| integer abs | 3 elements, int64 | 386.5 | 134.7 | 2.87× faster |
| diagonal | 32 × 32 | 767.0 | 267.2 | 2.87× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,300.3 | 801.2 | 2.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,685.0 | 7,885.0 | 2.88× faster |
| unravel index | 3 elements | 928.3 | 322.5 | 2.88× faster |
| Output reuse: amin | 512 × 3, float64 | 15,210.7 | 5,282.5 | 2.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,795.3 | 623.4 | 2.88× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,868.8 | 1,689.8 | 2.88× faster |
| Array method: flatten | 1,024 elements | 545.3 | 188.9 | 2.89× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 657.0 | 227.5 | 2.89× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.8 | 465.2 | 2.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,130.9 | 391.4 | 2.89× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,366.8 | 472.7 | 2.89× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,353.5 | 468.0 | 2.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,007.0 | 1,385.5 | 2.89× faster |
| tan | 3 elements | 415.0 | 143.4 | 2.89× faster |
| concatenate | 1,024 elements | 1,321.2 | 456.5 | 2.89× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 26,595.8 | 9,188.2 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,350.0 | 1,500.0 | 2.90× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.4 | 1,688.3 | 2.90× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,050.0 | 1,393.0 | 2.91× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,389.8 | 477.7 | 2.91× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,382.8 | 475.0 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,460.5 | 500.8 | 2.92× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 546.9 | 187.5 | 2.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,735.5 | 594.5 | 2.92× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,694.9 | 580.5 | 2.92× faster |
| Arguments: bincount weights | 8 elements | 639.5 | 219.0 | 2.92× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,178.1 | 402.3 | 2.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| bincount | 3 elements | 426.0 | 145.2 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,299.9 | 1,800.0 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,150.4 | 390.6 | 2.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,047.3 | 355.5 | 2.95× faster |
| sign | 3 elements | 410.8 | 139.4 | 2.95× faster |
| array | 3 elements | 387.5 | 131.4 | 2.95× faster |
| nonzero | 3 elements | 577.5 | 195.8 | 2.95× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 26,664.7 | 9,040.2 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,950.0 | 4,050.0 | 2.95× faster |
| logical xor | 3 elements | 424.2 | 143.5 | 2.96× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,148.0 | 14,252.7 | 2.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,030.1 | 1,698.4 | 2.96× faster |
| Output reuse: minimum | 8 × 3, float64 | 659.3 | 222.0 | 2.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 946.7 | 318.2 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,727.0 | 580.1 | 2.98× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,398.8 | 469.5 | 2.98× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,577.7 | 1,535.9 | 2.98× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,450.8 | 486.7 | 2.98× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 728.0 | 244.0 | 2.98× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,577.0 | 1,531.6 | 2.99× faster |
| flip | 1,024 elements | 447.0 | 149.5 | 2.99× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 907.7 | 303.2 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,155.5 | 385.2 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 571.9 | 190.6 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 984.2 | 328.0 | 3.00× faster |
| positive | 3 elements | 393.3 | 131.0 | 3.00× faster |
| bitwise xor | 1,024 elements | 1,280.1 | 425.8 | 3.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,494.5 | 496.9 | 3.01× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,780.0 | 3,250.0 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,154.7 | 383.6 | 3.01× faster |
| Output reuse: isinf | 8 × 3, float64 | 359.2 | 119.3 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,156.6 | 384.0 | 3.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 989.5 | 328.0 | 3.02× faster |
| Output reuse: signbit | 8 × 3, float64 | 362.3 | 120.0 | 3.02× faster |
| absolute | 3 elements | 406.2 | 134.5 | 3.02× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,423.8 | 1,133.6 | 3.02× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,295.7 | 1,421.9 | 3.02× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,041.8 | 1,996.8 | 3.03× faster |
| linspace: dtype=bool | 512 samples | 7,475.0 | 2,470.0 | 3.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,498.8 | 494.5 | 3.03× faster |
| Output reuse: isnan | 8 × 3, float64 | 379.0 | 125.0 | 3.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,544.9 | 509.4 | 3.03× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,446.1 | 476.6 | 3.03× faster |
| abs | 3 elements | 413.2 | 136.1 | 3.04× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,167.6 | 384.4 | 3.04× faster |
| negative | 3 elements | 420.3 | 138.0 | 3.05× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,017.5 | 334.0 | 3.05× faster |
| sort | 3 elements, non-monotonic | 1,032.3 | 338.5 | 3.05× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,244.1 | 407.8 | 3.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,248.4 | 1,392.2 | 3.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,492.2 | 488.3 | 3.06× faster |
| linspace: retstep=True | 512 samples | 6,005.0 | 1,965.0 | 3.06× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.2 | 403.9 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,457.8 | 1,130.5 | 3.06× faster |
| flip | 3 elements | 448.5 | 146.3 | 3.07× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.9 | 394.9 | 3.07× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,151.2 | 375.0 | 3.07× faster |
| 3D vector absolute value | pre-existing rows | 435.4 | 141.8 | 3.07× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,092.5 | 355.2 | 3.08× faster |
| 2D vector absolute value | pre-existing rows | 433.6 | 140.9 | 3.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 935.4 | 303.5 | 3.08× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,482.8 | 480.9 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,541.4 | 499.6 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,322.7 | 1,723.4 | 3.09× faster |
| integer operator.add | 1,024 elements, int64 | 1,150.7 | 371.8 | 3.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 978.3 | 316.0 | 3.10× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,470.0 | 2,410.0 | 3.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,570.7 | 506.3 | 3.10× faster |
| frombuffer.offset | 1,024 elements | 594.5 | 191.3 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,459.8 | 469.5 | 3.11× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.5 | 394.5 | 3.11× faster |
| frombuffer.offset | 3 elements | 580.8 | 186.5 | 3.11× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,118.2 | 357.3 | 3.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,546.8 | 493.6 | 3.13× faster |
| Output reuse: negative | 8 × 3, float64 | 398.3 | 127.0 | 3.14× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,102.2 | 351.3 | 3.14× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 729.5 | 232.5 | 3.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,334.4 | 1,699.6 | 3.14× faster |
| logical or | 3 elements | 434.0 | 138.2 | 3.14× faster |
| Output reuse: abs | 8 × 3, float64 | 398.3 | 126.8 | 3.14× faster |
| integer positive | 3 elements, int64 | 401.1 | 127.6 | 3.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,546.5 | 491.4 | 3.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,556.3 | 494.1 | 3.15× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,172.7 | 371.9 | 3.15× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 893.0 | 282.8 | 3.16× faster |
| Output reuse: invert | 512 × 3, int64 | 1,126.0 | 356.5 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,675.4 | 1,796.5 | 3.16× faster |
| fliplr | 1,024 elements | 390.8 | 123.7 | 3.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 8,241.4 | 2,604.7 | 3.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,745.0 | 6,860.0 | 3.17× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,107.5 | 349.3 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,177.3 | 371.1 | 3.17× faster |
| integer greater | 3 elements, int64 | 423.1 | 133.3 | 3.17× faster |
| integer operator.negative | 3 elements, int64 | 419.5 | 131.8 | 3.18× faster |
| Output reuse: positive | 8 × 3, float64 | 390.3 | 122.5 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,235.5 | 387.5 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.9 | 392.2 | 3.20× faster |
| squeeze | 1 × 3 | 367.7 | 115.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.2 | 409.4 | 3.20× faster |
| integer minimum | 3 elements, int64 | 439.5 | 137.2 | 3.20× faster |
| integer equal | 3 elements, int64 | 422.4 | 131.7 | 3.21× faster |
| Output reuse: concatenate | 8 × 3, float64 | 936.0 | 291.7 | 3.21× faster |
| arange | 3 elements | 435.3 | 135.6 | 3.21× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,226.6 | 382.0 | 3.21× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.8 | 1,334.4 | 3.22× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,169.5 | 363.3 | 3.22× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,190.0 | 680.0 | 3.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,190.0 | 680.0 | 3.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,768.0 | 3.22× faster |
| diag | 3 elements | 1,257.0 | 389.8 | 3.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,893.0 | 1,826.2 | 3.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,871.1 | 1,819.1 | 3.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,515.6 | 469.5 | 3.23× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 570.3 | 176.6 | 3.23× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,725.0 | 6,720.0 | 3.23× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,240.2 | 383.6 | 3.23× faster |
| Output reuse: invert | 8 × 3, int64 | 364.3 | 112.5 | 3.24× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,151.2 | 354.7 | 3.25× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,723.8 | 531.0 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,381.6 | 733.2 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,199.2 | 368.8 | 3.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,353.1 | 1,336.7 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,050.0 | 1,550.0 | 3.26× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,168.8 | 358.6 | 3.26× faster |
| Output reuse: hypot | 8 × 3, float64 | 700.8 | 215.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,350.1 | 4,400.0 | 3.26× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 29,834.5 | 9,138.0 | 3.26× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,308.6 | 400.8 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,294.9 | 396.1 | 3.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,511.7 | 461.7 | 3.27× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.8 | 387.5 | 3.27× faster |
| integer operator.invert | 3 elements, int64 | 417.1 | 127.3 | 3.28× faster |
| integer maximum | 3 elements, int64 | 451.7 | 137.7 | 3.28× faster |
| operator.divmod | 3 elements | 1,386.0 | 421.2 | 3.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,321.9 | 401.6 | 3.29× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,278.5 | 387.5 | 3.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,320.7 | 400.0 | 3.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,272.3 | 385.2 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,493.0 | 452.0 | 3.30× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,321.5 | 400.0 | 3.30× faster |
| Output reuse: amax | 512 × 3, float64 | 15,353.2 | 4,642.2 | 3.31× faster |
| Output reuse: sum | 512 × 3, float64 | 7,238.2 | 2,188.3 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,497.7 | 452.3 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 15,900.0 | 4,800.0 | 3.31× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,160.0 | 350.0 | 3.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 14,600.0 | 4,400.0 | 3.32× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,221.1 | 367.2 | 3.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,550.0 | 465.6 | 3.33× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 921.0 | 276.5 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 16,000.0 | 4,800.0 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,272.0 | 381.0 | 3.34× faster |
| fliplr | 3 elements | 395.7 | 118.2 | 3.35× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,315.6 | 392.6 | 3.35× faster |
| integer greater equal | 3 elements, int64 | 420.3 | 125.4 | 3.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,188.3 | 1,246.1 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,484.4 | 441.4 | 3.36× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 9,021.5 | 2,680.5 | 3.37× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 73,793.2 | 21,917.0 | 3.37× faster |
| integer divmod | 3 elements, int64 | 1,330.5 | 395.1 | 3.37× faster |
| bool | scalar 3 | 299.0 | 88.7 | 3.37× faster |
| integer not equal | 3 elements, int64 | 423.0 | 125.4 | 3.37× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,376.2 | 407.8 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,850.0 | 4,100.0 | 3.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,363.3 | 1,290.6 | 3.38× faster |
| diag | 32 elements | 1,673.0 | 494.8 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,550.0 | 4,300.0 | 3.38× faster |
| bool | scalar 1,024 | 300.3 | 88.7 | 3.39× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,223.7 | 2,132.5 | 3.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,687.5 | 497.7 | 3.39× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,319.5 | 388.7 | 3.39× faster |
| bitwise xor | 3 elements | 426.8 | 125.6 | 3.40× faster |
| distance | 1,024 elements | 2,628.7 | 773.2 | 3.40× faster |
| equal | 3 elements | 465.8 | 137.0 | 3.40× faster |
| integer less | 3 elements, int64 | 419.9 | 123.4 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.7 | 378.1 | 3.40× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 5,888.3 | 1,729.0 | 3.41× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,318.0 | 386.7 | 3.41× faster |
| integer less equal | 3 elements, int64 | 423.1 | 124.1 | 3.41× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.5 | 382.0 | 3.41× faster |
| where | 1,024 elements | 2,453.8 | 719.1 | 3.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,100.0 | 3,250.0 | 3.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,509.0 | 1,027.3 | 3.42× faster |
| nanmin | 1,024 elements, finite/NaN | 3,565.5 | 1,043.8 | 3.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,560.2 | 1,334.8 | 3.42× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,359.0 | 397.7 | 3.42× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,365.6 | 399.6 | 3.42× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,341.4 | 392.2 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| linspace: endpoint=False | 512 samples | 5,110.0 | 1,490.0 | 3.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,230.0 | 650.0 | 3.43× faster |
| eye | 32 × 32 | 1,520.0 | 443.0 | 3.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.7 | 375.0 | 3.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 1,500.0 | 3.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,448.8 | 421.9 | 3.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,144.9 | 332.8 | 3.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,299.6 | 377.3 | 3.44× faster |
| less equal | 3 elements | 429.6 | 124.7 | 3.45× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,179.7 | 342.2 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 16,250.0 | 4,700.0 | 3.46× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,366.8 | 395.3 | 3.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,359.0 | 392.6 | 3.46× faster |
| less | 3 elements | 443.6 | 128.0 | 3.47× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,143.4 | 329.7 | 3.47× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,656.6 | 1,342.6 | 3.47× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,450.0 | 418.0 | 3.47× faster |
| not equal | 3 elements | 435.8 | 125.5 | 3.47× faster |
| Array method: prod | 3 elements | 822.7 | 236.8 | 3.47× faster |
| Output reuse: fabs | 8 × 3, float64 | 379.0 | 109.0 | 3.48× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,570.7 | 450.8 | 3.48× faster |
| take | 1,024 elements | 4,539.8 | 1,302.3 | 3.49× faster |
| Output reuse: fmax | 8 × 3, float64 | 641.7 | 184.0 | 3.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,147.3 | 328.9 | 3.49× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,379.7 | 395.3 | 3.49× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,161.7 | 332.8 | 3.49× faster |
| integer subtract | 3 elements, int64 | 424.1 | 121.4 | 3.49× faster |
| Output reuse: copysign | 8 × 3, float64 | 646.2 | 184.7 | 3.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 400.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,151.2 | 328.9 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.1 | 327.3 | 3.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,174.2 | 335.2 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,807.8 | 1,655.5 | 3.51× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 625.0 | 178.1 | 3.51× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,314.1 | 374.2 | 3.51× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,382.8 | 393.7 | 3.51× faster |
| greater | 3 elements | 478.9 | 136.3 | 3.51× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.7 | 344.5 | 3.52× faster |
| Output reuse: fmin | 8 × 3, float64 | 655.0 | 186.2 | 3.52× faster |
| integer multiply | 3 elements, int64 | 431.0 | 122.5 | 3.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,183.2 | 335.9 | 3.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,328.1 | 1,228.5 | 3.52× faster |
| integer subtract | 1,024 elements, int64 | 1,106.7 | 314.0 | 3.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| bitwise and | 3 elements | 464.3 | 131.4 | 3.53× faster |
| Array method: min | 3 elements | 661.4 | 187.1 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 997.0 | 281.7 | 3.54× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,397.3 | 394.5 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 16,650.0 | 4,700.0 | 3.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,787.1 | 503.9 | 3.55× faster |
| bitwise or | 1,024 elements | 1,134.2 | 319.8 | 3.55× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,164.5 | 328.2 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,099.9 | 2,000.0 | 3.55× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,579.2 | 1,571.0 | 3.55× faster |
| bitwise and | 1,024 elements | 1,209.6 | 340.4 | 3.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,205.9 | 339.1 | 3.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,046.1 | 1,416.8 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,516.8 | 425.0 | 3.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,393.8 | 389.8 | 3.58× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,976.3 | 1,391.7 | 3.58× faster |
| integer operator.absolute | 3 elements, int64 | 414.2 | 115.8 | 3.58× faster |
| integer pow | 3 elements, int64 | 422.6 | 118.1 | 3.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,544.9 | 1,268.8 | 3.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,073.4 | 1,414.8 | 3.59× faster |
| integer power | 3 elements, int64 | 425.0 | 118.4 | 3.59× faster |
| column stack | 3 elements | 2,084.2 | 580.5 | 3.59× faster |
| eye | 2 × 2 | 1,386.3 | 386.0 | 3.59× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,355.1 | 377.3 | 3.59× faster |
| nanmax | 1,024 elements, finite/NaN | 3,608.7 | 1,004.3 | 3.59× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,157.0 | 321.9 | 3.59× faster |
| ix  | 1,024 elements | 2,148.5 | 597.2 | 3.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,195.7 | 332.0 | 3.60× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,021.5 | 5,278.3 | 3.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,171.5 | 325.0 | 3.60× faster |
| bitwise or | 3 elements | 453.2 | 125.5 | 3.61× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 8,885.8 | 2,459.3 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,064.0 | 1,401.2 | 3.61× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,623.5 | 1,554.0 | 3.62× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,082.0 | 9,138.6 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,077.7 | 1,126.2 | 3.62× faster |
| sort | 64 × 64, bool, strided axis 0 | 22,850.7 | 6,309.5 | 3.62× faster |
| greater equal | 3 elements | 494.2 | 136.2 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.1 | 1,900.0 | 3.63× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,387.5 | 382.0 | 3.63× faster |
| Output reuse: argmax | 8 × 3, float64 | 993.5 | 273.5 | 3.63× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,383.5 | 380.5 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,514.5 | 1,239.5 | 3.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,380.1 | 377.3 | 3.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| Array method: sum | 1,024 elements | 944.8 | 257.6 | 3.67× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 379.2 | 103.3 | 3.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,207.4 | 328.9 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 3,400.0 | 3.68× faster |
| remainder | 3 elements | 458.5 | 124.7 | 3.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,595.3 | 433.6 | 3.68× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,419.5 | 385.2 | 3.69× faster |
| Array method: max | 3 elements | 679.6 | 184.4 | 3.69× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 17,150.0 | 4,650.0 | 3.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,065.3 | 287.9 | 3.70× faster |
| diff | 3 elements | 2,130.2 | 575.3 | 3.70× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,181.6 | 319.1 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,600.0 | 3,400.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 17,100.0 | 4,600.0 | 3.72× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,397.7 | 375.0 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,336.3 | 357.8 | 3.73× faster |
| cumsum | 1,024 elements | 3,918.8 | 1,049.0 | 3.74× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,294.1 | 346.1 | 3.74× faster |
| ix  | 3 elements | 2,160.5 | 577.5 | 3.74× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,217.6 | 325.4 | 3.74× faster |
| Output reuse: divide | 8 × 3, float64 | 589.5 | 157.3 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 799.9 | 3.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.9 | 376.6 | 3.75× faster |
| 3D vector unary plus | pre-existing rows | 458.3 | 122.0 | 3.76× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 935.8 | 249.0 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,300.0 | 3,800.0 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 3,400.0 | 3.76× faster |
| Array protocol: iter | 1,024 int64 elements | 33,707.0 | 8,949.6 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,100.7 | 292.1 | 3.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,450.0 | 4,100.0 | 3.77× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,885.0 | 500.0 | 3.77× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,091.5 | 1,871.7 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,400.0 | 3,800.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,700.0 | 3,350.0 | 3.79× faster |
| mod | 3 elements | 470.7 | 124.1 | 3.79× faster |
| integer operator.positive | 3 elements, int64 | 426.8 | 112.4 | 3.80× faster |
| broadcast arrays | 1,024 elements | 1,288.2 | 339.2 | 3.80× faster |
| 2D vector unary plus | pre-existing rows | 463.2 | 121.8 | 3.80× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,270.0 | 1,910.0 | 3.81× faster |
| Array method: all | 1,024 elements | 2,422.0 | 636.1 | 3.81× faster |
| arange | 1,024 elements | 792.8 | 208.0 | 3.81× faster |
| Output reuse: subtract | 8 × 3, float64 | 577.5 | 151.5 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,116.8 | 292.5 | 3.82× faster |
| int64 | scalar 1,024 | 335.5 | 87.8 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,400.0 | 3.82× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,368.7 | 357.8 | 3.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,451.2 | 378.9 | 3.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,075.4 | 1,324.2 | 3.83× faster |
| Output reuse: multiply | 8 × 3, float64 | 605.7 | 158.0 | 3.83× faster |
| int64 | scalar 3 | 341.3 | 89.0 | 3.83× faster |
| broadcast arrays | 3 elements | 1,290.5 | 336.5 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,021.2 | 265.8 | 3.84× faster |
| rollaxis | 16 × 64 | 708.3 | 184.2 | 3.85× faster |
| Output reuse: add | 8 × 3, float64 | 620.7 | 161.3 | 3.85× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,145.3 | 1,336.3 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,250.0 | 3,700.0 | 3.85× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,426.2 | 370.3 | 3.85× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,384.8 | 359.4 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,650.0 | 3,800.0 | 3.86× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,236.7 | 320.7 | 3.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,330.1 | 1,122.7 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,062.6 | 275.4 | 3.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,405.0 | 1,399.5 | 3.86× faster |
| identity | 32 × 32 | 2,088.2 | 540.3 | 3.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.4 | 1,331.3 | 3.87× faster |
| intp | scalar 3 | 333.0 | 86.0 | 3.87× faster |
| Arguments: take clip | 8 × 3, float64 | 1,214.0 | 313.5 | 3.87× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 58,053.0 | 14,988.0 | 3.87× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 25,589.0 | 6,603.5 | 3.88× faster |
| random.rand | 3 elements | 780.3 | 201.0 | 3.88× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,485.0 | 640.0 | 3.88× faster |
| intp | scalar 1,024 | 335.5 | 86.2 | 3.89× faster |
| rollaxis | 1 × 3 | 722.8 | 185.5 | 3.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,145.7 | 1,063.3 | 3.90× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,467.0 | 376.0 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,058.0 | 271.1 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 1,122.3 | 287.0 | 3.91× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,140.0 | 291.1 | 3.92× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,258.5 | 321.0 | 3.92× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,270.7 | 323.8 | 3.92× faster |
| isneginf | 1,024 elements | 2,248.5 | 570.5 | 3.94× faster |
| 2D vector negation | pre-existing rows | 475.8 | 120.1 | 3.96× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,409.8 | 1,112.9 | 3.96× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,068.0 | 269.2 | 3.97× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,250.0 | 4,600.0 | 3.97× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,300.0 | 4,600.0 | 3.98× faster |
| copy | 3 elements | 522.0 | 131.2 | 3.98× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,208.5 | 303.5 | 3.98× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,948.4 | 1,242.2 | 3.98× faster |
| identity | 2 × 2 | 1,569.5 | 393.5 | 3.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,598.0 | 400.0 | 3.99× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.0 | 3,600.0 | 4.00× faster |
| 2D vector subtraction | existing row, tuple as right operand | 765.9 | 191.3 | 4.00× faster |
| 3D vector negation | pre-existing rows | 483.4 | 120.7 | 4.00× faster |
| Array protocol: contains | 1,024 int64 elements | 2,312.1 | 576.7 | 4.01× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,645.0 | 410.0 | 4.01× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,389.1 | 346.1 | 4.01× faster |
| array equiv | 3 elements | 1,920.7 | 478.0 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 762.7 | 189.7 | 4.02× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,670.0 | 3,400.0 | 4.02× faster |
| operator.xor | 1,024 elements | 1,182.1 | 293.3 | 4.03× faster |
| Array method: any | 3 elements | 1,651.8 | 409.0 | 4.04× faster |
| array equal | 3 elements | 1,482.0 | 366.3 | 4.05× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,360.0 | 830.0 | 4.05× faster |
| isclose | 1,024 elements | 19,933.0 | 4,919.3 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 3,700.0 | 4.05× faster |
| Output reuse: positive | 512 × 3, float64 | 954.5 | 235.0 | 4.06× faster |
| flatnonzero | 3 elements | 1,131.5 | 278.5 | 4.06× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,705.0 | 909.0 | 4.08× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,118.9 | 274.5 | 4.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,393.8 | 586.3 | 4.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,500.0 | 3,550.0 | 4.08× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,174.4 | 287.3 | 4.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,409.8 | 344.5 | 4.09× faster |
| cross | 1,024 × 3 | 26,131.5 | 6,375.7 | 4.10× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,805.0 | 440.0 | 4.10× faster |
| integer operator.greater | 3 elements, int64 | 469.4 | 114.4 | 4.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 795.8 | 193.3 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 803.0 | 195.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.1 | 1,600.0 | 4.13× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,381.0 | 334.5 | 4.13× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,318.7 | 319.0 | 4.13× faster |
| vstack | 1,024 elements | 2,873.3 | 693.8 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,899.9 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,071.3 | 258.2 | 4.15× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 649.9 | 4.15× faster |
| 2D vector addition | existing row, tuple as right operand | 763.2 | 183.6 | 4.16× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,345.7 | 1,044.1 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| integer operator.equal | 3 elements, int64 | 479.6 | 115.1 | 4.17× faster |
| integer operator.not equal | 3 elements, int64 | 474.2 | 113.8 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,457.8 | 589.5 | 4.17× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,303.3 | 791.2 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,450.0 | 3,700.0 | 4.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,285.2 | 1,025.8 | 4.18× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,054.6 | 252.3 | 4.18× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.1 | 1,600.0 | 4.19× faster |
| integer operator.multiply | 3 elements, int64 | 475.1 | 113.2 | 4.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 750.0 | 4.20× faster |
| positive | 1,024 elements | 852.1 | 202.6 | 4.21× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,103.1 | 262.0 | 4.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,090.2 | 258.6 | 4.22× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,085.6 | 257.5 | 4.22× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,777.3 | 421.5 | 4.22× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,306.2 | 1,020.3 | 4.22× faster |
| rad2deg | 1,024 elements | 2,127.4 | 503.3 | 4.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 346.9 | 82.0 | 4.23× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 61,779.2 | 14,601.8 | 4.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,815.0 | 900.0 | 4.24× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,400.0 | 4,100.0 | 4.24× faster |
| copy | 1,024 elements | 893.7 | 210.5 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| Array protocol: iter | 3 int64 elements | 641.8 | 151.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 798.6 | 187.7 | 4.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,750.0 | 3,700.0 | 4.26× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,436.0 | 1,274.7 | 4.26× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,123.2 | 263.3 | 4.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,339.1 | 1,016.4 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,491.8 | 583.6 | 4.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,194.5 | 279.7 | 4.27× faster |
| degrees | 1,024 elements | 2,093.0 | 490.0 | 4.27× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,865.0 | 1,840.0 | 4.27× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,527.8 | 591.2 | 4.28× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,361.3 | 318.0 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,828.1 | 1,361.3 | 4.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 347.7 | 81.2 | 4.28× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 341.4 | 79.7 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 699.9 | 4.29× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,595.0 | 605.0 | 4.29× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,748.2 | 407.5 | 4.29× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,330.0 | 310.0 | 4.29× faster |
| allclose | 1,024 elements | 21,832.8 | 5,088.3 | 4.29× faster |
| diff | 1,024 elements | 3,092.2 | 720.5 | 4.29× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,240.4 | 289.0 | 4.29× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,600.0 | 4,100.0 | 4.29× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,368.0 | 318.0 | 4.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,399.6 | 325.0 | 4.31× faster |
| Output reuse: not equal | 8 × 3, float64 | 623.3 | 144.7 | 4.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 748.9 | 173.8 | 4.31× faster |
| integer operator.less equal | 3 elements, int64 | 467.3 | 108.3 | 4.31× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,120.1 | 259.4 | 4.32× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.1 | 1,550.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,000.0 | 3,000.0 | 4.33× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 5,999.9 | 4.33× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,159.5 | 267.5 | 4.33× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,133.7 | 261.4 | 4.34× faster |
| integer operator.less | 3 elements, int64 | 472.2 | 108.7 | 4.34× faster |
| trace | 32 × 32 | 1,289.7 | 296.5 | 4.35× faster |
| Output reuse: equal | 8 × 3, float64 | 635.8 | 146.0 | 4.35× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,574.2 | 820.3 | 4.36× faster |
| operator.xor | 3 elements | 472.5 | 108.2 | 4.37× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,539.7 | 352.5 | 4.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,750.0 | 3,600.0 | 4.38× faster |
| integer operator.greater equal | 3 elements, int64 | 473.5 | 108.1 | 4.38× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 10,228.5 | 2,334.8 | 4.38× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,840.0 | 420.0 | 4.38× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,485.3 | 338.5 | 4.39× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,466.7 | 333.5 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,148.4 | 260.9 | 4.40× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 323.4 | 73.4 | 4.41× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 758.3 | 171.8 | 4.41× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,810.0 | 410.0 | 4.41× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 338.3 | 76.6 | 4.42× faster |
| Output reuse: less | 8 × 3, float64 | 625.0 | 141.5 | 4.42× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,865.0 | 1,780.0 | 4.42× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,137.1 | 257.0 | 4.42× faster |
| integer divide | 3 elements, int64 | 993.1 | 224.3 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| integer operator.subtract | 3 elements, int64 | 475.1 | 107.0 | 4.44× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 759.7 | 171.0 | 4.44× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,724.6 | 1,063.3 | 4.44× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 340.6 | 76.6 | 4.45× faster |
| Output reuse: less equal | 8 × 3, float64 | 627.0 | 141.0 | 4.45× faster |
| Output reuse: greater equal | 8 × 3, float64 | 622.7 | 139.5 | 4.46× faster |
| integer true divide | 3 elements, int64 | 999.6 | 223.9 | 4.46× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.1 | 5,500.0 | 4.47× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,995.0 | 890.0 | 4.49× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,734.8 | 1,054.7 | 4.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,600.0 | 2,800.0 | 4.50× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,150.0 | 699.9 | 4.50× faster |
| interp.unordered | 3 elements | 1,085.8 | 241.0 | 4.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 799.1 | 177.1 | 4.51× faster |
| integer positive | 1,024 elements, int64 | 891.3 | 197.5 | 4.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 484.1 | 107.2 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,158.2 | 256.3 | 4.52× faster |
| Output reuse: greater | 8 × 3, float64 | 633.0 | 140.0 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,184.4 | 261.7 | 4.53× faster |
| interp | 3 elements | 1,061.2 | 234.0 | 4.54× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 801.4 | 176.6 | 4.54× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,209.8 | 266.4 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,193.0 | 262.5 | 4.54× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,820.0 | 1,060.0 | 4.55× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,265.8 | 278.0 | 4.55× faster |
| Output reuse: var | 512 × 3, float64 | 28,106.0 | 6,171.5 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,207.8 | 264.1 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,173.0 | 256.3 | 4.58× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,720.0 | 6,490.0 | 4.58× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 805.2 | 175.7 | 4.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| integer operator.bitwise or | 3 elements, int64 | 493.4 | 107.4 | 4.59× faster |
| ravel multi index | 3 elements | 1,204.0 | 262.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,899.9 | 1,500.0 | 4.60× faster |
| vecdot | 3 elements | 885.5 | 192.5 | 4.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,751.2 | 1,030.9 | 4.61× faster |
| vstack | 3 elements | 2,263.7 | 490.8 | 4.61× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,970.0 | 2,160.0 | 4.62× faster |
| matmul | 3 elements | 883.5 | 190.0 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,197.3 | 257.4 | 4.65× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,250.4 | 268.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| trace | 1 × 3 | 1,384.5 | 296.2 | 4.67× faster |
| Output reuse: prod | 512 × 3, float64 | 6,473.0 | 1,383.0 | 4.68× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,450.2 | 1,589.7 | 4.69× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,256.3 | 268.0 | 4.69× faster |
| 2D vector subtraction | existing row, tuple as left operand | 804.2 | 171.4 | 4.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,790.0 | 1,020.0 | 4.70× faster |
| determinant | 32 × 32 | 11,074.0 | 2,354.4 | 4.70× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,900.0 | 5,499.9 | 4.71× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,034.2 | 431.5 | 4.71× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,100.1 | 4,899.9 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,220.7 | 258.2 | 4.73× faster |
| unique: return index | 512 elements | 16,515.0 | 3,490.0 | 4.73× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,838.3 | 388.0 | 4.74× faster |
| linalg.det | 32 × 32 | 11,171.0 | 2,353.6 | 4.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,215.0 | 6,360.0 | 4.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,912.1 | 612.5 | 4.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,810.0 | 800.0 | 4.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,670.0 | 770.0 | 4.77× faster |
| 2D vector addition | existing row, tuple as left operand | 803.6 | 168.0 | 4.78× faster |
| clip | 16 × 16, int64, broadcast array bounds | 4,214.7 | 880.5 | 4.79× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,551.7 | 532.5 | 4.79× faster |
| 3D vector addition | existing row, tuple as left operand | 842.9 | 175.9 | 4.79× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,798.0 | 583.5 | 4.80× faster |
| full like | 3 elements | 1,124.0 | 234.3 | 4.80× faster |
| Output reuse: std | 512 × 3, float64 | 29,391.5 | 6,119.8 | 4.80× faster |
| Output reuse: mean | 512 × 3, float64 | 10,106.2 | 2,102.3 | 4.81× faster |
| nonzero | 1,024 elements | 4,211.5 | 876.0 | 4.81× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,915.0 | 1,645.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,350.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,488.3 | 516.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 3D vector subtraction | existing row, tuple as left operand | 848.7 | 175.5 | 4.84× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,440.2 | 502.3 | 4.86× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 70,130.5 | 14,435.7 | 4.86× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,115.0 | 842.2 | 4.89× faster |
| fabs | 1,024 elements | 2,478.5 | 507.0 | 4.89× faster |
| flatnonzero | 1,024 elements | 4,842.5 | 989.7 | 4.89× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,450.0 | 500.0 | 4.90× faster |
| full | 3 elements | 862.2 | 175.8 | 4.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| Arguments: var correction | 512 × 3, float64 | 29,885.0 | 6,070.0 | 4.92× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,239.7 | 861.0 | 4.92× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,302.7 | 2,084.5 | 4.94× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,982.4 | 602.3 | 4.95× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,539.8 | 512.3 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 1,400.0 | 4.96× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,204.7 | 241.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,499.9 | 1,100.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 17,153.3 | 3,429.5 | 5.00× faster |
| moveaxis | 16 × 64 | 2,392.2 | 477.5 | 5.01× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,184.5 | 835.0 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,050.1 | 1,400.0 | 5.04× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,025.0 | 1,990.0 | 5.04× faster |
| integer operator.positive | 1,024 elements, int64 | 929.7 | 184.5 | 5.04× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,233.5 | 1,633.0 | 5.04× faster |
| isposinf | 1,024 elements | 2,875.8 | 568.2 | 5.06× faster |
| all | 1,024 elements | 3,404.6 | 671.6 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.1 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.1 | 1,300.0 | 5.08× faster |
| Arguments: std correction | 512 × 3, float64 | 29,920.0 | 5,890.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,897.7 | 12,566.5 | 5.08× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,485.0 | 5,795.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,100.0 | 5.09× faster |
| moveaxis | 1 × 3 | 2,399.0 | 471.0 | 5.09× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,690.0 | 920.0 | 5.10× faster |
| broadcast shapes | 1,024 elements | 1,344.5 | 263.5 | 5.10× faster |
| stack | 1,024 elements | 3,257.4 | 637.8 | 5.11× faster |
| outer | 1,024 elements | 16,195.0 | 3,162.0 | 5.12× faster |
| Arguments: index range | 8 × 3, float64 | 2,468.7 | 482.0 | 5.12× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,192.8 | 818.0 | 5.13× faster |
| broadcast shapes | 3 elements | 1,366.7 | 266.5 | 5.13× faster |
| Arguments: unique equal nan | 512 elements | 14,785.0 | 2,880.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,050.0 | 5.14× faster |
| full like | 1,024 elements | 1,421.2 | 276.2 | 5.15× faster |
| meshgrid | two 32-element vectors | 13,678.5 | 2,657.7 | 5.15× faster |
| hstack | 1,024 elements | 2,390.9 | 463.8 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,120.0 | 796.7 | 5.17× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 56,534.5 | 10,928.7 | 5.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,599.9 | 500.0 | 5.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,875.0 | 5,930.0 | 5.21× faster |
| Array protocol: repr | 1,024 int64 elements | 33,758.0 | 6,468.1 | 5.22× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,699.3 | 3,578.7 | 5.23× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,985.0 | 570.0 | 5.24× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,868.8 | 547.7 | 5.24× faster |
| full | 1,024 elements | 1,156.8 | 220.5 | 5.25× faster |
| integer operator.true divide | 3 elements, int64 | 1,050.9 | 199.7 | 5.26× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,956.5 | 559.8 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,699.9 | 700.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,699.9 | 700.0 | 5.29× faster |
| integer operator.matmul | 3 elements, int64 | 900.9 | 169.7 | 5.31× faster |
| argsort | 3 elements, non-monotonic | 1,347.0 | 253.2 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,698.5 | 1,063.5 | 5.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,710.9 | 318.0 | 5.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,850.7 | 526.5 | 5.41× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,950.0 | 5,520.0 | 5.43× faster |
| broadcast to | 1,024 elements | 2,307.7 | 424.5 | 5.44× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 74,216.2 | 13,629.3 | 5.45× faster |
| Array method: mean | 1,024 elements | 2,991.3 | 549.0 | 5.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,728.5 | 317.2 | 5.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,180.0 | 950.0 | 5.45× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,070.0 | 560.0 | 5.48× faster |
| searchsorted | 3 elements | 1,078.8 | 196.3 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 700.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,984.5 | 3,449.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,906.3 | 526.6 | 5.52× faster |
| Arguments: fromiter count | 512 Python integers | 9,155.0 | 1,650.0 | 5.55× faster |
| broadcast to | 3 elements | 2,319.5 | 418.0 | 5.55× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,350.0 | 12,315.0 | 5.55× faster |
| repeat | 3 elements | 1,107.8 | 199.5 | 5.55× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 757.2 | 136.0 | 5.57× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,162.0 | 746.2 | 5.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,799.9 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,225.0 | 570.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.1 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.1 | 1,200.0 | 5.67× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,149.8 | 202.3 | 5.68× faster |
| indices | 32 × 32 | 4,076.2 | 716.0 | 5.69× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,655.0 | 13,285.0 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,000.0 | 5.70× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 157,363.0 | 27,584.7 | 5.70× faster |
| take | 3 elements | 1,067.5 | 187.0 | 5.71× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 778.3 | 136.0 | 5.72× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,465.0 | 13,165.0 | 5.73× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 767.5 | 133.5 | 5.75× faster |
| zeros like: dtype=bool | 8 elements | 1,210.0 | 210.0 | 5.76× faster |
| array | 1,024 elements | 35,744.0 | 6,188.8 | 5.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 1,200.0 | 5.79× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,899.9 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D vector cross product | pre-existing rows | 513.1 | 88.0 | 5.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,200.0 | 5.83× faster |
| sum | 1,024 elements | 1,697.3 | 289.4 | 5.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,050.0 | 1,200.0 | 5.88× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 271.9 | 5.88× faster |
| interp | 1,024 elements | 8,168.0 | 1,387.2 | 5.89× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,165.0 | 11,915.0 | 5.89× faster |
| fromiter | 1,024 elements | 18,282.5 | 3,101.3 | 5.90× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,315.7 | 221.3 | 5.95× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 237,596.8 | 39,918.2 | 5.95× faster |
| Arguments: index range | 512 × 3, float64 | 30,495.0 | 5,120.0 | 5.96× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,574.6 | 264.1 | 5.96× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 728.8 | 122.2 | 5.96× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,577.2 | 1,769.5 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.1 | 1,100.0 | 6.00× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,189.5 | 530.7 | 6.01× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,212.3 | 533.7 | 6.02× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,605.1 | 266.4 | 6.03× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,596.9 | 264.8 | 6.03× faster |
| divmod | 3 elements | 1,761.2 | 291.1 | 6.05× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,520.0 | 580.0 | 6.07× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,445.0 | 2,046.5 | 6.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,626.6 | 267.2 | 6.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.1 | 1,100.0 | 6.09× faster |
| radians | 1,024 elements | 2,058.7 | 337.9 | 6.09× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| Output reuse: stack | 8 × 3, float64 | 2,640.8 | 431.2 | 6.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,800.1 | 1,600.0 | 6.13× faster |
| deg2rad | 1,024 elements | 2,063.9 | 336.5 | 6.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,699.9 | 600.0 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,100.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,100.0 | 6.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,099.9 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,099.9 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,618.0 | 421.0 | 6.22× faster |
| zeros like: dtype=int | 8 elements | 1,250.0 | 200.0 | 6.25× faster |
| ravel multi index | 1,024 elements | 6,259.0 | 1,000.5 | 6.26× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| argmin | 3 elements | 1,049.5 | 166.5 | 6.30× faster |
| Output reuse: radians | 512 × 3, float64 | 2,565.5 | 406.7 | 6.31× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,150.0 | 4,300.0 | 6.31× faster |
| Array method: any | 1,024 elements | 2,780.3 | 440.0 | 6.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,800.0 | 600.0 | 6.33× faster |
| argmax | 3 elements | 1,141.0 | 178.2 | 6.40× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 190.0 | 6.42× faster |
| zeros like: dtype=bool | 512 elements | 1,290.0 | 200.0 | 6.45× faster |
| meshgrid | two 3-element vectors | 12,036.7 | 1,860.0 | 6.47× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,200.0 | 1,730.0 | 6.47× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 779.7 | 120.3 | 6.48× faster |
| Array method: sum | 3 elements | 634.6 | 97.9 | 6.48× faster |
| expand dims | 1,024 elements | 1,488.7 | 229.5 | 6.49× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| argwhere | 1,024 elements | 7,722.9 | 1,187.2 | 6.51× faster |
| Output reuse: stack | 512 × 3, float64 | 7,262.5 | 1,115.5 | 6.51× faster |
| stack | 3 elements | 2,438.9 | 372.2 | 6.55× faster |
| around | 3 elements | 1,249.7 | 190.5 | 6.56× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,479.5 | 375.7 | 6.60× faster |
| operator.matmul | 3 elements | 937.2 | 142.0 | 6.60× faster |
| Array method: mean | 3 elements | 2,485.7 | 375.2 | 6.62× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,633.3 | 245.7 | 6.65× faster |
| expand dims | 3 elements | 1,531.8 | 229.0 | 6.69× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,503.8 | 971.0 | 6.70× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,235.0 | 1,080.0 | 6.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,370.0 | 4,370.0 | 6.72× faster |
| Arguments: take clip | 512 × 3, float64 | 6,395.0 | 950.0 | 6.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| inner | 3 elements | 972.0 | 143.5 | 6.77× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,000.0 | 4,400.0 | 6.82× faster |
| Output reuse: round | 8 × 3, float64 | 1,152.5 | 169.0 | 6.82× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,596.0 | 234.0 | 6.82× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,540.0 | 955.0 | 6.85× faster |
| zeros like: dtype=int | 512 elements | 1,440.0 | 210.0 | 6.86× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 757.8 | 110.2 | 6.88× faster |
| zeros like: dtype=float | 512 elements | 1,520.0 | 220.0 | 6.91× faster |
| split | 1,024 elements | 7,986.0 | 1,154.0 | 6.92× faster |
| where | 3 elements | 1,240.8 | 178.7 | 6.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,603.9 | 229.7 | 6.98× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,105.0 | 730.0 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,200.0 | 600.0 | 7.00× faster |
| ones | 1,024 elements | 1,245.8 | 177.5 | 7.02× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,609.0 | 228.9 | 7.03× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 764.1 | 107.8 | 7.09× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,167.3 | 305.2 | 7.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,157.0 | 864.0 | 7.13× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 769.5 | 107.8 | 7.14× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 770.3 | 107.8 | 7.15× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,187.5 | 444.5 | 7.17× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 774.2 | 107.8 | 7.18× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,899.9 | 400.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| array split | 1,024 elements | 7,325.2 | 1,010.0 | 7.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,165.0 | 8,380.0 | 7.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,650.0 | 500.0 | 7.30× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,270.0 | 720.0 | 7.32× faster |
| nansum | 1,024 elements, finite/NaN | 9,471.0 | 1,289.0 | 7.35× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,610.0 | 490.0 | 7.37× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 11,161.8 | 1,514.3 | 7.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 400.0 | 7.38× faster |
| Arguments: interp period | 8 elements | 11,402.5 | 1,540.2 | 7.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,450.0 | 600.0 | 7.42× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,635.0 | 490.0 | 7.42× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,925.0 | 8,210.0 | 7.42× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,790.0 | 240.0 | 7.46× faster |
| ones like | 1,024 elements | 1,585.8 | 212.5 | 7.46× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,130.0 | 685.0 | 7.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,999.9 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,999.9 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,123.5 | 283.0 | 7.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,270.0 | 835.0 | 7.51× faster |
| split | 3 elements | 7,230.8 | 962.3 | 7.51× faster |
| indices | 2 × 2 | 2,657.5 | 352.3 | 7.54× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,830.0 | 8,195.0 | 7.54× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,931.5 | 388.5 | 7.55× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 17,333.0 | 2,282.2 | 7.59× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,940.0 | 8,150.0 | 7.60× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,105.0 | 670.0 | 7.62× faster |
| array split | 3 elements | 6,464.5 | 847.0 | 7.63× faster |
| ones like | 3 elements | 1,259.0 | 164.2 | 7.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,680.0 | 610.0 | 7.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,025.8 | 1,811.3 | 7.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,225.0 | 7,380.0 | 7.75× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,315.0 | 7,360.0 | 7.79× faster |
| zeros like | 1,024 elements | 1,371.3 | 175.1 | 7.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,465.0 | 7,685.0 | 7.87× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 317,640.0 | 40,330.0 | 7.88× faster |
| cumsum | 3 elements | 1,519.5 | 192.5 | 7.89× faster |
| Output reuse: amin | 8 × 3, float64 | 2,166.5 | 273.0 | 7.94× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,315.0 | 7,720.0 | 7.94× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,770.0 | 600.0 | 7.95× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,832.2 | 607.7 | 7.95× faster |
| isneginf | 3 elements | 1,427.0 | 179.2 | 7.96× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,481.8 | 3,193.7 | 7.98× faster |
| random.uniform | 3 elements | 2,113.0 | 263.8 | 8.01× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,785.0 | 7,580.0 | 8.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,600.0 | 7,570.0 | 8.14× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,325.0 | 7,025.0 | 8.16× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 17,993.0 | 2,200.0 | 8.18× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,730.0 | 210.0 | 8.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,620.0 | 560.0 | 8.25× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 8,015.0 | 970.0 | 8.26× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,455.0 | 660.0 | 8.27× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,608.0 | 2,603.8 | 8.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,110.0 | 7,345.0 | 8.32× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,493.0 | 298.8 | 8.34× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,867.5 | 223.5 | 8.36× faster |
| round | 3 elements | 1,172.5 | 139.9 | 8.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,670.0 | 555.0 | 8.41× faster |
| Output reuse: amax | 8 × 3, float64 | 2,275.5 | 270.0 | 8.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 600.0 | 8.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,446.9 | 1,698.8 | 8.50× faster |
| linspace | 1,024 elements | 6,115.8 | 719.0 | 8.51× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 27,054.0 | 3,164.3 | 8.55× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,999.9 | 349.9 | 8.57× faster |
| linspace: dtype=int64 | 8 samples | 6,490.0 | 755.0 | 8.60× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,110.3 | 245.2 | 8.61× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,235.0 | 6,760.0 | 8.61× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 60,090.0 | 6,965.0 | 8.63× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,199.9 | 600.0 | 8.67× faster |
| prod | 3 elements | 1,367.5 | 156.0 | 8.77× faster |
| ones | 3 elements | 966.3 | 110.2 | 8.77× faster |
| clip | 3 elements | 2,114.6 | 240.6 | 8.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,399.9 | 500.0 | 8.80× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,405.0 | 6,620.0 | 8.82× faster |
| mean | 1,024 elements | 3,035.3 | 344.0 | 8.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 600.0 | 8.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 600.0 | 8.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 600.0 | 8.83× faster |
| repeat | 1,024 elements | 6,641.0 | 747.5 | 8.88× faster |
| interp.periodic | 3 elements | 11,234.0 | 1,262.7 | 8.90× faster |
| diagflat | 32 elements | 5,200.5 | 578.3 | 8.99× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,079.3 | 230.3 | 9.03× faster |
| dot | 3 elements | 733.9 | 80.7 | 9.09× faster |
| unique: return index | 8 elements | 5,555.0 | 610.0 | 9.11× faster |
| hstack | 3 elements | 1,731.6 | 190.0 | 9.11× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,815.0 | 6,225.0 | 9.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,399.9 | 699.9 | 9.14× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,816.8 | 198.5 | 9.15× faster |
| Output reuse: sum | 8 × 3, float64 | 2,091.0 | 227.7 | 9.18× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,880.0 | 640.0 | 9.19× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,765.0 | 3,670.0 | 9.20× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,785.7 | 193.5 | 9.23× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,740.0 | 620.0 | 9.26× faster |
| Output reuse: prod | 8 × 3, float64 | 2,007.0 | 216.2 | 9.28× faster |
| ptp | 3 elements | 2,389.3 | 257.0 | 9.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,155.0 | 124.0 | 9.31× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,745.0 | 615.0 | 9.34× faster |
| linspace: dtype=float64 | 8 samples | 5,710.0 | 610.0 | 9.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.1 | 700.0 | 9.43× faster |
| tile | 1,024 elements | 3,302.5 | 349.8 | 9.44× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 400.0 | 9.50× faster |
| zeros like | 3 elements | 1,131.0 | 118.6 | 9.54× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,829.0 | 191.5 | 9.55× faster |
| diagflat | 3 elements | 4,503.7 | 471.0 | 9.56× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.1 | 700.0 | 9.57× faster |
| 2D vector dot product | pre-existing rows | 832.7 | 86.4 | 9.64× faster |
| 3D vector dot product | pre-existing rows | 839.0 | 86.9 | 9.65× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,188.0 | 329.5 | 9.68× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 792.3 | 81.7 | 9.70× faster |
| var | 1,024 elements | 11,782.8 | 1,213.5 | 9.71× faster |
| std | 1,024 elements | 12,395.5 | 1,273.5 | 9.73× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,526.3 | 259.0 | 9.75× faster |
| outer | 3 elements | 2,248.0 | 230.3 | 9.76× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,899.9 | 700.0 | 9.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,900.1 | 700.0 | 9.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 700.0 | 9.93× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,764.8 | 379.0 | 9.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,999.9 | 700.0 | 10.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 500.0 | 10.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,084.3 | 207.5 | 10.04× faster |
| cumprod | 3 elements | 1,500.9 | 149.2 | 10.06× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 300.0 | 10.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,099.9 | 500.0 | 10.20× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,268.8 | 221.0 | 10.27× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,430.0 | 236.7 | 10.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 600.0 | 10.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,199.9 | 500.0 | 10.40× faster |
| unique: axis=0, return counts | 512 × 2 | 232,760.0 | 22,245.0 | 10.46× faster |
| Output reuse: clip | 8 × 3, float64 | 2,354.7 | 224.7 | 10.48× faster |
| any | 3 elements | 2,213.0 | 209.5 | 10.56× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,230.0 | 210.0 | 10.62× faster |
| linspace: dtype=bool | 8 samples | 6,175.0 | 580.0 | 10.65× faster |
| amin | 3 elements | 1,315.6 | 123.4 | 10.66× faster |
| Output reuse: take | 512 × 3, float64 | 5,869.7 | 550.0 | 10.67× faster |
| isposinf | 3 elements | 1,937.7 | 180.8 | 10.72× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,089.5 | 287.5 | 10.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,098.4 | 286.7 | 10.81× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,735.0 | 345.3 | 10.82× faster |
| Output reuse: all | 8 × 3, float64 | 2,219.8 | 203.8 | 10.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 550.0 | 10.91× faster |
| amax | 3 elements | 1,327.9 | 121.6 | 10.92× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,360.0 | 390.0 | 11.18× faster |
| Output reuse: all | 512 × 3, float64 | 9,424.5 | 842.3 | 11.19× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,777.5 | 158.8 | 11.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,750.0 | 600.0 | 11.25× faster |
| sum | 3 elements | 1,352.0 | 119.7 | 11.29× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,997.3 | 265.2 | 11.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,435.0 | 390.0 | 11.37× faster |
| squared length | 3 elements | 820.0 | 72.1 | 11.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,700.1 | 1,200.0 | 11.42× faster |
| Output reuse: any | 8 × 3, float64 | 2,297.5 | 201.0 | 11.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,219.9 | 1,501.2 | 11.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,800.1 | 1,200.0 | 11.50× faster |
| Arguments: unique options | 512 elements | 34,575.0 | 3,000.0 | 11.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,239.5 | 1,493.4 | 11.54× faster |
| unique: axis=0, return index | 512 × 2 | 256,385.0 | 22,165.0 | 11.57× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,950.0 | 2,400.0 | 11.65× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,753.3 | 236.3 | 11.65× faster |
| linspace: retstep=True | 8 samples | 5,140.0 | 440.0 | 11.68× faster |
| 3D vector squared length | pre-existing rows | 904.1 | 76.6 | 11.80× faster |
| Output reuse: take | 8 × 3, float64 | 1,878.5 | 159.0 | 11.81× faster |
| 2D vector squared length | pre-existing rows | 884.5 | 73.8 | 11.99× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 982.5 | 81.5 | 12.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,700.0 | 1,300.0 | 12.08× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,665.0 | 220.0 | 12.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,264.1 | 1,425.0 | 12.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,750.0 | 1,300.0 | 12.12× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 274,420.0 | 22,385.0 | 12.26× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,439.7 | 116.5 | 12.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,271.9 | 1,395.3 | 12.38× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 659,889.5 | 53,078.3 | 12.43× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,018.0 | 241.8 | 12.48× faster |
| linspace: endpoint=False | 8 samples | 4,880.0 | 390.0 | 12.51× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,526.5 | 280.0 | 12.59× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,585.7 | 204.0 | 12.68× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,450.0 | 2,400.0 | 12.69× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,079.7 | 319.9 | 12.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,850.0 | 1,300.0 | 12.96× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,062.5 | 312.5 | 13.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,239.1 | 248.0 | 13.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,000.0 | 1,300.0 | 13.08× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,168.0 | 241.5 | 13.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,500.1 | 1,100.0 | 13.18× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,314.0 | 248.5 | 13.34× faster |
| mean | 3 elements | 2,529.5 | 189.2 | 13.37× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,432.8 | 254.7 | 13.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 400.0 | 13.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,000.0 | 1,100.0 | 13.64× faster |
| Array method: all | 3 elements | 1,380.2 | 101.1 | 13.65× faster |
| sum | 128 values, packed bool | 2,306.0 | 168.3 | 13.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,499.9 | 400.0 | 13.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,955.0 | 1,270.0 | 14.14× faster |
| tile | 3 elements | 2,675.8 | 188.7 | 14.18× faster |
| unravel index | 1,024 elements | 15,492.0 | 1,087.7 | 14.24× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,194.0 | 152.5 | 14.39× faster |
| any | 1,024 elements | 3,133.0 | 216.5 | 14.47× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,079.8 | 622.7 | 14.58× faster |
| distance | 3 elements | 2,049.1 | 138.7 | 14.77× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 192,386.5 | 12,833.8 | 14.99× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,660.0 | 1,760.0 | 15.15× faster |
| 3D vector distance | pre-existing rows | 2,283.3 | 149.3 | 15.29× faster |
| 2D vector distance | pre-existing rows | 2,256.7 | 146.6 | 15.39× faster |
| squared distance | 3 elements | 1,335.2 | 86.3 | 15.47× faster |
| linalg.norm | 3 elements | 1,399.9 | 90.4 | 15.49× faster |
| 3D vector length (norm) | pre-existing rows | 1,522.9 | 97.2 | 15.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,005.0 | 190.0 | 15.82× faster |
| argwhere | 3 elements | 2,449.3 | 154.3 | 15.87× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,582.5 | 225.5 | 15.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,925.3 | 245.5 | 15.99× faster |
| 2D vector length (norm) | pre-existing rows | 1,521.1 | 94.4 | 16.11× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,750.3 | 108.5 | 16.13× faster |
| Output reuse: ptp | 512 × 3, float64 | 29,900.5 | 1,852.3 | 16.14× faster |
| all | 3 elements | 2,150.9 | 132.8 | 16.20× faster |
| random.randint | 3 elements | 5,148.5 | 316.3 | 16.28× faster |
| 3D vector squared distance | pre-existing rows | 1,508.9 | 91.5 | 16.49× faster |
| determinant | 3 × 3 | 3,048.1 | 178.6 | 17.07× faster |
| linalg.det | 3 × 3 | 3,032.0 | 176.8 | 17.15× faster |
| roll | 1,024 elements | 7,642.0 | 443.3 | 17.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,800.1 | 800.0 | 17.25× faster |
| 2D vector squared distance | pre-existing rows | 1,515.3 | 87.8 | 17.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,000.0 | 800.0 | 17.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,100.0 | 800.0 | 17.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 800.0 | 17.62× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,720.0 | 210.0 | 17.71× faster |
| Output reuse: mean | 8 × 3, float64 | 4,405.2 | 247.8 | 17.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,500.0 | 800.0 | 18.12× faster |
| Output reuse: any | 512 × 3, float64 | 9,252.5 | 499.0 | 18.54× faster |
| normalize | 3 elements | 2,264.4 | 120.7 | 18.76× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,748.0 | 354.5 | 19.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 800.0 | 19.12× faster |
| Output reuse: var | 8 × 3, float64 | 10,869.5 | 567.0 | 19.17× faster |
| unique: return counts | 8 elements | 9,970.0 | 520.0 | 19.17× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,317.3 | 326.2 | 19.37× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,348.3 | 223.7 | 19.44× faster |
| nanmax | 3 elements, finite/NaN | 3,061.3 | 157.3 | 19.46× faster |
| nanmin | 3 elements, finite/NaN | 3,109.5 | 158.5 | 19.62× faster |
| linspace | 3 elements | 4,816.6 | 240.9 | 19.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 750.0 | 20.00× faster |
| 3D vector normalization | pre-existing rows | 2,548.3 | 127.3 | 20.02× faster |
| allclose | 16 × 16, strided float64, broadcast column | 24,214.8 | 1,203.0 | 20.13× faster |
| roll | 3 elements | 6,896.3 | 342.5 | 20.14× faster |
| 2D vector normalization | pre-existing rows | 2,541.2 | 124.7 | 20.38× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,392.2 | 746.3 | 20.62× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,500.1 | 700.0 | 20.71× faster |
| Output reuse: std | 8 × 3, float64 | 11,296.7 | 536.8 | 21.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.0 | 600.0 | 21.17× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,105.0 | 750.0 | 21.47× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,214.0 | 284.2 | 21.86× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,800.0 | 700.0 | 22.57× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,900.0 | 700.0 | 22.71× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 38,333.7 | 1,687.3 | 22.72× faster |
| Arguments: var correction | 8 × 3, float64 | 11,532.7 | 502.0 | 22.97× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,664.5 | 503.0 | 23.19× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,610.0 | 840.0 | 23.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,100.1 | 600.0 | 23.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,500.0 | 700.0 | 23.57× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,200.0 | 600.0 | 23.67× faster |
| Arguments: unique equal nan | 8 elements | 10,172.5 | 426.0 | 23.88× faster |
| Arguments: unique options | 8 elements | 18,852.5 | 789.3 | 23.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,350.0 | 500.0 | 24.70× faster |
| isclose | 16 × 16, strided float64, broadcast column | 22,175.5 | 896.3 | 24.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,400.0 | 500.0 | 24.80× faster |
| Array protocol: contains | 3 int64 elements | 1,780.8 | 71.8 | 24.80× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,696.3 | 229.2 | 24.85× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,320.0 | 491.2 | 25.08× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,903.5 | 453.0 | 26.28× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,452.5 | 165.0 | 26.98× faster |
| nansum | 3 elements, finite/NaN | 4,133.7 | 153.0 | 27.02× faster |
| Arguments: std correction | 8 × 3, float64 | 12,351.0 | 453.0 | 27.26× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,427.8 | 443.5 | 28.02× faster |
| isclose | 16 × 16, strided int64, broadcast column | 23,152.0 | 737.8 | 31.38× faster |
| unique | 3 elements | 8,500.1 | 253.1 | 33.58× faster |
| isclose | 3 elements | 15,045.7 | 394.2 | 38.17× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,123.5 | 928.7 | 46.43× faster |
| std | 3 elements | 10,589.0 | 220.0 | 48.13× faster |
| unique: axis=0, return index | 8 × 2 | 34,485.0 | 650.0 | 53.05× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 125,028.5 | 2,311.8 | 54.08× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,810.0 | 900.0 | 58.68× faster |
| var | 3 elements | 10,181.0 | 171.5 | 59.36× faster |
| unique: axis=0, return counts | 8 × 2 | 40,735.0 | 660.0 | 61.72× faster |
| allclose | 3 elements | 17,099.8 | 247.8 | 69.01× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 33,830.8 | 287.0 | 117.88× faster |
| cross | 3 elements | 17,459.5 | 130.9 | 133.38× faster |
| 3D vector cross product | pre-existing rows | 20,609.0 | 137.7 | 149.67× faster |
| Array protocol: repr | 3 int64 elements | 22,395.0 | 109.4 | 204.71× faster |
| coplanar | 4 points | 23,630.8 | 74.0 | 319.34× faster |
| coplanar | 1,024 points | 1,474,379.5 | 2,224.3 | 662.85× faster |
| get vector math | Python setting | — | 67.6 | — |
| set vector math | Python setting | — | 58.0 | — |
| vector math | Python setting | — | 1,297.4 | — |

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

# nvarray common-path full benchmark (x86_64, linux)

**Run started** 2026-12-21 11:01 MST on **george2**

Transcendental math: **scalar default**

**4877 benchmark measurements** · **2437 NumPy comparisons**

nvarray faster than NumPy: **2210/2437**
Output reuse at or above 2.0× NumPy: **377/620**
Median nvarray vs NumPy: **2.69× faster** · Average nvarray vs NumPy: **4.57× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,235.0 | 57,923.1 | 13.68× slower |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,258.5 | 57,998.3 | 13.62× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 12,192.3 | 58,626.8 | 4.81× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 191,195.1 | 777,758.4 | 4.07× slower |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,831.0 | 42,144.9 | 3.89× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 11,244.2 | 42,089.0 | 3.74× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 184,967.5 | 665,609.9 | 3.60× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 186,133.1 | 590,544.5 | 3.17× slower |
| Row scatter **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed row indices | 11,832.2 | 35,189.5 | 2.97× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 6,274.5 | 18,549.4 | 2.96× slower |
| trunc **NumPy wins** | 1,024 elements | 666.7 | 1,947.2 | 2.92× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,798.8 | 10,594.0 | 2.79× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 182,434.3 | 508,140.6 | 2.79× slower |
| floor **NumPy wins** | 1,024 elements | 606.6 | 1,661.8 | 2.74× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,680.5 | 9,986.1 | 2.71× slower |
| ceil **NumPy wins** | 1,024 elements | 613.0 | 1,643.8 | 2.68× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,291.6 | 10,610.3 | 2.47× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 9,990.1 | 24,601.1 | 2.46× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 22,018.1 | 53,997.8 | 2.45× slower |
| rint **NumPy wins** | 1,024 elements | 699.9 | 1,688.9 | 2.41× slower |
| Strided predicates: isnan **NumPy wins** | 256 × 128, float64, fully reversed | 9,413.2 | 22,557.8 | 2.40× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,589.5 | 8,288.2 | 2.31× slower |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 902.2 | 2,056.6 | 2.28× slower |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 901.7 | 2,053.8 | 2.28× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 9,305.5 | 20,975.0 | 2.25× slower |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,251.7 | 20,813.1 | 2.25× slower |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,235.0 | 20,728.3 | 2.24× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 9,310.3 | 20,894.0 | 2.24× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,316.3 | 9,570.5 | 2.22× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,292.9 | 9,432.8 | 2.20× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 169,780.3 | 372,500.3 | 2.19× slower |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,366.0 | 2,956.4 | 2.16× slower |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 1,405.2 | 3,009.5 | 2.14× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 168,435.1 | 355,595.7 | 2.11× slower |
| Strided predicates: isfinite **NumPy wins** | 256 × 128, float64, fully reversed | 9,982.0 | 21,017.5 | 2.11× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,790.8 | 7,855.8 | 2.07× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 166,407.9 | 340,624.9 | 2.05× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 9,322.7 | 18,946.3 | 2.03× slower |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,233.3 | 18,583.5 | 2.01× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 9,306.5 | 18,709.6 | 2.01× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 175,329.5 | 352,220.5 | 2.01× slower |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,257.7 | 18,557.3 | 2.00× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 167,481.6 | 331,379.5 | 1.98× slower |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 906.9 | 1,788.7 | 1.97× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 170,129.9 | 330,189.8 | 1.94× slower |
| argsort **NumPy wins** | 16 × 64, int64, wide range, strided axis 0 | 7,879.6 | 15,244.7 | 1.93× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 14,540.0 | 27,861.4 | 1.92× slower |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 909.3 | 1,741.9 | 1.92× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 161,067.1 | 306,606.1 | 1.90× slower |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 909.2 | 1,730.6 | 1.90× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 9,327.5 | 17,707.7 | 1.90× slower |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,271.6 | 17,536.7 | 1.89× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 9,309.2 | 17,545.7 | 1.88× slower |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,233.9 | 17,394.2 | 1.88× slower |
| argmax **NumPy wins** | 1,024 elements | 1,126.9 | 2,119.6 | 1.88× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 160,192.2 | 299,208.6 | 1.87× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,349.1 | 6,106.5 | 1.82× slower |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 17,043.4 | 30,291.3 | 1.78× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,281.5 | 7,573.5 | 1.77× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,416.0 | 7,774.5 | 1.76× slower |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 689.6 | 1,213.4 | 1.76× slower |
| dot **NumPy wins** | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,137.4 | 24,834.7 | 1.76× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 9,447.3 | 16,554.8 | 1.75× slower |
| inner **NumPy wins** | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,194.6 | 24,727.9 | 1.74× slower |
| Output reuse: logical xor **Below 2.0×** | 512 × 3, float64 | 1,861.8 | 3,195.9 | 1.72× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,453.1 | 5,713.1 | 1.65× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 3,257.8 | 5,322.7 | 1.63× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,291.2 | 5,363.1 | 1.63× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 3,469.5 | 5,582.4 | 1.61× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,725.5 | 7,588.0 | 1.61× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,420.5 | 5,421.9 | 1.59× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 37,449.9 | 57,422.1 | 1.53× slower |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 37,225.4 | 56,827.4 | 1.53× slower |
| dot **NumPy wins** | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,090.6 | 161,558.1 | 1.52× slower |
| vecdot **NumPy wins** | 1,024 elements | 817.9 | 1,245.0 | 1.52× slower |
| Column-major output: logical xor **NumPy wins** | 128 × 256, float64, transposed | 37,424.2 | 56,880.8 | 1.52× slower |
| inner **NumPy wins** | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,089.6 | 161,161.1 | 1.52× slower |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 718.5 | 1,089.5 | 1.52× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,203.6 | 32,145.7 | 1.52× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,013.0 | 7,580.5 | 1.51× slower |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 709.4 | 1,071.8 | 1.51× slower |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 704.9 | 1,062.3 | 1.51× slower |
| right shift **NumPy wins** | 1,024 elements | 773.4 | 1,161.6 | 1.50× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,354.9 | 5,030.2 | 1.50× slower |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 726.2 | 1,082.4 | 1.49× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,334.9 | 4,968.2 | 1.49× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,578.2 | 5,309.9 | 1.48× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 3,861.7 | 5,699.4 | 1.48× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,954.1 | 32,105.0 | 1.46× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,375.2 | 4,925.9 | 1.46× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,252.5 | 4,678.4 | 1.44× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,673.9 | 5,274.8 | 1.44× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 806.2 | 1,153.5 | 1.43× slower |
| multiply **NumPy wins** | 1,024 elements | 641.1 | 912.5 | 1.42× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 17,171.4 | 24,439.9 | 1.42× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,453.7 | 4,888.7 | 1.42× slower |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 22,580.5 | 31,909.0 | 1.41× slower |
| in-place left shift **NumPy wins** | 1,024 elements | 1,165.5 | 1,646.9 | 1.41× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 370,421.6 | 522,500.2 | 1.41× slower |
| Column-major output: logical not **NumPy wins** | 128 × 256, float64, transposed | 22,795.9 | 31,999.3 | 1.40× slower |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 707.9 | 993.0 | 1.40× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,466.9 | 4,814.8 | 1.39× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,147.0 | 5,695.5 | 1.37× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,183.5 | 5,708.0 | 1.36× slower |
| argmin **NumPy wins** | 1,024 elements | 1,119.3 | 1,522.4 | 1.36× slower |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 710.0 | 964.3 | 1.36× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 7,204.6 | 9,596.9 | 1.33× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,523.7 | 6,011.1 | 1.33× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 6,113.4 | 8,083.2 | 1.32× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,551.6 | 5,911.6 | 1.30× slower |
| bincount **NumPy wins** | 1,024 elements | 1,317.7 | 1,709.9 | 1.30× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,054.0 | 2,644.0 | 1.29× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,458.0 | 5,715.1 | 1.28× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,549.6 | 5,829.2 | 1.28× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 18,487.4 | 23,460.8 | 1.27× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 18,486.1 | 23,443.8 | 1.27× slower |
| isnan **NumPy wins** | 1,024 elements | 589.2 | 741.1 | 1.26× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,430.4 | 5,567.1 | 1.26× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,250.3 | 1,566.3 | 1.25× slower |
| not equal **NumPy wins** | 1,024 elements | 562.7 | 700.1 | 1.24× slower |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 716.3 | 888.7 | 1.24× slower |
| round **NumPy wins** | 1,024 elements | 1,329.0 | 1,647.5 | 1.24× slower |
| maximum **NumPy wins** | 1,024 elements | 668.1 | 828.0 | 1.24× slower |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 717.7 | 886.0 | 1.23× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,141.6 | 1,409.2 | 1.23× slower |
| minimum **NumPy wins** | 1,024 elements | 671.6 | 828.4 | 1.23× slower |
| Output reuse: divmod **Below 2.0×** | 512 × 3, float64 | 14,788.1 | 18,227.9 | 1.23× slower |
| equal **NumPy wins** | 1,024 elements | 571.6 | 703.1 | 1.23× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 6,627.5 | 8,143.8 | 1.23× slower |
| around **NumPy wins** | 1,024 elements | 1,378.7 | 1,692.1 | 1.23× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,127.2 | 1,380.9 | 1.23× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,099.6 | 1,342.3 | 1.22× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,093.9 | 1,334.8 | 1.22× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,538.0 | 4,282.0 | 1.21× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,731.5 | 2,084.0 | 1.20× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 7,168.9 | 8,624.1 | 1.20× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,543.8 | 5,458.9 | 1.20× slower |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 718.9 | 862.2 | 1.20× slower |
| logical and **NumPy wins** | 1,024 elements | 1,599.1 | 1,915.7 | 1.20× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,246.9 | 1,493.5 | 1.20× slower |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,119.9 | 1,340.1 | 1.20× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,844.0 | 5,785.0 | 1.19× slower |
| less **NumPy wins** | 1,024 elements | 544.7 | 647.6 | 1.19× slower |
| round.decimals **NumPy wins** | 1,024 elements | 3,679.2 | 4,371.5 | 1.19× slower |
| around.decimals **NumPy wins** | 1,024 elements | 3,686.1 | 4,342.9 | 1.18× slower |
| add **NumPy wins** | 1,024 elements | 774.6 | 911.6 | 1.18× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,094.1 | 1,284.0 | 1.17× slower |
| Slice assignment **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,652.6 | 26,559.9 | 1.17× slower |
| fmin.different **NumPy wins** | 1,024 elements | 775.2 | 907.0 | 1.17× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,919.0 | 5,749.0 | 1.17× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 7,152.2 | 8,329.8 | 1.16× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 18,354.3 | 21,349.9 | 1.16× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 16,874.7 | 19,602.5 | 1.16× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 16,861.0 | 19,578.7 | 1.16× slower |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 24,981.3 | 28,991.7 | 1.16× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,098.0 | 1,274.1 | 1.16× slower |
| less equal **NumPy wins** | 1,024 elements | 537.2 | 621.5 | 1.16× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,601.1 | 1,851.7 | 1.16× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 25,100.1 | 29,017.5 | 1.16× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 18,301.4 | 21,053.5 | 1.15× slower |
| divide **NumPy wins** | 1,024 elements | 941.9 | 1,081.8 | 1.15× slower |
| true divide **NumPy wins** | 1,024 elements | 944.1 | 1,081.2 | 1.15× slower |
| sort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 8,450.8 | 9,675.1 | 1.14× slower |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,489.7 | 24,527.1 | 1.14× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 16,872.7 | 19,224.6 | 1.14× slower |
| fmin **NumPy wins** | 1,024 elements | 820.6 | 933.5 | 1.14× slower |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,866.7 | 10,086.0 | 1.14× slower |
| greater **NumPy wins** | 1,024 elements | 570.6 | 648.1 | 1.14× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 16,737.0 | 18,967.6 | 1.13× slower |
| Output reuse: sign **Below 2.0×** | 512 × 3, float64 | 1,666.8 | 1,866.9 | 1.12× slower |
| Output reuse: logical not **Below 2.0×** | 512 × 3, float64 | 1,447.5 | 1,610.1 | 1.11× slower |
| left shift **NumPy wins** | 1,024 elements | 715.1 | 795.4 | 1.11× slower |
| fmax **NumPy wins** | 1,024 elements | 809.3 | 896.9 | 1.11× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 975,709.6 | 1,080,861.9 | 1.11× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 22,049.0 | 24,421.3 | 1.11× slower |
| greater equal **NumPy wins** | 1,024 elements | 561.7 | 621.8 | 1.11× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,361.5 | 29,109.6 | 1.10× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 25,978.7 | 28,651.4 | 1.10× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,922.0 | 21,698.9 | 1.09× slower |
| unique **NumPy wins** | 1,024 elements | 10,179.2 | 11,083.7 | 1.09× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 26,011.8 | 28,291.3 | 1.09× slower |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,432.5 | 2,644.9 | 1.09× slower |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 22,445.3 | 24,376.8 | 1.09× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 13,791.8 | 14,940.7 | 1.08× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 729.8 | 787.4 | 1.08× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 13,771.6 | 14,856.7 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 26,748.3 | 28,847.5 | 1.08× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 13,761.4 | 14,834.1 | 1.08× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 615.5 | 663.4 | 1.08× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 18,757.0 | 20,215.2 | 1.08× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 13,771.5 | 14,805.3 | 1.08× slower |
| isinf **NumPy wins** | 1,024 elements | 610.4 | 655.4 | 1.07× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 582.7 | 620.7 | 1.07× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,949.0 | 10,579.0 | 1.06× slower |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 9,838.0 | 10,435.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 82.6 | 87.5 | 1.06× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 64,123.4 | 67,670.4 | 1.06× slower |
| sign **NumPy wins** | 1,024 elements | 1,201.2 | 1,266.4 | 1.05× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 9,835.9 | 10,368.7 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 82.8 | 87.2 | 1.05× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 15,218.8 | 16,018.4 | 1.05× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,433.4 | 27,817.1 | 1.05× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 19,350.3 | 20,335.6 | 1.05× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 27,294.8 | 28,452.1 | 1.04× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 65,420.1 | 68,071.8 | 1.04× slower |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,095.4 | 33,339.6 | 1.04× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 2,904.0 | 3,012.6 | 1.04× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 17,644.4 | 18,289.5 | 1.04× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 17,655.8 | 18,292.0 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 25,749.0 | 26,592.4 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.0 | 85.7 | 1.03× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 2,728.1 | 2,816.4 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.0 | 85.6 | 1.03× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 10,121.0 | 10,425.0 | 1.03× slower |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,668.8 | 14,056.6 | 1.03× slower |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,236.2 | 10,500.3 | 1.03× slower |
| integer not equal **NumPy wins** | 1,024 elements, int64 | 608.9 | 622.0 | 1.02× slower |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,662.9 | 13,935.2 | 1.02× slower |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,267.3 | 10,471.5 | 1.02× slower |
| logical not **NumPy wins** | 1,024 elements | 1,081.8 | 1,099.1 | 1.02× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, reversed, 3 × 48 left operand | 6,134.5 | 6,231.5 | 1.02× slower |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,687.0 | 13,891.2 | 1.01× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 19,656.3 | 19,937.6 | 1.01× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,724.1 | 13,891.7 | 1.01× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 17,257.5 | 17,462.2 | 1.01× slower |
| 2D reflected matrix multiplication **NumPy wins** | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,111.5 | 6,173.5 | 1.01× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 17,287.2 | 17,418.5 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 47.2 | 47.1 | 1.00× faster |
| integer operator.equal | 1,024 elements, int64 | 614.7 | 613.0 | 1.00× faster |
| arctan2 | 1,024 elements | 16,681.2 | 16,625.6 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 47.8 | 47.6 | 1.00× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,819.0 | 40,496.5 | 1.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,722.3 | 68,122.5 | 1.01× faster |
| arcsinh | 1,024 elements | 17,054.5 | 16,845.8 | 1.01× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,481.5 | 9,343.6 | 1.01× faster |
| pow | 1,024 elements | 16,709.0 | 16,452.5 | 1.02× faster |
| power | 1,024 elements | 16,706.6 | 16,425.3 | 1.02× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,203.5 | 67,994.3 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,213.0 | 16,904.0 | 1.02× faster |
| sinh | 1,024 elements | 13,927.8 | 13,676.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,318.5 | 40,542.5 | 1.02× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,352.2 | 10,142.9 | 1.02× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,642.6 | 10,415.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,120.5 | 49,050.5 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,733.7 | 12,458.2 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,621.5 | 19,194.5 | 1.02× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 18,115.9 | 17,718.0 | 1.02× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,780.5 | 8,580.6 | 1.02× faster |
| Output reuse: left shift **Below 2.0×** | 512 × 3, int64 | 1,041.2 | 1,017.2 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,031.8 | 24,435.6 | 1.02× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 18,159.3 | 17,717.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,494.0 | 49,203.0 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,545.5 | 11,243.2 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,625.5 | 21,020.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,524.0 | 20,879.0 | 1.03× faster |
| expm1 | 1,024 elements | 7,509.2 | 7,261.2 | 1.03× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 718.5 | 693.1 | 1.04× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,764.3 | 10,382.4 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,015.0 | 24,108.4 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,737.9 | 20,937.0 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,015.1 | 10,601.3 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,771.0 | 17,098.5 | 1.04× faster |
| divmod | 1,024 elements | 10,243.3 | 9,846.6 | 1.04× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,576.8 | 16,889.5 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,019.5 | 18,261.0 | 1.04× faster |
| log1p | 1,024 elements | 8,396.8 | 8,055.5 | 1.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,547.3 | 1,483.1 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,694.0 | 16,956.0 | 1.04× faster |
| log | 1,024 elements | 6,126.2 | 5,863.4 | 1.04× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,065.7 | 1,019.9 | 1.04× faster |
| integer operator.not equal | 1,024 elements, int64 | 641.3 | 613.2 | 1.05× faster |
| sin | 1,024 elements | 6,781.9 | 6,476.3 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,966.5 | 20,969.5 | 1.05× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 18,630.0 | 17,772.7 | 1.05× faster |
| arctan | 1,024 elements | 6,258.5 | 5,958.7 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,559.0 | 17,642.0 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,464.0 | 24,196.5 | 1.05× faster |
| Output reuse: logical and **Below 2.0×** | 512 × 3, float64 | 3,381.3 | 3,210.6 | 1.05× faster |
| integer less equal | 1,024 elements, int64 | 654.5 | 620.7 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,982.0 | 17,046.5 | 1.05× faster |
| integer greater | 1,024 elements, int64 | 654.3 | 620.0 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,063.0 | 18,056.0 | 1.06× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 5,415.6 | 5,123.1 | 1.06× faster |
| integer less | 1,024 elements, int64 | 658.0 | 622.4 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,720.5 | 17,670.4 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,136.5 | 19,948.6 | 1.06× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,583.9 | 21,309.0 | 1.06× faster |
| tan | 1,024 elements | 8,195.8 | 7,730.5 | 1.06× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 661.7 | 623.5 | 1.06× faster |
| integer greater equal | 1,024 elements, int64 | 660.1 | 621.5 | 1.06× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,098.4 | 30,167.9 | 1.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,196.0 | 4,882.5 | 1.06× faster |
| arccos | 1,024 elements | 6,334.5 | 5,947.3 | 1.07× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,164.5 | 8,602.3 | 1.07× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,866.0 | 1,751.0 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,805.5 | 26,043.0 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,574.5 | 12,696.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,882.9 | 12,974.5 | 1.07× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 723.3 | 675.5 | 1.07× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,651.0 | 3,409.4 | 1.07× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 477.6 | 445.8 | 1.07× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,564.6 | 1,460.2 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,067.6 | 58,846.2 | 1.07× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 406,650.5 | 378,397.9 | 1.07× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,752.6 | 10,004.3 | 1.07× faster |
| Array method: astype | 1,024 elements | 821.9 | 761.8 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,261.0 | 4,873.6 | 1.08× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,633.0 | 1,512.5 | 1.08× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,633.5 | 19,989.5 | 1.08× faster |
| Output reuse: round **Below 2.0×** | 512 × 3, float64 | 1,341.1 | 1,238.8 | 1.08× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 903.0 | 833.5 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,171.8 | 2,926.6 | 1.08× faster |
| log2 | 1,024 elements | 7,475.3 | 6,892.5 | 1.08× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 479.7 | 442.3 | 1.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,316.0 | 4,897.0 | 1.09× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,297.1 | 26,062.5 | 1.09× faster |
| log10 | 1,024 elements | 9,389.9 | 8,648.3 | 1.09× faster |
| in-place mod | 1,024 elements | 9,031.0 | 8,312.0 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,743.8 | 36,540.0 | 1.09× faster |
| arcsin | 1,024 elements | 6,291.4 | 5,772.0 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,458.5 | 19,644.0 | 1.09× faster |
| integer mod | 1,024 elements, int64 | 8,370.4 | 7,646.7 | 1.09× faster |
| integer remainder | 1,024 elements, int64 | 8,372.3 | 7,642.4 | 1.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,403.5 | 4,930.0 | 1.10× faster |
| sin out **Below 2.0×** | 512 elements | 4,024.5 | 3,666.6 | 1.10× faster |
| pow | 3 elements | 418.7 | 381.3 | 1.10× faster |
| power | 3 elements | 418.7 | 381.1 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 137.2 | 124.6 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,920.3 | 63,423.2 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,079.5 | 19,114.0 | 1.10× faster |
| Array method: tolist | 3 elements | 124.6 | 112.5 | 1.11× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,603.6 | 9,571.2 | 1.11× faster |
| remainder | 1,024 elements | 8,062.8 | 7,262.3 | 1.11× faster |
| normalize | 1,024 elements | 2,706.6 | 2,437.2 | 1.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,358.7 | 3,022.8 | 1.11× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 531.9 | 478.5 | 1.11× faster |
| mod | 1,024 elements | 8,070.5 | 7,257.8 | 1.11× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,485.8 | 7,629.6 | 1.11× faster |
| integer operator.greater | 1,024 elements, int64 | 683.1 | 612.3 | 1.12× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 506.4 | 453.5 | 1.12× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 995.9 | 891.5 | 1.12× faster |
| integer operator.less | 1,024 elements, int64 | 684.8 | 612.8 | 1.12× faster |
| integer operator.less equal | 1,024 elements, int64 | 686.4 | 613.6 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,139.5 | 1,014.0 | 1.12× faster |
| integer operator.greater equal | 1,024 elements, int64 | 690.0 | 613.4 | 1.12× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,265.0 | 1,122.0 | 1.13× faster |
| cos | 1,024 elements | 7,634.7 | 6,747.0 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 125.2 | 110.4 | 1.13× faster |
| Array method: transpose | 1,024 elements | 237.9 | 209.7 | 1.13× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 37,217.7 | 32,737.0 | 1.14× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 506.2 | 445.1 | 1.14× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,562.4 | 13,676.3 | 1.14× faster |
| Array method: tobytes | 1,024 elements | 215.7 | 188.9 | 1.14× faster |
| Array method: transpose | 3 elements | 245.1 | 214.3 | 1.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,954.5 | 14,777.5 | 1.15× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 17,148.3 | 14,929.3 | 1.15× faster |
| Arguments: divmod partial out **Below 2.0×** | 512 × 3, float64 | 17,978.6 | 15,633.9 | 1.15× faster |
| Column-major output: add | 16 × 8, float64, transposed | 507.6 | 441.4 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.4 | 121.2 | 1.15× faster |
| floor divide | 1,024 elements | 9,054.2 | 7,863.4 | 1.15× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,621.6 | 7,479.3 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 140.6 | 121.9 | 1.15× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 956.5 | 829.0 | 1.15× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 17,202.7 | 14,884.1 | 1.16× faster |
| linalg.norm | 1,024 elements | 1,181.8 | 1,022.4 | 1.16× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 449.7 | 388.9 | 1.16× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,258.8 | 1,088.5 | 1.16× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,317.3 | 2,863.7 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 177.2 | 152.9 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 284.4 | 245.3 | 1.16× faster |
| Array method: reshape | 1,024 elements | 207.3 | 178.7 | 1.16× faster |
| sqrt out **Below 2.0×** | 512 elements | 780.7 | 670.7 | 1.16× faster |
| sqrt | 1,024 elements | 1,154.9 | 991.9 | 1.16× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 490.0 | 420.6 | 1.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,332.3 | 2,859.3 | 1.17× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,049.0 | 894.0 | 1.17× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 961.5 | 819.4 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 128.3 | 108.9 | 1.18× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,462.0 | 14,813.0 | 1.18× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 4,889.2 | 4,143.6 | 1.18× faster |
| exp | 1,024 elements | 6,034.6 | 5,102.0 | 1.18× faster |
| integer divmod | 1,024 elements, int64 | 10,108.0 | 8,529.4 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,644.5 | 3,064.5 | 1.19× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,104,067.7 | 926,289.7 | 1.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,599.4 | 2,177.7 | 1.19× faster |
| operator.divmod | 1,024 elements | 10,235.4 | 8,572.8 | 1.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,568.6 | 2,150.9 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,676.5 | 3,073.5 | 1.20× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 511.4 | 425.9 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,722.5 | 3,093.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,777.4 | 3,129.5 | 1.21× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 535.9 | 441.7 | 1.21× faster |
| subtract | 1,024 elements | 653.5 | 538.5 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.3 | 88.1 | 1.22× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 18,462.2 | 15,140.8 | 1.22× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,061.9 | 13,982.3 | 1.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,216.5 | 3,445.6 | 1.22× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 463.8 | 377.6 | 1.23× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 445.4 | 362.3 | 1.23× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 920.0 | 747.4 | 1.23× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 442.5 | 357.7 | 1.24× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,554.5 | 2,063.6 | 1.24× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 551.5 | 445.0 | 1.24× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,153.6 | 4,154.7 | 1.24× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 477.6 | 385.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,410.0 | 6,733.5 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,623.5 | 6,851.4 | 1.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,232.0 | 1,772.9 | 1.26× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 506.5 | 401.6 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,296.7 | 3,406.2 | 1.26× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 330.6 | 260.6 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,285.5 | 4,951.0 | 1.27× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 484.4 | 381.4 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,298.0 | 4,958.5 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,441.7 | 9,793.1 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,468.1 | 51,409.9 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,423.5 | 9,755.3 | 1.27× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,633.0 | 2,848.5 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,387.9 | 5,003.0 | 1.28× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 442.8 | 346.3 | 1.28× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,347.2 | 1,829.7 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,375.2 | 45,471.3 | 1.28× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,387.1 | 1,079.7 | 1.28× faster |
| count nonzero | 1,024 elements | 786.5 | 611.3 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,463.4 | 5,009.0 | 1.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,718.5 | 12,930.5 | 1.29× faster |
| floor divide | 3 elements | 396.7 | 306.7 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,993.5 | 1,539.9 | 1.29× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,284.6 | 1,762.4 | 1.30× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 987.5 | 760.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,827.5 | 2,944.5 | 1.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,559.5 | 15,814.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,845.0 | 2,931.5 | 1.31× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 483.5 | 367.2 | 1.32× faster |
| Array method: reshape | 3 elements | 207.8 | 157.5 | 1.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,307.0 | 15,391.4 | 1.32× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 965.0 | 729.5 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 158.3 | 119.5 | 1.32× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 470.4 | 354.5 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,483.1 | 6,386.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,611.1 | 6,476.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,078.5 | 811.0 | 1.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,954.3 | 2,212.5 | 1.34× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 2,397.5 | 1,791.6 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,190.6 | 16,550.5 | 1.34× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,938.4 | 2,929.5 | 1.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,266.1 | 16,524.5 | 1.35× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 639.6 | 473.8 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,632.5 | 15,997.5 | 1.35× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,297.2 | 5,389.2 | 1.35× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,370.9 | 1,746.1 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,824.2 | 2,079.9 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,811.1 | 2,067.6 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,156.5 | 16,252.0 | 1.36× faster |
| Column-major output: square | 16 × 8, float64, transposed | 512.6 | 375.5 | 1.37× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,797.3 | 15,951.7 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,013.5 | 740.0 | 1.37× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,028.0 | 2,921.5 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,072.0 | 16,007.0 | 1.38× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,363.7 | 987.6 | 1.38× faster |
| Output reuse: hypot **Below 2.0×** | 512 × 3, float64 | 12,472.5 | 8,977.8 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 771.7 | 554.6 | 1.39× faster |
| Arguments: astype copy | 8 × 3, float64 | 145.6 | 104.6 | 1.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,679.0 | 13,412.5 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 774.4 | 556.0 | 1.39× faster |
| integer abs | 1,024 elements, int64 | 620.9 | 445.7 | 1.39× faster |
| signbit | 1,024 elements | 566.7 | 406.4 | 1.39× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,317.2 | 16,714.3 | 1.40× faster |
| Array method: prod | 1,024 elements | 1,721.7 | 1,232.9 | 1.40× faster |
| hypot | 1,024 elements | 9,086.4 | 6,498.7 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,393.0 | 15,269.0 | 1.40× faster |
| integer absolute | 1,024 elements, int64 | 621.8 | 443.4 | 1.40× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 463,209.7 | 329,805.4 | 1.40× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,518.8 | 3,215.8 | 1.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,496.5 | 12,434.5 | 1.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,335.5 | 13,027.0 | 1.41× faster |
| Array method: ravel | 1,024 elements | 139.6 | 98.9 | 1.41× faster |
| Array method: ravel | 3 elements | 139.6 | 98.8 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,504.5 | 1,060.0 | 1.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,334.0 | 12,902.0 | 1.42× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,551.2 | 5,986.2 | 1.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,410.0 | 13,578.5 | 1.43× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 4,812.6 | 3,356.9 | 1.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,767.4 | 13,031.0 | 1.44× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 645.4 | 447.8 | 1.44× faster |
| integer negative | 1,024 elements, int64 | 559.5 | 388.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,453.0 | 3,083.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,622.0 | 1,122.9 | 1.44× faster |
| Output reuse: logical xor **Below 2.0×** | 16 × 8, float64, column-major input and output | 615.0 | 425.6 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,318.5 | 13,334.0 | 1.45× faster |
| square | 3 elements | 409.7 | 282.6 | 1.45× faster |
| integer operator.negative | 1,024 elements, int64 | 547.8 | 377.6 | 1.45× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,883.7 | 8,854.6 | 1.46× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 498,890.9 | 342,071.6 | 1.46× faster |
| float64 | scalar 1,024 | 132.0 | 90.5 | 1.46× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 654.1 | 448.2 | 1.46× faster |
| float64 | scalar 3 | 132.3 | 90.6 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,677.0 | 2,517.5 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,578.0 | 3,120.5 | 1.47× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 737.6 | 501.4 | 1.47× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,951.7 | 14,910.2 | 1.47× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 1,300.5 | 877.9 | 1.48× faster |
| in-place right shift | 1,024 elements | 1,258.0 | 847.0 | 1.49× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,382.5 | 930.0 | 1.49× faster |
| Array method: min | 1,024 elements | 723.6 | 486.5 | 1.49× faster |
| Array method: all | 1,024 elements | 1,261.0 | 845.3 | 1.49× faster |
| Output reuse: cumsum **Below 2.0×** | 512 × 32, float64, transposed, axis 0 | 59,526.9 | 39,777.3 | 1.50× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 746.9 | 498.3 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,594.5 | 3,060.0 | 1.50× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 1,302.7 | 864.9 | 1.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 652.7 | 433.3 | 1.51× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,723.0 | 9,109.3 | 1.51× faster |
| Array method: max | 1,024 elements | 728.2 | 482.3 | 1.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,663.0 | 3,086.6 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,606.6 | 3,025.4 | 1.52× faster |
| integer multiply | 1,024 elements, int64 | 748.6 | 491.3 | 1.52× faster |
| integer true divide | 1,024 elements, int64 | 2,374.0 | 1,553.4 | 1.53× faster |
| integer divide | 1,024 elements, int64 | 2,375.4 | 1,553.1 | 1.53× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,279.7 | 836.6 | 1.53× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,264.6 | 826.5 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,866.9 | 1,873.4 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,960.0 | 1,934.2 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,826.0 | 2,499.5 | 1.53× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,139.9 | 3,349.2 | 1.53× faster |
| isfinite | 1,024 elements | 628.6 | 408.6 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,321.5 | 857.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,420.5 | 921.0 | 1.54× faster |
| square | 1,024 elements | 697.4 | 451.9 | 1.54× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 355.3 | 229.5 | 1.55× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,745.5 | 7,574.7 | 1.55× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 970.7 | 626.0 | 1.55× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,672.8 | 2,364.3 | 1.55× faster |
| Arguments: tobytes order | 512 × 3, float64 | 910.7 | 585.5 | 1.56× faster |
| in-place floor divide | 1,024 elements | 1,960.0 | 1,256.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,633.2 | 2,964.9 | 1.56× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,636.3 | 2,325.7 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,318.5 | 843.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,414.0 | 11,770.9 | 1.56× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 586.0 | 374.2 | 1.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,937.0 | 14,537.5 | 1.58× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,349.0 | 853.5 | 1.58× faster |
| integer floor divide | 1,024 elements, int64 | 8,359.8 | 5,288.8 | 1.58× faster |
| operator.floordiv | 1,024 elements | 8,387.6 | 5,286.4 | 1.59× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 380.6 | 239.8 | 1.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,104.5 | 5,727.5 | 1.59× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,303.6 | 3,333.1 | 1.59× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 517.9 | 325.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,343.0 | 5,860.0 | 1.59× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 554.4 | 347.6 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,592.5 | 11,648.6 | 1.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,072.9 | 1,921.5 | 1.60× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,454.1 | 1,534.3 | 1.60× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 494.9 | 309.4 | 1.60× faster |
| integer add | 1,024 elements, int64 | 682.4 | 426.1 | 1.60× faster |
| take | 1,024 elements | 2,295.8 | 1,427.6 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,734.5 | 2,942.5 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,983.5 | 11,172.5 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,082.6 | 11,231.5 | 1.61× faster |
| iterable | 1,024 elements | 133.9 | 82.9 | 1.62× faster |
| integer operator.multiply | 1,024 elements, int64 | 783.7 | 484.2 | 1.62× faster |
| clip | 1,024 elements | 2,277.7 | 1,406.8 | 1.62× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,211.8 | 3,217.5 | 1.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,404.5 | 2,714.0 | 1.62× faster |
| Output reuse: cumprod **Below 2.0×** | 512 × 32, float64, packed, axis 0 | 49,195.2 | 30,300.0 | 1.62× faster |
| Output reuse: vecdot **Below 2.0×** | 512 × 3, float64 | 4,595.2 | 2,830.1 | 1.62× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 3,847.9 | 2,368.7 | 1.62× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,297.1 | 1,410.6 | 1.63× faster |
| iterable | 3 elements | 135.5 | 83.2 | 1.63× faster |
| Column-major output: less | 16 × 8, float64, transposed | 497.7 | 305.4 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,820.5 | 2,957.5 | 1.63× faster |
| zeros | 1,024 elements | 291.3 | 178.5 | 1.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,187.0 | 13,567.0 | 1.64× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,052.0 | 5,523.8 | 1.64× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 607.9 | 370.4 | 1.64× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 3,835.8 | 2,325.7 | 1.65× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 496.9 | 300.2 | 1.66× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 498.6 | 300.9 | 1.66× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,267.0 | 763.0 | 1.66× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 495.4 | 298.1 | 1.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,213.5 | 15,157.0 | 1.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,195.0 | 14,502.5 | 1.67× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,395.3 | 831.9 | 1.68× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 729.1 | 434.6 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,884.0 | 13,618.0 | 1.68× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,396.7 | 830.2 | 1.68× faster |
| squared length | 16,384 values, stepped bool | 5,867.1 | 3,484.2 | 1.68× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,091.6 | 2,426.9 | 1.69× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,327.5 | 4,329.8 | 1.69× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 887.6 | 524.4 | 1.69× faster |
| integer operator.add | 1,024 elements, int64 | 719.9 | 425.3 | 1.69× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,071.6 | 2,993.4 | 1.69× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 630.7 | 372.2 | 1.69× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 498.6 | 294.1 | 1.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,814.4 | 14,612.0 | 1.70× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 1,391.4 | 818.1 | 1.70× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 4,230.4 | 2,486.0 | 1.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,925.4 | 14,004.9 | 1.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,049.0 | 4,703.0 | 1.71× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,636.8 | 2,119.0 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,003.9 | 1,748.1 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,248.5 | 12,927.5 | 1.72× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,434.1 | 831.9 | 1.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,764.5 | 14,931.5 | 1.73× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,428.5 | 826.0 | 1.73× faster |
| nvarray | 3 elements | 170.7 | 98.7 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,503.5 | 2,020.0 | 1.73× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 408.6 | 235.5 | 1.74× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 879.9 | 506.9 | 1.74× faster |
| nvarray | 1,024 elements | 293.1 | 168.8 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,153.5 | 12,169.0 | 1.74× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 5,390.1 | 3,098.1 | 1.74× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 512.4 | 294.3 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,137.9 | 12,711.4 | 1.74× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,409.5 | 11,707.3 | 1.74× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,620.0 | 929.1 | 1.74× faster |
| Output reuse: nanmin across rows **Below 2.0×** | 512 × 64, float64 | 63,720.6 | 36,530.8 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,551.5 | 2,034.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,750.2 | 2,147.5 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,233.5 | 3,566.5 | 1.75× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,586.6 | 2,619.8 | 1.75× faster |
| zeros | 3 elements | 170.9 | 97.6 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,404.6 | 802.0 | 1.75× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,900.9 | 8,507.3 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,493.0 | 3,707.0 | 1.75× faster |
| Output reuse: bitwise or **Below 2.0×** | 512 × 3, int64 | 1,030.0 | 588.0 | 1.75× faster |
| random.rand | 1,024 elements | 6,261.1 | 3,571.9 | 1.75× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 4,602.1 | 2,625.3 | 1.75× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 717.6 | 409.2 | 1.75× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,179.0 | 1,812.0 | 1.75× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,464.5 | 833.8 | 1.76× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,099.7 | 625.7 | 1.76× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 4,323.7 | 2,459.9 | 1.76× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,797.1 | 19,175.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,034.0 | 2,855.4 | 1.76× faster |
| in-place power | 1,024 elements | 823.5 | 467.1 | 1.76× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 158,022.3 | 89,577.0 | 1.76× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 892.8 | 506.0 | 1.76× faster |
| empty | 3 elements | 168.7 | 95.6 | 1.76× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,180.5 | 1,232.4 | 1.77× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,625.8 | 89,031.3 | 1.77× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 489.0 | 276.2 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,540.9 | 4,822.0 | 1.77× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 904.0 | 510.0 | 1.77× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,291.7 | 728.0 | 1.77× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,281.2 | 1,848.0 | 1.78× faster |
| Output reuse: bitwise and **Below 2.0×** | 512 × 3, int64 | 1,038.0 | 584.3 | 1.78× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,511.0 | 1,974.4 | 1.78× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 430,166.6 | 241,861.3 | 1.78× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 904.8 | 508.7 | 1.78× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 546.2 | 307.0 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,486.4 | 7,016.4 | 1.78× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,298.1 | 727.9 | 1.78× faster |
| array equal | 1,024 elements | 1,658.4 | 929.5 | 1.78× faster |
| Output reuse: bitwise xor **Below 2.0×** | 512 × 3, int64 | 1,038.4 | 581.7 | 1.79× faster |
| subtract | 3 elements | 373.5 | 209.1 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,516.0 | 12,594.5 | 1.79× faster |
| invert | 1,024 elements | 546.6 | 305.4 | 1.79× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 4,809.1 | 2,684.9 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,056.4 | 1,703.5 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,892.4 | 12,200.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,096.0 | 12,305.0 | 1.80× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,219.0 | 678.6 | 1.80× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,253.5 | 50,202.5 | 1.80× faster |
| multiply | 3 elements | 375.1 | 208.6 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,835.0 | 12,135.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,327.0 | 737.0 | 1.80× faster |
| count nonzero | 16,384 values, packed bool | 1,026.0 | 569.4 | 1.80× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 487.8 | 270.4 | 1.80× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,689.3 | 11,458.5 | 1.81× faster |
| bitwise or | 1,024 elements | 671.4 | 371.7 | 1.81× faster |
| size | 3 elements | 222.6 | 123.1 | 1.81× faster |
| Output reuse: not equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 487.3 | 269.3 | 1.81× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,161.5 | 641.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.5 | 2,538.0 | 1.81× faster |
| bitwise and | 1,024 elements | 688.0 | 377.4 | 1.82× faster |
| size | 1,024 elements | 221.9 | 121.7 | 1.82× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 489.4 | 268.4 | 1.82× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 490.4 | 268.8 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,282.1 | 2,342.1 | 1.83× faster |
| bitwise xor | 1,024 elements | 675.5 | 369.4 | 1.83× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,242.2 | 679.3 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,127.6 | 2,256.0 | 1.83× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 497.9 | 271.6 | 1.83× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 1,302.3 | 710.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,270.1 | 2,873.0 | 1.83× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 693.1 | 377.4 | 1.84× faster |
| squared length | 16,384 values, packed bool | 1,024.0 | 557.1 | 1.84× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,245.7 | 677.7 | 1.84× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 489.4 | 265.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,640.0 | 2,514.0 | 1.85× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,832.4 | 1,534.5 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,203.9 | 2,277.5 | 1.85× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 489.0 | 264.5 | 1.85× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 102,404.0 | 55,350.5 | 1.85× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.3 | 677.2 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,207.5 | 9,272.0 | 1.86× faster |
| frombuffer.writable | 3 elements | 241.4 | 130.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,926.0 | 2,111.0 | 1.86× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 3,656.8 | 1,965.6 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,188.0 | 2,244.5 | 1.87× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 468,840.8 | 251,196.6 | 1.87× faster |
| bitwise not | 1,024 elements | 569.7 | 305.2 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 874.2 | 468.1 | 1.87× faster |
| bitwise invert | 1,024 elements | 570.2 | 305.3 | 1.87× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,154.5 | 2,757.0 | 1.87× faster |
| add | 3 elements | 374.8 | 200.4 | 1.87× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 483.1 | 258.0 | 1.87× faster |
| fmin | 3 elements | 435.4 | 232.5 | 1.87× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 402.8 | 214.8 | 1.88× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 658.4 | 350.7 | 1.88× faster |
| negative | 1,024 elements | 568.3 | 302.3 | 1.88× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 1,308.6 | 695.9 | 1.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,437.0 | 3,422.0 | 1.88× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 467.1 | 248.2 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,909.5 | 11,639.5 | 1.88× faster |
| fmax | 3 elements | 435.3 | 230.5 | 1.89× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,329.9 | 702.6 | 1.89× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,164.0 | 614.1 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,752.8 | 2,507.4 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,703.3 | 3,535.4 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,709.4 | 3,538.4 | 1.90× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 624.1 | 328.8 | 1.90× faster |
| empty | 1,024 elements | 220.1 | 115.9 | 1.90× faster |
| expm1 | 3 elements | 386.9 | 203.4 | 1.90× faster |
| integer subtract | 1,024 elements, int64 | 690.6 | 362.9 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,415.5 | 2,845.5 | 1.90× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 713.2 | 374.5 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,864.8 | 2,554.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,604.0 | 3,466.5 | 1.91× faster |
| 2D logical or with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,147.0 | 2,701.4 | 1.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,262.5 | 2,760.0 | 1.91× faster |
| sinh | 3 elements | 406.7 | 213.3 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,801.5 | 1,468.9 | 1.91× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 462.0 | 241.8 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,265.3 | 2,747.2 | 1.92× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 920.8 | 479.7 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,121.9 | 584.3 | 1.92× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,352.1 | 702.9 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,965.6 | 2,060.7 | 1.92× faster |
| arcsinh | 3 elements | 413.4 | 214.8 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,290.5 | 1,190.0 | 1.92× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,618.8 | 1,879.8 | 1.93× faster |
| frombuffer.writable | 1,024 elements | 250.6 | 130.0 | 1.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,147.0 | 594.3 | 1.93× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 909.2 | 469.5 | 1.94× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,852.6 | 14,375.0 | 1.94× faster |
| log1p | 3 elements | 393.0 | 202.5 | 1.94× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,283.1 | 660.0 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,477.8 | 2,302.5 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,297.2 | 2,206.6 | 1.95× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 467.0 | 239.7 | 1.95× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,299.1 | 666.2 | 1.95× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,168.8 | 1,110.9 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,266.8 | 648.1 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,924.3 | 1,495.6 | 1.96× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 640.8 | 327.6 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,961.5 | 1,512.6 | 1.96× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,042.8 | 1,554.0 | 1.96× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,298.9 | 660.4 | 1.97× faster |
| log10 | 3 elements | 391.6 | 199.0 | 1.97× faster |
| column stack | 1,024 elements | 2,611.1 | 1,325.7 | 1.97× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 646.7 | 328.1 | 1.97× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,311.6 | 665.1 | 1.97× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 918.0 | 465.5 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,921.7 | 3,505.1 | 1.97× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,968.6 | 3,528.6 | 1.97× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 486.6 | 246.1 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,634.0 | 9,424.0 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,441.7 | 727.6 | 1.98× faster |
| exp | 3 elements | 382.6 | 193.0 | 1.98× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,855.0 | 1,944.6 | 1.98× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,868.9 | 1,949.8 | 1.98× faster |
| Arguments: empty like shape | 8 × 3, float64 | 408.7 | 205.9 | 1.98× faster |
| Column-major output: add | 16 × 8, int64, transposed | 498.4 | 250.3 | 1.99× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,945.5 | 2,985.0 | 1.99× faster |
| cumprod | 1,024 elements | 5,170.3 | 2,594.9 | 1.99× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 437.4 | 219.5 | 1.99× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 496.1 | 248.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 38,095.9 | 19,041.7 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 298.2 | 148.5 | 2.01× faster |
| where | 1,024 elements | 1,722.6 | 857.4 | 2.01× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,213.3 | 18,505.1 | 2.01× faster |
| absolute | 1,024 elements | 597.0 | 296.8 | 2.01× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 472.4 | 234.7 | 2.01× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,011.0 | 1,495.5 | 2.01× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,447.5 | 3,693.0 | 2.02× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 910.5 | 451.4 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,709.5 | 2,830.5 | 2.02× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,710.4 | 2,334.3 | 2.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,125.9 | 557.6 | 2.02× faster |
| integer operator.subtract | 1,024 elements, int64 | 725.8 | 359.4 | 2.02× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,901.5 | 2,922.0 | 2.02× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,458.8 | 18,530.3 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,314.0 | 650.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,050.0 | 2,497.0 | 2.02× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,372.0 | 1,664.5 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,992.5 | 9,365.5 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,733.5 | 2,333.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,807.0 | 2,862.0 | 2.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,940.1 | 1,449.0 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,568.6 | 772.9 | 2.03× faster |
| array equiv | 1,024 elements | 2,037.9 | 1,004.1 | 2.03× faster |
| isclose | 128 × 128, strided int64, broadcast column | 75,497.0 | 37,188.1 | 2.03× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 503.6 | 248.0 | 2.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,053.5 | 1,503.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,293.0 | 2,604.4 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,015.0 | 8,858.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,320.0 | 3,596.5 | 2.04× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,198.0 | 588.1 | 2.04× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 928.6 | 455.4 | 2.04× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,130.7 | 10,844.2 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 919.9 | 450.6 | 2.04× faster |
| abs | 1,024 elements | 607.9 | 297.6 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,086.5 | 2,484.0 | 2.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,079.2 | 526.9 | 2.05× faster |
| concatenate | 1,024 elements | 1,091.1 | 532.4 | 2.05× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,367.2 | 666.3 | 2.05× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 20,211.0 | 9,846.9 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,377.0 | 2,619.5 | 2.05× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 642.8 | 313.1 | 2.05× faster |
| prod | 1,024 elements | 2,398.3 | 1,166.8 | 2.06× faster |
| ndim | 1,024 elements | 180.5 | 87.7 | 2.06× faster |
| integer operator.invert | 1,024 elements, int64 | 607.9 | 295.3 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,633.1 | 1,764.7 | 2.06× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,744.7 | 14,928.6 | 2.06× faster |
| frombuffer | 1,024 elements | 255.7 | 124.0 | 2.06× faster |
| ndim | 3 elements | 180.9 | 87.7 | 2.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,836.9 | 1,858.6 | 2.06× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,344.2 | 1,619.2 | 2.07× faster |
| sin out | 8 elements | 432.8 | 209.3 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,332.5 | 643.9 | 2.07× faster |
| true divide | 3 elements | 362.6 | 175.2 | 2.07× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,279.5 | 9,792.8 | 2.07× faster |
| arctan2 | 3 elements | 409.2 | 197.3 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,882.5 | 2,836.0 | 2.07× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 425.3 | 205.0 | 2.07× faster |
| empty like | 3 elements | 290.3 | 139.9 | 2.08× faster |
| log | 3 elements | 386.6 | 186.3 | 2.08× faster |
| 3D vector subtraction | pre-existing rows | 403.0 | 194.2 | 2.08× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 407.6 | 196.1 | 2.08× faster |
| 2D vector subtraction | pre-existing rows | 402.0 | 193.3 | 2.08× faster |
| divide | 3 elements | 363.4 | 174.7 | 2.08× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,194.1 | 36,600.7 | 2.08× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 645.0 | 309.8 | 2.08× faster |
| frombuffer | 3 elements | 255.5 | 122.6 | 2.08× faster |
| fmin.different | 3 elements | 407.2 | 195.2 | 2.09× faster |
| signbit | 3 elements | 373.7 | 179.1 | 2.09× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 470.6 | 225.5 | 2.09× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,302.0 | 1,103.0 | 2.09× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 445.4 | 213.0 | 2.09× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,979.4 | 1,901.6 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,027.0 | 4,306.5 | 2.10× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 941.8 | 448.8 | 2.10× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,901.1 | 1,857.4 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,934.1 | 11,865.5 | 2.10× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,074.0 | 1,462.5 | 2.10× faster |
| log2 | 3 elements | 392.3 | 186.5 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,015.7 | 482.4 | 2.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,907.5 | 2,803.5 | 2.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 898.3 | 425.1 | 2.11× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 655.5 | 309.9 | 2.12× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 476.8 | 225.3 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,556.9 | 1,680.3 | 2.12× faster |
| arcsin | 3 elements | 386.6 | 182.6 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,225.1 | 4,356.5 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,018.0 | 480.6 | 2.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 655.6 | 309.1 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,507.0 | 2,124.5 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,479.7 | 696.9 | 2.12× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 474.5 | 223.3 | 2.12× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,025.5 | 952.0 | 2.13× faster |
| 3D vector component-wise multiplication | pre-existing rows | 407.4 | 191.0 | 2.13× faster |
| arctan | 3 elements | 388.0 | 181.9 | 2.13× faster |
| 2D vector component-wise multiplication | pre-existing rows | 405.3 | 190.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,459.5 | 2,083.0 | 2.14× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 977.5 | 456.1 | 2.14× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 444.0 | 207.0 | 2.14× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 77,260.8 | 35,951.3 | 2.15× faster |
| Array method: flatten | 3 elements | 247.7 | 115.1 | 2.15× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 431.5 | 200.5 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,137.5 | 11,668.0 | 2.15× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,034.6 | 479.6 | 2.16× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 930.8 | 431.3 | 2.16× faster |
| Arguments: interp period | 512 elements | 16,658.2 | 7,718.7 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,969.1 | 1,374.8 | 2.16× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 479.6 | 221.7 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,037.2 | 479.4 | 2.16× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,200.4 | 9,798.6 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,474.5 | 10,849.0 | 2.16× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,788.8 | 826.7 | 2.16× faster |
| 3D vector addition | pre-existing rows | 405.3 | 187.3 | 2.16× faster |
| isfinite | 3 elements | 390.5 | 180.4 | 2.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,654.3 | 1,225.2 | 2.17× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,345.0 | 620.7 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,764.9 | 2,197.0 | 2.17× faster |
| isnan | 3 elements | 386.5 | 178.1 | 2.17× faster |
| 2D vector addition | pre-existing rows | 404.6 | 186.4 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 586.2 | 270.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,048.9 | 482.6 | 2.17× faster |
| operator.divmod | 3 elements | 959.2 | 441.1 | 2.17× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 643.7 | 295.9 | 2.18× faster |
| isinf | 3 elements | 388.1 | 178.4 | 2.18× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 912.1 | 418.7 | 2.18× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.5 | 495.5 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,048.4 | 480.3 | 2.18× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 931.3 | 426.2 | 2.19× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.7 | 496.4 | 2.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,568.6 | 717.8 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,024.0 | 468.3 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 590.6 | 270.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,802.5 | 2,194.0 | 2.19× faster |
| Array method: copy | 3 elements | 242.8 | 110.8 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 483.6 | 220.4 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,353.4 | 1,527.5 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 904.1 | 411.7 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,083.6 | 493.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,572.4 | 2,079.5 | 2.20× faster |
| integer add | 3 elements, int64 | 368.9 | 167.5 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,755.4 | 795.4 | 2.21× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,519.1 | 1,594.0 | 2.21× faster |
| integer remainder | 3 elements, int64 | 387.5 | 175.4 | 2.21× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 939.8 | 425.2 | 2.21× faster |
| integer mod | 3 elements, int64 | 387.7 | 175.4 | 2.21× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,361.7 | 1,970.1 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,006.0 | 1,357.2 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,717.0 | 2,129.5 | 2.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,746.3 | 788.2 | 2.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,065.2 | 480.3 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,488.0 | 10,590.0 | 2.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,087.5 | 489.6 | 2.22× faster |
| squared distance | 1,024 elements | 1,599.3 | 719.3 | 2.22× faster |
| searchsorted | 1,024 elements | 13,628.9 | 6,127.1 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,079.9 | 485.3 | 2.23× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,047.7 | 469.9 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 579.8 | 259.8 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,040.5 | 466.1 | 2.23× faster |
| integer divmod | 3 elements, int64 | 923.7 | 411.9 | 2.24× faster |
| fromiter | 3 elements | 544.4 | 242.5 | 2.24× faster |
| rad2deg | 3 elements | 336.6 | 149.8 | 2.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,074.1 | 478.0 | 2.25× faster |
| Arguments: transpose axes | 8 × 3, float64 | 472.3 | 210.0 | 2.25× faster |
| Output reuse: divide | 8 × 3, float64 | 551.0 | 244.9 | 2.25× faster |
| nanmax | 1,024 elements, finite/NaN | 2,771.8 | 1,231.5 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,646.5 | 2,062.0 | 2.25× faster |
| degrees | 3 elements | 334.8 | 148.5 | 2.25× faster |
| radians | 3 elements | 332.3 | 147.3 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,359.2 | 2,373.0 | 2.26× faster |
| random.uniform | 1,024 elements | 8,330.6 | 3,687.9 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,765.0 | 10,952.5 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,985.3 | 1,319.3 | 2.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,763.5 | 1,663.0 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,124.3 | 496.8 | 2.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.9 | 1,193.4 | 2.26× faster |
| atleast 2d | 3 elements | 470.4 | 207.8 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,140.9 | 503.7 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,074.9 | 474.4 | 2.27× faster |
| Arguments: fromiter count | 8 Python integers | 674.3 | 297.5 | 2.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,119.8 | 493.8 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,385.7 | 2,373.8 | 2.27× faster |
| where(condition): 1d | 8 elements | 395.0 | 174.1 | 2.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,836.0 | 2,129.5 | 2.27× faster |
| deg2rad | 3 elements | 334.3 | 147.2 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,870.5 | 2,143.6 | 2.27× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,501.8 | 2,421.3 | 2.27× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,263.6 | 1,875.9 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,151.0 | 506.1 | 2.27× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,137.6 | 499.8 | 2.28× faster |
| Arguments: empty like shape | 512 × 3, float64 | 493.8 | 216.6 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,709.5 | 1,626.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,690.1 | 1,179.0 | 2.28× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,110.1 | 485.5 | 2.29× faster |
| concatenate | 3 elements | 588.5 | 257.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,906.5 | 10,002.5 | 2.29× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 519.2 | 226.5 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 932.4 | 406.5 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,114.2 | 485.6 | 2.29× faster |
| integer floor divide | 3 elements, int64 | 388.8 | 169.4 | 2.30× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,093.1 | 1,346.4 | 2.30× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,706.3 | 2,048.5 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,781.5 | 1,643.2 | 2.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,313.8 | 2,304.8 | 2.31× faster |
| empty like | 1,024 elements | 324.9 | 140.9 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 905.2 | 392.5 | 2.31× faster |
| Output reuse: add | 8 × 3, float64 | 556.4 | 241.2 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,951.3 | 3,442.7 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,102.7 | 477.2 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,550.5 | 11,056.0 | 2.31× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,118.6 | 483.6 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,045.9 | 1,316.8 | 2.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,759.0 | 1,192.6 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,056.4 | 456.1 | 2.32× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,213.9 | 523.9 | 2.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,884.0 | 1,674.0 | 2.32× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,624.0 | 1,128.6 | 2.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 341.4 | 146.8 | 2.33× faster |
| hypot | 3 elements | 382.4 | 164.1 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,105.6 | 474.3 | 2.33× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 76,336.5 | 32,701.3 | 2.33× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 389.0 | 166.6 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,145.0 | 490.2 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,613.9 | 1,974.5 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,666.0 | 10,117.0 | 2.34× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,911.5 | 1,670.5 | 2.34× faster |
| floor | 3 elements | 349.0 | 149.0 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,147.8 | 490.0 | 2.34× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 63,798.9 | 27,176.4 | 2.35× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 624.9 | 265.6 | 2.35× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 504.1 | 214.1 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,799.5 | 1,184.9 | 2.36× faster |
| linspace: dtype=int64 | 512 samples | 6,857.2 | 2,900.2 | 2.36× faster |
| reshape | 1,024 elements | 663.9 | 280.5 | 2.37× faster |
| Array method: flatten | 1,024 elements | 429.2 | 181.1 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,638.5 | 1,949.1 | 2.38× faster |
| atleast 1d | 3 elements | 245.4 | 103.0 | 2.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 560.5 | 235.2 | 2.38× faster |
| logical and | 3 elements | 380.3 | 159.5 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,086.4 | 455.6 | 2.38× faster |
| atleast 1d | 1,024 elements | 245.4 | 102.9 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,306.5 | 1,804.5 | 2.39× faster |
| copysign | 3 elements | 405.5 | 169.8 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 932.4 | 390.3 | 2.39× faster |
| Output reuse: rint | 8 × 3, float64 | 317.1 | 132.7 | 2.39× faster |
| array | 3 elements | 320.0 | 133.9 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 688.9 | 288.2 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,148.2 | 479.8 | 2.39× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 521.9 | 218.0 | 2.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.6 | 501.4 | 2.39× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 77,043.5 | 32,163.6 | 2.40× faster |
| transpose | 16 × 64 | 372.4 | 155.3 | 2.40× faster |
| in-place mod | 3 elements | 873.0 | 364.0 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,097.8 | 457.6 | 2.40× faster |
| Output reuse: multiply | 8 × 3, float64 | 562.9 | 234.3 | 2.40× faster |
| all | 1,024 elements | 2,072.2 | 862.0 | 2.40× faster |
| Output reuse: maximum | 8 × 3, float64 | 575.4 | 239.3 | 2.40× faster |
| sqrt out | 8 elements | 375.2 | 156.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,344.7 | 1,803.8 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,704.5 | 1,952.2 | 2.41× faster |
| Output reuse: minimum | 8 × 3, float64 | 576.2 | 239.1 | 2.41× faster |
| shape | 1,024 elements | 204.0 | 84.6 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 677.1 | 280.4 | 2.41× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,340.8 | 968.2 | 2.42× faster |
| transpose | 1 × 3 | 373.1 | 154.2 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.6 | 1,484.6 | 2.43× faster |
| unique: return counts | 512 elements | 12,132.3 | 4,999.5 | 2.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 964.9 | 397.5 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,252.3 | 1,751.0 | 2.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,931.5 | 1,617.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,115.0 | 458.5 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 675.7 | 277.8 | 2.43× faster |
| integer operator.power | 1,024 elements, int64 | 2,385.6 | 980.4 | 2.43× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,817.4 | 746.6 | 2.43× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,085.6 | 2,909.9 | 2.43× faster |
| Array method: astype | 3 elements | 339.8 | 139.5 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 928.8 | 381.3 | 2.44× faster |
| allclose | 128 × 128, strided float64, broadcast column | 69,780.8 | 28,633.9 | 2.44× faster |
| atleast 2d | 1,024 elements | 468.9 | 192.4 | 2.44× faster |
| shape | 3 elements | 204.4 | 83.8 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,111.4 | 454.9 | 2.44× faster |
| integer pow | 1,024 elements, int64 | 2,381.6 | 974.7 | 2.44× faster |
| right shift | 3 elements | 376.1 | 153.7 | 2.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,686.1 | 1,914.4 | 2.45× faster |
| rint | 3 elements | 368.9 | 150.7 | 2.45× faster |
| tan | 3 elements | 348.6 | 142.2 | 2.45× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,092.8 | 445.4 | 2.45× faster |
| left shift | 3 elements | 380.6 | 155.1 | 2.45× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 566.6 | 230.8 | 2.45× faster |
| copysign | 1,024 elements | 1,334.1 | 542.4 | 2.46× faster |
| ceil | 3 elements | 344.9 | 140.2 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,092.9 | 444.0 | 2.46× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,277.3 | 3,768.0 | 2.46× faster |
| ptp | 1,024 elements | 2,452.4 | 995.9 | 2.46× faster |
| isscalar | 3 elements | 683.0 | 277.1 | 2.46× faster |
| operator.xor | 1,024 elements | 739.5 | 300.0 | 2.46× faster |
| Output reuse: left shift | 8 × 3, int64 | 648.4 | 263.0 | 2.47× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,101.9 | 446.4 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,048.8 | 1,234.6 | 2.47× faster |
| Output reuse: right shift | 8 × 3, int64 | 657.1 | 265.9 | 2.47× faster |
| isscalar | 1,024 elements | 684.8 | 277.1 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,122.1 | 453.7 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 371.9 | 150.0 | 2.48× faster |
| Arguments: bincount weights | 8 elements | 520.7 | 210.0 | 2.48× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 921.7 | 371.7 | 2.48× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,913.5 | 1,174.5 | 2.48× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 693.7 | 279.2 | 2.48× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,994.0 | 1,605.9 | 2.49× faster |
| where(condition): 2d | 512 × 2 | 5,492.2 | 2,208.2 | 2.49× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,162.2 | 1,673.0 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 841.5 | 338.1 | 2.49× faster |
| where(condition): 1d | 512 elements | 1,450.4 | 581.8 | 2.49× faster |
| Output reuse: floor | 8 × 3, float64 | 329.7 | 132.1 | 2.50× faster |
| integer power | 1,024 elements, int64 | 2,362.6 | 945.0 | 2.50× faster |
| interp.unordered | 3 elements | 822.1 | 328.6 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,901.1 | 1,558.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 848.2 | 338.6 | 2.51× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,298.6 | 4,509.7 | 2.51× faster |
| Output reuse: radians | 8 × 3, float64 | 340.9 | 135.8 | 2.51× faster |
| 3D vector component-wise division | pre-existing rows | 391.4 | 155.9 | 2.51× faster |
| Arguments: tobytes order | 8 × 3, float64 | 360.1 | 143.3 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 852.9 | 339.2 | 2.51× faster |
| isclose | 128 × 128, strided float64, broadcast column | 71,485.9 | 28,408.4 | 2.52× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 858.7 | 341.2 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,214.0 | 3,260.0 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 854.2 | 338.5 | 2.52× faster |
| diagonal | 32 × 32 | 608.3 | 240.9 | 2.53× faster |
| Array protocol: unpickle | 3 int64 elements | 2,880.5 | 1,140.0 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,146.0 | 453.5 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,107.3 | 438.1 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,172.4 | 1,648.7 | 2.53× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,335.0 | 922.4 | 2.53× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 924.4 | 365.1 | 2.53× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 818.1 | 323.1 | 2.53× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 907.5 | 358.1 | 2.53× faster |
| cos | 3 elements | 351.0 | 138.5 | 2.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.3 | 355.1 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 391.0 | 154.2 | 2.54× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 707.5 | 278.8 | 2.54× faster |
| diagonal | 1 × 3 | 607.3 | 239.3 | 2.54× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,143.4 | 450.4 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 891.5 | 350.9 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 775.6 | 305.0 | 2.54× faster |
| arccos | 3 elements | 345.1 | 135.7 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,111.1 | 436.6 | 2.54× faster |
| 2D vector component-wise division | pre-existing rows | 390.4 | 153.3 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,133.9 | 3,193.0 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,486.3 | 2,153.0 | 2.55× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,076.5 | 422.4 | 2.55× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 722.3 | 283.3 | 2.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,148.8 | 1,626.9 | 2.55× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 881.9 | 345.8 | 2.55× faster |
| matmul | 1,024 elements | 838.8 | 328.9 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,976.3 | 1,558.5 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,165.0 | 456.6 | 2.55× faster |
| fabs | 3 elements | 372.6 | 146.0 | 2.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 905.6 | 354.6 | 2.55× faster |
| Array method: copy | 1,024 elements | 459.2 | 179.7 | 2.56× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,863.1 | 1,902.4 | 2.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.7 | 450.0 | 2.56× faster |
| trunc | 3 elements | 380.7 | 148.8 | 2.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 909.4 | 355.4 | 2.56× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 189,152.7 | 73,888.4 | 2.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.1 | 466.4 | 2.56× faster |
| interp | 3 elements | 827.5 | 323.1 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,513.1 | 2,151.3 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 924.8 | 360.7 | 2.56× faster |
| frombuffer.offset | 3 elements | 484.8 | 189.0 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 898.5 | 350.1 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,940.5 | 1,534.0 | 2.57× faster |
| sin | 3 elements | 348.6 | 135.7 | 2.57× faster |
| logical or | 1,024 elements | 1,604.8 | 624.6 | 2.57× faster |
| integer operator.remainder | 3 elements, int64 | 411.2 | 160.0 | 2.57× faster |
| reshape | 3 elements | 664.6 | 258.5 | 2.57× faster |
| invert | 3 elements | 341.4 | 132.7 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 885.1 | 344.0 | 2.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,556.0 | 1,770.6 | 2.57× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 840.4 | 326.6 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 899.5 | 349.5 | 2.57× faster |
| frombuffer.offset | 1,024 elements | 496.3 | 192.8 | 2.57× faster |
| integer operator.add | 3 elements, int64 | 399.0 | 155.0 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 927.8 | 360.3 | 2.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,071.0 | 1,192.5 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,220.5 | 1,638.5 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 772.6 | 299.8 | 2.58× faster |
| bitwise invert | 3 elements | 343.3 | 133.2 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 774.4 | 300.1 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 920.3 | 356.6 | 2.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 914.4 | 354.2 | 2.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.7 | 461.6 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 775.7 | 300.4 | 2.58× faster |
| Output reuse: ceil | 8 × 3, float64 | 329.2 | 127.4 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 927.4 | 358.6 | 2.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,831.5 | 1,868.1 | 2.59× faster |
| bitwise not | 3 elements | 346.1 | 133.8 | 2.59× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,098.5 | 423.9 | 2.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,682.5 | 1,418.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,978.5 | 2,687.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 928.6 | 357.5 | 2.60× faster |
| operator.floordiv | 3 elements | 420.8 | 161.8 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,153.5 | 1,209.5 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 849.9 | 325.6 | 2.61× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,296.7 | 496.7 | 2.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,737.0 | 1,812.0 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 931.6 | 356.2 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 897.5 | 342.9 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 854.5 | 326.2 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,094.6 | 1,181.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,220.4 | 465.4 | 2.62× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 726.6 | 277.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,599.7 | 1,371.7 | 2.62× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,361.1 | 1,660.5 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 985.8 | 374.8 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,943.5 | 1,499.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,702.5 | 1,787.0 | 2.63× faster |
| integer negative | 3 elements, int64 | 345.8 | 131.4 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,126.9 | 428.0 | 2.63× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,083.5 | 411.4 | 2.63× faster |
| bincount | 3 elements | 387.1 | 146.9 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,213.0 | 459.9 | 2.64× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 195,051.7 | 73,950.3 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,138.0 | 1,947.3 | 2.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 704.5 | 266.8 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,179.5 | 1,203.5 | 2.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,027.5 | 2,656.5 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,134.5 | 428.6 | 2.65× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,163.9 | 438.6 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,156.0 | 1,942.5 | 2.65× faster |
| result type | 1,024 elements | 193.5 | 72.9 | 2.65× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,183.5 | 445.5 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,711.5 | 2,147.8 | 2.66× faster |
| Output reuse: vecdot | 8 × 3, float64 | 823.8 | 309.7 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 892.0 | 335.3 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,717.9 | 2,148.9 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.4 | 450.7 | 2.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,784.5 | 1,420.0 | 2.67× faster |
| unravel index | 3 elements | 818.2 | 306.6 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,172.7 | 439.2 | 2.67× faster |
| result type | 3 elements | 193.4 | 72.4 | 2.67× faster |
| count nonzero | 3 elements | 268.1 | 100.3 | 2.67× faster |
| fliplr | 1,024 elements | 358.0 | 133.2 | 2.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,155.9 | 430.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,152.6 | 428.7 | 2.69× faster |
| squeeze | 1 × 3 | 292.8 | 108.9 | 2.69× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 206,418.4 | 76,756.3 | 2.69× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 694.9 | 258.2 | 2.69× faster |
| logical not | 3 elements | 350.5 | 130.1 | 2.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 494.3 | 183.4 | 2.70× faster |
| flip | 3 elements | 415.9 | 154.3 | 2.70× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,154.5 | 428.3 | 2.70× faster |
| sign | 3 elements | 349.6 | 129.6 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 888.8 | 329.3 | 2.70× faster |
| flip | 1,024 elements | 416.1 | 154.0 | 2.70× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,018.6 | 376.8 | 2.70× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 200,712.5 | 74,101.7 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,287.8 | 1,580.5 | 2.71× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 880.4 | 324.5 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.0 | 147.8 | 2.71× faster |
| where(condition): 2d | 8 × 2 | 699.6 | 257.4 | 2.72× faster |
| linspace: dtype=float64 | 512 samples | 5,416.9 | 1,988.1 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 917.4 | 336.4 | 2.73× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,187.2 | 434.7 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 787.6 | 288.3 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,369.1 | 1,233.1 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 888.1 | 325.0 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 898.8 | 328.8 | 2.73× faster |
| minimum | 3 elements | 387.0 | 141.5 | 2.73× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,130.5 | 413.0 | 2.74× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,976.6 | 2,910.6 | 2.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,111.8 | 405.4 | 2.74× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,254.8 | 457.1 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,008.7 | 1,095.6 | 2.75× faster |
| integer absolute | 3 elements, int64 | 334.4 | 121.7 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 922.7 | 335.7 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,308.0 | 1,203.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 790.6 | 287.6 | 2.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.6 | 418.3 | 2.75× faster |
| maximum | 3 elements | 386.1 | 140.3 | 2.75× faster |
| integer abs | 3 elements, int64 | 334.2 | 121.4 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 898.4 | 326.2 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,196.4 | 433.5 | 2.76× faster |
| diff | 1,024 elements | 2,388.0 | 864.1 | 2.76× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 910.1 | 329.3 | 2.76× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,148.8 | 415.6 | 2.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 329.8 | 119.2 | 2.77× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 211,341.9 | 76,225.4 | 2.77× faster |
| Output reuse: logical not | 8 × 3, float64 | 341.9 | 123.2 | 2.78× faster |
| operator.right shift | 3 elements | 407.3 | 146.7 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,178.6 | 1,144.6 | 2.78× faster |
| nonzero | 3 elements | 537.7 | 193.6 | 2.78× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,723.5 | 16,436.7 | 2.78× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,153.1 | 414.1 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 914.0 | 328.1 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,349.8 | 1,560.7 | 2.79× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 910.1 | 326.5 | 2.79× faster |
| divmod | 3 elements | 962.2 | 344.3 | 2.79× faster |
| operator.left shift | 3 elements | 410.1 | 146.7 | 2.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,195.3 | 427.4 | 2.80× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,127.6 | 402.5 | 2.80× faster |
| fliplr | 3 elements | 357.8 | 127.4 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,148.3 | 408.8 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,379.5 | 1,201.5 | 2.81× faster |
| in-place floor divide | 3 elements | 896.0 | 318.5 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 927.4 | 328.4 | 2.82× faster |
| in-place bitwise and | 1,024 elements | 1,110.0 | 392.9 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 921.5 | 326.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,271.0 | 4,692.0 | 2.83× faster |
| integer true divide | 3 elements, int64 | 813.8 | 287.7 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,261.8 | 446.0 | 2.83× faster |
| round.decimals | 3 elements | 2,333.4 | 824.1 | 2.83× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 906.9 | 319.8 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,194.6 | 420.8 | 2.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,664.0 | 1,640.5 | 2.84× faster |
| positive | 3 elements | 339.5 | 119.4 | 2.84× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,093.4 | 1,086.5 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,313.2 | 1,514.9 | 2.85× faster |
| integer positive | 3 elements, int64 | 337.7 | 118.5 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 942.8 | 330.6 | 2.85× faster |
| around.decimals | 3 elements | 2,351.2 | 824.4 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,168.3 | 408.4 | 2.86× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,059.1 | 1,418.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,160.3 | 405.3 | 2.86× faster |
| sqrt | 3 elements | 331.9 | 115.9 | 2.86× faster |
| arange | 3 elements | 368.0 | 128.5 | 2.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.8 | 422.4 | 2.86× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 212,579.9 | 74,075.8 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,030.3 | 358.4 | 2.87× faster |
| Output reuse: sign | 8 × 3, float64 | 348.1 | 120.9 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,355.0 | 1,160.0 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,145.8 | 395.8 | 2.89× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,542.9 | 7,095.9 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,197.0 | 413.2 | 2.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,764.0 | 1,644.0 | 2.90× faster |
| Array protocol: pickle | 3 int64 elements | 4,206.0 | 1,444.6 | 2.91× faster |
| arange | 1,024 elements | 673.5 | 231.2 | 2.91× faster |
| dot | 1,024 elements | 673.6 | 231.2 | 2.91× faster |
| diag | 3 elements | 1,005.8 | 344.9 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,685.0 | 1,606.0 | 2.92× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,275.0 | 1,464.6 | 2.92× faster |
| column stack | 3 elements | 1,664.2 | 569.6 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,385.5 | 2,184.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,214.1 | 1,097.2 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,441.0 | 1,173.6 | 2.93× faster |
| in-place bitwise or | 1,024 elements | 1,165.5 | 397.5 | 2.93× faster |
| operator.matmul | 1,024 elements | 865.7 | 294.8 | 2.94× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,742.6 | 9,445.3 | 2.94× faster |
| sort | 3 elements, non-monotonic | 814.6 | 277.1 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,028.8 | 349.8 | 2.94× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,075.7 | 365.7 | 2.94× faster |
| integer maximum | 3 elements, int64 | 382.3 | 129.9 | 2.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 336.6 | 114.0 | 2.95× faster |
| integer minimum | 3 elements, int64 | 382.7 | 129.6 | 2.95× faster |
| integer operator.invert | 3 elements, int64 | 360.3 | 122.0 | 2.95× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 974.9 | 329.8 | 2.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,734.7 | 2,616.3 | 2.96× faster |
| absolute | 3 elements | 347.8 | 117.3 | 2.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,304.5 | 4,485.9 | 2.97× faster |
| Arguments: bincount weights | 512 elements | 1,044.2 | 351.7 | 2.97× faster |
| squared length | 128 values, stepped bool | 278.4 | 93.6 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,082.8 | 363.5 | 2.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,752.0 | 2,600.9 | 2.98× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,175.0 | 393.9 | 2.98× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,070.8 | 358.9 | 2.98× faster |
| abs | 3 elements | 347.5 | 116.4 | 2.99× faster |
| broadcast arrays | 1,024 elements | 1,075.4 | 360.1 | 2.99× faster |
| 3D vector absolute value | pre-existing rows | 348.3 | 116.5 | 2.99× faster |
| nonzero | 1,024 elements | 3,030.4 | 1,013.0 | 2.99× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,555.5 | 2,190.5 | 2.99× faster |
| integer operator.negative | 3 elements, int64 | 363.8 | 121.5 | 2.99× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,473.7 | 1,159.1 | 3.00× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,522.9 | 508.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,044.4 | 348.0 | 3.00× faster |
| vstack | 1,024 elements | 2,373.7 | 790.8 | 3.00× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,399.0 | 1,798.1 | 3.00× faster |
| random.rand | 3 elements | 527.3 | 175.5 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,504.2 | 1,166.0 | 3.01× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,150.7 | 2,377.9 | 3.01× faster |
| Arguments: take clip | 512 × 3, float64 | 2,541.2 | 844.2 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,075.1 | 356.9 | 3.01× faster |
| 2D vector absolute value | pre-existing rows | 345.6 | 114.7 | 3.01× faster |
| integer divide | 3 elements, int64 | 866.6 | 287.4 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,149.1 | 381.0 | 3.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.1 | 1,167.0 | 3.02× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,436.9 | 1,467.7 | 3.02× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,499.0 | 1,156.5 | 3.03× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 360.1 | 119.0 | 3.03× faster |
| logical xor | 3 elements | 377.7 | 124.7 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,063.0 | 1,341.0 | 3.03× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,181.1 | 389.8 | 3.03× faster |
| linspace: dtype=bool | 512 samples | 6,120.4 | 2,018.0 | 3.03× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,558.0 | 1,502.0 | 3.03× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,094.5 | 360.3 | 3.04× faster |
| negative | 3 elements | 350.6 | 115.4 | 3.04× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,792.3 | 589.9 | 3.04× faster |
| broadcast arrays | 3 elements | 1,089.2 | 358.0 | 3.04× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,103.2 | 1,348.1 | 3.04× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 893.1 | 293.3 | 3.05× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,072.6 | 352.2 | 3.05× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 4,253.1 | 1,395.9 | 3.05× faster |
| linspace: endpoint=False | 512 samples | 4,754.1 | 1,558.7 | 3.05× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,250.0 | 1,392.8 | 3.05× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,811.5 | 1,573.9 | 3.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,164.0 | 380.6 | 3.06× faster |
| count nonzero | 128 values, packed bool | 245.9 | 80.4 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,931.6 | 1,285.1 | 3.06× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 476.4 | 155.7 | 3.06× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,059.0 | 344.8 | 3.07× faster |
| integer operator.true divide | 3 elements, int64 | 835.3 | 271.8 | 3.07× faster |
| isneginf | 1,024 elements | 1,725.7 | 561.1 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,078.5 | 1,326.0 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,058.6 | 343.5 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,063.5 | 345.0 | 3.08× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 717.5 | 232.3 | 3.09× faster |
| squared length | 128 values, packed bool | 245.0 | 79.1 | 3.10× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,648.2 | 7,633.1 | 3.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,139.5 | 367.7 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,132.1 | 1,008.9 | 3.10× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,572.1 | 2,438.9 | 3.10× faster |
| bool | scalar 1,024 | 259.0 | 83.3 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,106.0 | 1,642.0 | 3.11× faster |
| nanmin | 1,024 elements, finite/NaN | 2,810.3 | 903.5 | 3.11× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,082.5 | 348.0 | 3.11× faster |
| Output reuse: hypot | 8 × 3, float64 | 762.8 | 245.2 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,096.1 | 352.2 | 3.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,480.0 | 1,437.5 | 3.12× faster |
| flatnonzero | 1,024 elements | 3,454.1 | 1,106.9 | 3.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 476.2 | 152.6 | 3.12× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,795.6 | 573.6 | 3.13× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,174.5 | 375.1 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,603.5 | 3,699.5 | 3.14× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,905.1 | 14,314.0 | 3.14× faster |
| bool | scalar 3 | 259.3 | 82.6 | 3.14× faster |
| copy | 3 elements | 437.7 | 139.4 | 3.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,641.2 | 1,159.2 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,416.5 | 3,952.5 | 3.14× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,029.5 | 327.6 | 3.14× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,031.4 | 327.7 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,593.5 | 3,682.5 | 3.15× faster |
| ix  | 1,024 elements | 1,926.0 | 611.6 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,329.1 | 3,597.1 | 3.15× faster |
| integer operator.absolute | 3 elements, int64 | 355.2 | 112.7 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,169.4 | 370.6 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,116.0 | 352.2 | 3.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 625.5 | 197.2 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,151.1 | 362.9 | 3.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,626.8 | 1,143.3 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,139.2 | 358.9 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 11,164.6 | 3,514.9 | 3.18× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,116.4 | 351.3 | 3.18× faster |
| distance | 1,024 elements | 2,417.5 | 760.2 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,138.0 | 1,615.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,717.0 | 1,481.0 | 3.19× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,654.9 | 1,146.1 | 3.19× faster |
| Array protocol: contains | 1,024 int64 elements | 1,831.3 | 574.2 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,255.0 | 3,527.5 | 3.19× faster |
| integer positive | 1,024 elements, int64 | 600.8 | 187.5 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,151.5 | 1,295.0 | 3.21× faster |
| eye | 2 × 2 | 1,039.2 | 323.9 | 3.21× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,112.5 | 346.6 | 3.21× faster |
| integer less equal | 3 elements, int64 | 371.1 | 115.6 | 3.21× faster |
| integer greater equal | 3 elements, int64 | 370.2 | 115.3 | 3.21× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,465.3 | 2,945.0 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,454.5 | 3,874.0 | 3.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,469.0 | 1,075.7 | 3.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,109.4 | 343.7 | 3.23× faster |
| integer not equal | 3 elements, int64 | 369.3 | 114.4 | 3.23× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,856.0 | 574.7 | 3.23× faster |
| diff | 3 elements | 1,736.0 | 537.5 | 3.23× faster |
| ix  | 3 elements | 1,922.6 | 594.7 | 3.23× faster |
| logical or | 3 elements | 380.6 | 117.7 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,517.0 | 3,870.5 | 3.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.2 | 1,075.3 | 3.24× faster |
| squared length | 1,024 elements | 749.3 | 231.5 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,769.5 | 3,943.0 | 3.24× faster |
| Output reuse: isnan | 8 × 3, float64 | 335.3 | 103.5 | 3.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,122.3 | 346.3 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,709.0 | 3,610.5 | 3.24× faster |
| integer less | 3 elements, int64 | 370.9 | 114.3 | 3.24× faster |
| inner | 1,024 elements | 926.7 | 285.2 | 3.25× faster |
| integer pow | 3 elements, int64 | 368.8 | 113.3 | 3.26× faster |
| cumsum | 1,024 elements | 3,861.0 | 1,185.8 | 3.26× faster |
| integer equal | 3 elements, int64 | 369.6 | 113.3 | 3.26× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,201.0 | 366.7 | 3.28× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,791.5 | 545.7 | 3.28× faster |
| outer | 1,024 elements | 12,199.0 | 3,711.1 | 3.29× faster |
| diag | 32 elements | 1,453.2 | 441.9 | 3.29× faster |
| isposinf | 1,024 elements | 2,228.1 | 677.1 | 3.29× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 41,018.9 | 12,462.6 | 3.29× faster |
| integer operator.positive | 3 elements, int64 | 358.8 | 109.0 | 3.29× faster |
| 2D vector unary plus | pre-existing rows | 360.3 | 109.4 | 3.29× faster |
| equal | 3 elements | 383.9 | 116.5 | 3.30× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,174.1 | 962.8 | 3.30× faster |
| integer greater | 3 elements, int64 | 372.3 | 112.9 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,718.0 | 1,429.5 | 3.30× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,131.9 | 342.7 | 3.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,115.7 | 337.7 | 3.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,111.0 | 336.2 | 3.30× faster |
| Output reuse: isinf | 8 × 3, float64 | 337.0 | 101.9 | 3.31× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,966.3 | 7,847.2 | 3.31× faster |
| bitwise xor | 3 elements | 373.4 | 112.7 | 3.31× faster |
| full like | 1,024 elements | 1,147.1 | 346.2 | 3.31× faster |
| 3D vector unary plus | pre-existing rows | 361.3 | 108.9 | 3.32× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,637.0 | 1,397.6 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,131.6 | 1,245.1 | 3.32× faster |
| greater equal | 3 elements | 384.6 | 115.9 | 3.32× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,555.0 | 4,684.6 | 3.32× faster |
| not equal | 3 elements | 382.8 | 115.2 | 3.32× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,174.5 | 4,861.0 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,160.5 | 949.5 | 3.33× faster |
| Output reuse: negative | 8 × 3, float64 | 332.2 | 99.8 | 3.33× faster |
| Output reuse: signbit | 8 × 3, float64 | 321.9 | 96.7 | 3.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,515.4 | 7,662.4 | 3.33× faster |
| Output reuse: invert | 8 × 3, int64 | 319.5 | 95.9 | 3.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,120.1 | 336.0 | 3.33× faster |
| less | 3 elements | 384.1 | 115.2 | 3.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,176.1 | 1,250.4 | 3.34× faster |
| full | 1,024 elements | 1,004.4 | 300.7 | 3.34× faster |
| remainder | 3 elements | 392.9 | 117.5 | 3.34× faster |
| less equal | 3 elements | 383.7 | 114.7 | 3.35× faster |
| mod | 3 elements | 393.5 | 117.6 | 3.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,615.3 | 7,653.1 | 3.35× faster |
| flatnonzero | 3 elements | 923.2 | 275.5 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,886.6 | 1,159.6 | 3.35× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 15,128.9 | 4,512.6 | 3.35× faster |
| Arguments: searchsorted right | 512 elements | 995.0 | 296.3 | 3.36× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 307.3 | 91.5 | 3.36× faster |
| Arguments: take clip | 8 × 3, float64 | 1,001.9 | 298.2 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,119.5 | 3,605.5 | 3.36× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,312.0 | 7,819.8 | 3.36× faster |
| in-place power | 3 elements | 468.0 | 139.0 | 3.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,911.6 | 1,158.8 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,057.5 | 3,275.1 | 3.38× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 918.4 | 272.0 | 3.38× faster |
| copy | 1,024 elements | 688.6 | 203.7 | 3.38× faster |
| integer operator.positive | 1,024 elements, int64 | 605.1 | 178.9 | 3.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,925.2 | 1,159.9 | 3.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,949.1 | 575.9 | 3.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 309.6 | 91.4 | 3.39× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 304.6 | 89.9 | 3.39× faster |
| rollaxis | 16 × 64 | 618.8 | 182.6 | 3.39× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,121.9 | 626.1 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,253.5 | 3,318.5 | 3.39× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 29,518.7 | 8,698.2 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,089.6 | 3,562.0 | 3.39× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,884.8 | 1,733.5 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,048.1 | 3,549.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,487.5 | 3,382.0 | 3.40× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 303.0 | 89.2 | 3.40× faster |
| Output reuse: abs | 8 × 3, float64 | 331.9 | 97.6 | 3.40× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,541.1 | 452.7 | 3.40× faster |
| integer multiply | 3 elements, int64 | 367.2 | 107.7 | 3.41× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 304.7 | 89.2 | 3.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,553.9 | 454.8 | 3.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,817.4 | 1,115.2 | 3.42× faster |
| bitwise and | 3 elements | 377.2 | 110.1 | 3.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,225.9 | 1,233.0 | 3.43× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 297.3 | 86.5 | 3.44× faster |
| in-place bitwise xor | 1,024 elements | 1,135.0 | 330.0 | 3.44× faster |
| vstack | 3 elements | 1,760.9 | 511.9 | 3.44× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,457.0 | 714.1 | 3.44× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,273.3 | 369.7 | 3.44× faster |
| bitwise or | 3 elements | 376.8 | 109.4 | 3.44× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,259.6 | 4,714.5 | 3.45× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,387.4 | 402.0 | 3.45× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,577.9 | 456.9 | 3.45× faster |
| greater | 3 elements | 393.8 | 113.9 | 3.46× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 524.7 | 151.7 | 3.46× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,027.1 | 296.9 | 3.46× faster |
| integer power | 3 elements, int64 | 392.5 | 113.3 | 3.46× faster |
| Output reuse: positive | 8 × 3, float64 | 329.9 | 95.2 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,162.4 | 3,507.4 | 3.47× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,000.9 | 288.4 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,394.5 | 3,856.0 | 3.47× faster |
| amin | 1,024 elements | 1,498.2 | 430.9 | 3.48× faster |
| 3D vector negation | pre-existing rows | 370.1 | 106.4 | 3.48× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,739.0 | 14,008.1 | 3.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,717.0 | 3,935.0 | 3.49× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 4,018.3 | 1,152.2 | 3.49× faster |
| 2D vector negation | pre-existing rows | 369.4 | 105.8 | 3.49× faster |
| integer subtract | 3 elements, int64 | 376.4 | 107.6 | 3.50× faster |
| rollaxis | 1 × 3 | 619.9 | 177.1 | 3.50× faster |
| amax | 1,024 elements | 1,508.0 | 430.6 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,369.5 | 3,240.0 | 3.51× faster |
| Array method: prod | 3 elements | 659.0 | 187.7 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,751.0 | 3,913.0 | 3.51× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,723.4 | 1,059.0 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,713.5 | 3,044.6 | 3.52× faster |
| Array method: max | 3 elements | 524.0 | 148.8 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,282.0 | 3,201.5 | 3.52× faster |
| hstack | 1,024 elements | 1,896.7 | 538.2 | 3.52× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,741.0 | 4,460.0 | 3.53× faster |
| trace | 32 × 32 | 1,033.6 | 292.1 | 3.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,678.5 | 3,860.4 | 3.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,427.0 | 1,812.5 | 3.55× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,962.5 | 1,115.9 | 3.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,414.0 | 1,804.0 | 3.56× faster |
| linspace: retstep=True | 512 samples | 5,214.7 | 1,465.6 | 3.56× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 699.0 | 196.4 | 3.56× faster |
| eye | 32 × 32 | 1,505.7 | 422.7 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,104.5 | 3,114.5 | 3.57× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,838.9 | 1,073.2 | 3.58× faster |
| Array method: sum | 1,024 elements | 771.7 | 215.7 | 3.58× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,547.9 | 2,106.7 | 3.58× faster |
| cross | 1,024 × 3 | 23,259.2 | 6,469.0 | 3.60× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,970.3 | 547.4 | 3.60× faster |
| Output reuse: fabs | 8 × 3, float64 | 346.8 | 96.2 | 3.60× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 198,534.5 | 54,772.5 | 3.62× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,208.5 | 8,609.8 | 3.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,117.3 | 1,134.3 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,595.4 | 1,266.0 | 3.63× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 39,772.6 | 10,945.9 | 3.63× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,002.3 | 550.7 | 3.64× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,093.9 | 298.1 | 3.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,369.5 | 372.5 | 3.68× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,141.4 | 852.4 | 3.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,346.1 | 1,175.4 | 3.70× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 538.0 | 145.4 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,164.0 | 3,557.0 | 3.70× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,586.4 | 968.9 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,112.0 | 3,531.5 | 3.71× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,762.5 | 1,550.7 | 3.72× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,207.0 | 324.8 | 3.72× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 201,085.6 | 54,059.0 | 3.72× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,355.5 | 1,170.0 | 3.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,883.5 | 3,457.9 | 3.73× faster |
| stack | 1,024 elements | 2,601.0 | 697.3 | 3.73× faster |
| array equal | 3 elements | 1,246.5 | 334.1 | 3.73× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 966.4 | 259.0 | 3.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,986.5 | 3,479.0 | 3.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,358.3 | 1,167.5 | 3.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,112.4 | 297.3 | 3.74× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,554.3 | 949.9 | 3.74× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,607.9 | 1,496.9 | 3.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,379.5 | 1,168.8 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,389.6 | 1,170.7 | 3.75× faster |
| Array protocol: iter | 1,024 int64 elements | 29,124.4 | 7,758.4 | 3.75× faster |
| Array method: any | 3 elements | 1,132.3 | 301.4 | 3.76× faster |
| integer operator.less | 3 elements, int64 | 399.0 | 106.0 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,398.3 | 1,168.4 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,781.0 | 1,270.0 | 3.76× faster |
| integer operator.greater | 3 elements, int64 | 398.7 | 105.9 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,110.5 | 1,356.5 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,165.0 | 1,370.5 | 3.77× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,419.0 | 376.3 | 3.77× faster |
| integer operator.greater equal | 3 elements, int64 | 399.5 | 105.9 | 3.77× faster |
| Output reuse: fmin | 8 × 3, float64 | 573.0 | 151.7 | 3.78× faster |
| integer operator.less equal | 3 elements, int64 | 399.6 | 105.7 | 3.78× faster |
| array equiv | 3 elements | 1,531.4 | 405.0 | 3.78× faster |
| integer operator.equal | 3 elements, int64 | 400.5 | 105.9 | 3.78× faster |
| Array protocol: iter | 3 int64 elements | 573.0 | 151.5 | 3.78× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,153.4 | 1,097.5 | 3.78× faster |
| integer operator.not equal | 3 elements, int64 | 399.4 | 105.4 | 3.79× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,641.0 | 956.7 | 3.81× faster |
| intp | scalar 3 | 314.8 | 82.7 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 810.9 | 213.0 | 3.81× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,701.4 | 1,497.0 | 3.81× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,546.0 | 405.0 | 3.82× faster |
| Output reuse: fmax | 8 × 3, float64 | 578.2 | 151.2 | 3.82× faster |
| trace | 1 × 3 | 1,046.0 | 273.3 | 3.83× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,551.8 | 3,539.8 | 3.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,302.5 | 340.0 | 3.83× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,206.5 | 314.9 | 3.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,170.3 | 1,087.8 | 3.83× faster |
| argwhere | 1,024 elements | 5,299.9 | 1,380.1 | 3.84× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,955.2 | 5,192.5 | 3.84× faster |
| int64 | scalar 3 | 313.0 | 81.3 | 3.85× faster |
| intp | scalar 1,024 | 317.5 | 82.3 | 3.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,707.7 | 959.1 | 3.87× faster |
| int64 | scalar 1,024 | 315.9 | 81.7 | 3.87× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,162.5 | 816.9 | 3.87× faster |
| Array method: min | 3 elements | 580.1 | 149.7 | 3.88× faster |
| Output reuse: sum | 512 × 3, float64 | 8,868.4 | 2,281.3 | 3.89× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,515.2 | 1,675.0 | 3.89× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,550.8 | 8,856.6 | 3.90× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,262.9 | 323.1 | 3.91× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 590.1 | 150.9 | 3.91× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,161.5 | 297.0 | 3.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,271.0 | 580.0 | 3.92× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,423.9 | 363.1 | 3.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,285.8 | 1,092.2 | 3.92× faster |
| ravel multi index | 3 elements | 1,022.2 | 259.8 | 3.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,687.0 | 1,445.0 | 3.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,577.5 | 3,185.9 | 3.95× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,774.5 | 1,459.6 | 3.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,852.0 | 1,474.5 | 3.97× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 632,858.5 | 159,298.6 | 3.97× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,827.6 | 963.1 | 3.97× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,924.9 | 1,238.8 | 3.98× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,432.7 | 863.2 | 3.98× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,097.8 | 775.4 | 4.00× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 845.2 | 211.4 | 4.00× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,741.8 | 1,685.4 | 4.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,213.7 | 803.1 | 4.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,340.8 | 1,084.5 | 4.00× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,613.6 | 900.3 | 4.01× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,301.5 | 3,310.7 | 4.02× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,964.0 | 986.5 | 4.02× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,232.4 | 2,046.2 | 4.02× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,879.5 | 963.0 | 4.03× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,533.0 | 380.0 | 4.03× faster |
| integer operator.multiply | 3 elements, int64 | 399.2 | 98.9 | 4.04× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,217.0 | 548.5 | 4.04× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,104.6 | 520.6 | 4.04× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 842.7 | 208.3 | 4.05× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 2,903.4 | 717.1 | 4.05× faster |
| rad2deg | 1,024 elements | 1,740.1 | 428.8 | 4.06× faster |
| Output reuse: argmax | 8 × 3, float64 | 843.6 | 207.6 | 4.06× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 825.0 | 202.5 | 4.07× faster |
| degrees | 1,024 elements | 1,747.2 | 428.4 | 4.08× faster |
| Output reuse: remainder | 512 × 3, float64 | 11,999.2 | 2,940.0 | 4.08× faster |
| 2D vector addition | indexed row, tuple as left operand | 860.8 | 210.7 | 4.09× faster |
| Output reuse: argmin | 8 × 3, float64 | 845.2 | 206.8 | 4.09× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,878.4 | 947.3 | 4.09× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,451.1 | 597.0 | 4.11× faster |
| operator.xor | 3 elements | 409.3 | 99.6 | 4.11× faster |
| full like | 3 elements | 856.1 | 208.3 | 4.11× faster |
| Output reuse: copysign | 8 × 3, float64 | 555.7 | 135.0 | 4.12× faster |
| integer operator.bitwise and | 3 elements, int64 | 404.2 | 98.1 | 4.12× faster |
| integer operator.subtract | 3 elements, int64 | 406.0 | 98.4 | 4.13× faster |
| Arguments: fromiter count | 512 Python integers | 10,338.4 | 2,503.2 | 4.13× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,629.4 | 877.1 | 4.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,177.2 | 1,008.3 | 4.14× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,615.2 | 389.3 | 4.15× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 2,941.1 | 708.3 | 4.15× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,578.9 | 2,304.8 | 4.16× faster |
| identity | 2 × 2 | 1,454.6 | 349.9 | 4.16× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,610.0 | 387.0 | 4.16× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 859.8 | 206.6 | 4.16× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,151.3 | 1,236.3 | 4.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 966.3 | 231.9 | 4.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,142.3 | 993.6 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,181.0 | 522.9 | 4.17× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,665.9 | 399.2 | 4.17× faster |
| integer operator.bitwise or | 3 elements, int64 | 408.5 | 97.8 | 4.18× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 883.1 | 211.3 | 4.18× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 968.4 | 231.6 | 4.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,160.7 | 993.1 | 4.19× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,296.0 | 548.0 | 4.19× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,944.3 | 940.7 | 4.19× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 867.8 | 206.9 | 4.19× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,425.0 | 577.5 | 4.20× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,376.3 | 565.2 | 4.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,378.0 | 565.5 | 4.21× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 884.0 | 210.2 | 4.21× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,358.0 | 559.6 | 4.21× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,169.0 | 513.6 | 4.22× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 898.8 | 212.7 | 4.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,469.5 | 584.1 | 4.23× faster |
| full | 3 elements | 695.9 | 164.4 | 4.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,378.0 | 561.5 | 4.24× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,279.9 | 537.8 | 4.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,625.3 | 1,090.8 | 4.24× faster |
| Arguments: searchsorted right | 8 elements | 944.3 | 222.3 | 4.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,784.6 | 890.9 | 4.25× faster |
| 3D vector addition | indexed row, tuple as left operand | 902.0 | 212.3 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,409.5 | 566.5 | 4.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,675.6 | 1,097.2 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,350.5 | 551.5 | 4.26× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 988.0 | 231.7 | 4.26× faster |
| Arguments: index range | 512 × 3, float64 | 26,759.5 | 6,267.0 | 4.27× faster |
| identity | 32 × 32 | 1,973.3 | 461.8 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,423.0 | 566.5 | 4.28× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,188.7 | 277.5 | 4.28× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,184.5 | 276.2 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,372.0 | 553.0 | 4.29× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 911.4 | 212.3 | 4.29× faster |
| ones | 1,024 elements | 1,100.2 | 256.0 | 4.30× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 523.5 | 4.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,366.4 | 550.5 | 4.30× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 996.6 | 231.8 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,549.7 | 1,522.8 | 4.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,098.2 | 255.2 | 4.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,563.0 | 595.5 | 4.30× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,986.2 | 461.4 | 4.30× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 874.8 | 203.1 | 4.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,428.8 | 1,259.8 | 4.31× faster |
| repeat | 3 elements | 832.3 | 193.1 | 4.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 897.9 | 208.3 | 4.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,662.0 | 848.0 | 4.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,963.8 | 686.3 | 4.32× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,105.1 | 255.8 | 4.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,192.7 | 276.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,442.5 | 565.0 | 4.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,339.0 | 541.0 | 4.32× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,364.0 | 546.6 | 4.32× faster |
| fromiter | 1,024 elements | 20,006.2 | 4,619.5 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,297.5 | 530.4 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,415.5 | 556.9 | 4.34× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,540.0 | 585.6 | 4.34× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,140.5 | 493.0 | 4.34× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,180.3 | 732.4 | 4.34× faster |
| interp | 1,024 elements | 7,346.4 | 1,689.7 | 4.35× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,971.8 | 683.4 | 4.35× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 893.3 | 205.4 | 4.35× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 996.4 | 228.9 | 4.35× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,398.5 | 551.0 | 4.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,299.4 | 527.5 | 4.36× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,230.6 | 740.6 | 4.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,197.9 | 274.5 | 4.36× faster |
| 2D vector addition | indexed row, tuple as right operand | 898.9 | 205.8 | 4.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,284.5 | 523.0 | 4.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,616.5 | 1,285.0 | 4.37× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 991.2 | 226.4 | 4.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,422.4 | 1,238.3 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,425.5 | 553.0 | 4.39× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,012.0 | 458.5 | 4.39× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 912.4 | 207.9 | 4.39× faster |
| 3D vector addition | indexed row, tuple as right operand | 909.0 | 207.1 | 4.39× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 872.1 | 198.5 | 4.39× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,343.7 | 760.9 | 4.39× faster |
| positive | 1,024 elements | 810.1 | 184.2 | 4.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,382.5 | 541.5 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 997.3 | 226.6 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,008.3 | 229.0 | 4.40× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 786.5 | 178.4 | 4.41× faster |
| moveaxis | 16 × 64 | 2,082.2 | 471.9 | 4.41× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,022.2 | 457.2 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,403.5 | 543.0 | 4.43× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,209.3 | 498.8 | 4.43× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,184.6 | 718.7 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,581.5 | 1,256.5 | 4.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,991.9 | 673.5 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,538.4 | 571.0 | 4.45× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,597.5 | 584.0 | 4.45× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,337.5 | 525.5 | 4.45× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,416.0 | 543.0 | 4.45× faster |
| moveaxis | 1 × 3 | 2,098.0 | 471.1 | 4.45× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,646.5 | 594.0 | 4.46× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,087.5 | 468.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,475.9 | 1,226.5 | 4.46× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,871.0 | 643.0 | 4.47× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,655.6 | 2,159.2 | 4.47× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,743.3 | 389.6 | 4.47× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,515.5 | 561.5 | 4.48× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 195,381.5 | 43,577.4 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,716.5 | 1,274.6 | 4.48× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,512.1 | 560.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,454.0 | 547.0 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 990.0 | 220.5 | 4.49× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,604.5 | 580.0 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,002.6 | 222.8 | 4.50× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 967.5 | 214.6 | 4.51× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,164.0 | 479.0 | 4.52× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,490.5 | 14,492.9 | 4.52× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,223.4 | 490.5 | 4.53× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,374.5 | 523.5 | 4.54× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,563.5 | 565.0 | 4.54× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,694.5 | 593.0 | 4.54× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,302.5 | 506.1 | 4.55× faster |
| meshgrid | two 32-element vectors | 11,717.5 | 2,574.6 | 4.55× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 195,784.0 | 43,010.2 | 4.55× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,469.5 | 542.0 | 4.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,495.0 | 547.5 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,421.0 | 1,189.5 | 4.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,858.2 | 5,669.6 | 4.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,960.0 | 648.4 | 4.57× faster |
| Output reuse: positive | 512 × 3, float64 | 955.6 | 208.9 | 4.57× faster |
| matmul | 3 elements | 731.8 | 159.9 | 4.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,347.0 | 512.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,519.5 | 1,205.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,021.3 | 222.8 | 4.58× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,797.0 | 828.2 | 4.58× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,071.9 | 233.8 | 4.58× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,070.3 | 233.3 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,381.5 | 1,172.9 | 4.59× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,435.5 | 529.5 | 4.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,362.0 | 512.5 | 4.61× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,455.5 | 532.5 | 4.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,731.0 | 6,220.9 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,292.5 | 1,145.5 | 4.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,812.9 | 607.5 | 4.63× faster |
| Output reuse: stack | 8 × 3, float64 | 2,171.1 | 468.6 | 4.63× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,329.5 | 502.5 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,524.5 | 1,191.5 | 4.64× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,348.3 | 2,015.6 | 4.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,848.5 | 6,218.6 | 4.64× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,564.5 | 552.5 | 4.64× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,375.5 | 511.5 | 4.64× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,429.0 | 522.5 | 4.65× faster |
| broadcast shapes | 3 elements | 1,146.3 | 246.5 | 4.65× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,373.4 | 295.0 | 4.66× faster |
| Array method: any | 1,024 elements | 1,434.3 | 307.9 | 4.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,795.5 | 1,244.0 | 4.66× faster |
| ones like | 1,024 elements | 1,375.0 | 294.9 | 4.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,586.0 | 554.5 | 4.66× faster |
| Output reuse: less equal | 8 × 3, float64 | 549.5 | 117.6 | 4.67× faster |
| Output reuse: not equal | 8 × 3, float64 | 559.7 | 119.7 | 4.68× faster |
| Output reuse: less | 8 × 3, float64 | 556.1 | 118.8 | 4.68× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 197,577.3 | 42,161.9 | 4.69× faster |
| Output reuse: greater | 8 × 3, float64 | 549.7 | 117.3 | 4.69× faster |
| interp.unordered | 1,024 elements | 61,283.1 | 13,075.2 | 4.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,102.5 | 1,088.6 | 4.69× faster |
| Output reuse: equal | 8 × 3, float64 | 550.8 | 117.5 | 4.69× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 197,619.0 | 42,104.1 | 4.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,138.8 | 1,094.2 | 4.70× faster |
| Output reuse: mean | 512 × 3, float64 | 11,331.4 | 2,409.8 | 4.70× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.7 | 1,116.2 | 4.70× faster |
| repeat | 1,024 elements | 2,817.4 | 598.6 | 4.71× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 202,042.5 | 42,894.3 | 4.71× faster |
| vecdot | 3 elements | 734.5 | 155.7 | 4.72× faster |
| random.randint | 1,024 elements | 11,393.6 | 2,411.9 | 4.72× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,498.5 | 528.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,386.0 | 1,138.0 | 4.73× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,557.2 | 749.9 | 4.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,425.5 | 1,142.4 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,830.0 | 1,015.5 | 4.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,342.0 | 492.0 | 4.76× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,291.5 | 480.5 | 4.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,046.0 | 847.0 | 4.78× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,449.4 | 512.5 | 4.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 965.0 | 201.8 | 4.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,351.0 | 491.4 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,298.5 | 480.0 | 4.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,448.5 | 511.0 | 4.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,542.0 | 527.5 | 4.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,183.0 | 452.6 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.5 | 580.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,669.5 | 1,174.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,422.5 | 501.5 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,536.5 | 1,146.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,289.0 | 473.7 | 4.83× faster |
| broadcast shapes | 1,024 elements | 1,191.8 | 246.6 | 4.83× faster |
| Output reuse: greater equal | 8 × 3, float64 | 553.6 | 114.5 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,427.5 | 502.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,767.0 | 572.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,604.5 | 951.5 | 4.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,915.9 | 1,221.6 | 4.84× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,511.0 | 517.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,392.0 | 492.0 | 4.86× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,881.5 | 793.8 | 4.89× faster |
| 2D vector subtraction | existing row, tuple as left operand | 678.4 | 138.7 | 4.89× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 179,374.1 | 36,635.3 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 680.6 | 139.0 | 4.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,704.0 | 1,164.4 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,037.5 | 415.5 | 4.90× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,419.0 | 493.0 | 4.91× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,363.1 | 481.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,658.0 | 539.5 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 695.5 | 141.1 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,618.5 | 1,139.5 | 4.93× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 43,167.0 | 8,753.8 | 4.93× faster |
| 2D vector addition | existing row, tuple as left operand | 680.4 | 137.8 | 4.94× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,430.0 | 492.0 | 4.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,217.4 | 853.5 | 4.94× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,866.0 | 580.0 | 4.94× faster |
| array | 1,024 elements | 30,209.8 | 6,111.5 | 4.94× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,476.0 | 500.5 | 4.95× faster |
| zeros like: dtype=bool | 8 elements | 1,120.9 | 226.4 | 4.95× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,416.5 | 488.0 | 4.95× faster |
| 2D vector subtraction | existing row, tuple as right operand | 672.5 | 135.7 | 4.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,076.1 | 1,024.0 | 4.96× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,044.9 | 412.5 | 4.96× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,462.1 | 496.0 | 4.96× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,437.4 | 490.5 | 4.97× faster |
| where | 3 elements | 835.6 | 168.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,604.9 | 1,125.0 | 4.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,503.0 | 501.5 | 4.99× faster |
| broadcast to | 3 elements | 2,105.2 | 421.6 | 4.99× faster |
| fabs | 1,024 elements | 1,810.8 | 362.2 | 5.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 681.7 | 136.3 | 5.00× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,473.2 | 36,065.7 | 5.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,484.8 | 1,095.4 | 5.01× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,560.2 | 710.8 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,439.5 | 487.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,423.5 | 483.0 | 5.02× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,322.0 | 461.5 | 5.03× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,155.5 | 229.6 | 5.03× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,331.4 | 463.0 | 5.04× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,315.5 | 459.5 | 5.04× faster |
| 2D vector addition | existing row, tuple as right operand | 680.7 | 135.0 | 5.04× faster |
| Arguments: index range | 8 × 3, float64 | 1,998.3 | 396.1 | 5.04× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 667.3 | 132.1 | 5.05× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,342.0 | 463.6 | 5.05× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,477.0 | 490.0 | 5.06× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,282.5 | 451.5 | 5.06× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,518.5 | 498.0 | 5.06× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,027.4 | 992.8 | 5.06× faster |
| outer | 3 elements | 1,729.3 | 341.4 | 5.07× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,953.5 | 583.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,332.0 | 459.5 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,437.0 | 479.5 | 5.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,531.5 | 498.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,392.6 | 470.5 | 5.09× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,548.4 | 501.0 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,924.5 | 967.0 | 5.09× faster |
| linalg.det | 32 × 32 | 9,828.9 | 1,928.1 | 5.10× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,669.5 | 523.6 | 5.10× faster |
| broadcast to | 1,024 elements | 2,094.9 | 410.1 | 5.11× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,417.6 | 472.6 | 5.12× faster |
| 3D vector addition | existing row, tuple as left operand | 713.9 | 139.4 | 5.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,523.0 | 492.4 | 5.12× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,735.6 | 12,366.0 | 5.15× faster |
| determinant | 32 × 32 | 9,922.7 | 1,922.0 | 5.16× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,441.1 | 14,186.4 | 5.18× faster |
| stack | 3 elements | 1,865.7 | 360.1 | 5.18× faster |
| indices | 32 × 32 | 3,313.7 | 639.5 | 5.18× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,779.5 | 535.5 | 5.19× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,620.5 | 5,314.1 | 5.20× faster |
| 3D vector subtraction | existing row, tuple as right operand | 712.2 | 137.0 | 5.20× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,473.9 | 667.0 | 5.21× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,603.1 | 2,227.8 | 5.21× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,549.5 | 489.5 | 5.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,219.5 | 425.5 | 5.22× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,823.0 | 4,747.0 | 5.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 719.5 | 137.4 | 5.24× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,882.0 | 930.0 | 5.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,450.9 | 466.5 | 5.25× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,370.3 | 1,402.4 | 5.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,305.2 | 1,008.5 | 5.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,430.1 | 1,222.1 | 5.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,222.8 | 422.1 | 5.27× faster |
| take | 3 elements | 893.9 | 169.7 | 5.27× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,489.5 | 472.5 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,599.4 | 493.0 | 5.27× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,340.0 | 443.5 | 5.28× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,224.3 | 231.4 | 5.29× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 701.7 | 132.6 | 5.29× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,755.7 | 520.4 | 5.30× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,207.3 | 416.4 | 5.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,214.5 | 229.0 | 5.30× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,209.4 | 415.5 | 5.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,229.9 | 231.1 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,789.0 | 524.0 | 5.32× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,121.3 | 1,523.0 | 5.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,224.4 | 229.6 | 5.33× faster |
| Array method: mean | 1,024 elements | 2,286.1 | 428.5 | 5.34× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,268.5 | 424.0 | 5.35× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 543.1 | 101.4 | 5.36× faster |
| integer operator.matmul | 3 elements, int64 | 750.9 | 140.0 | 5.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,384.3 | 1,003.7 | 5.36× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,305.1 | 429.0 | 5.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,212.5 | 411.5 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,774.0 | 886.5 | 5.39× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,469.7 | 644.3 | 5.39× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,310.0 | 4,514.0 | 5.39× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,977.6 | 367.0 | 5.39× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,614.5 | 4,194.4 | 5.39× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,721.0 | 503.0 | 5.41× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 813.5 | 150.1 | 5.42× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 259,654.7 | 47,788.3 | 5.43× faster |
| 3D vector addition | existing row, tuple as right operand | 740.2 | 136.2 | 5.43× faster |
| Array protocol: repr | 1,024 int64 elements | 29,943.9 | 5,505.2 | 5.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,921.1 | 536.3 | 5.45× faster |
| Output reuse: radians | 512 × 3, float64 | 2,354.5 | 432.0 | 5.45× faster |
| radians | 1,024 elements | 1,739.5 | 318.9 | 5.45× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,417.8 | 626.4 | 5.46× faster |
| argsort | 3 elements, non-monotonic | 1,108.5 | 202.8 | 5.47× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,019.5 | 734.5 | 5.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,095.0 | 565.0 | 5.48× faster |
| deg2rad | 1,024 elements | 1,743.2 | 317.9 | 5.48× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,208.9 | 220.1 | 5.49× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,211.0 | 400.5 | 5.52× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,215.5 | 1,122.0 | 5.54× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,633.5 | 474.5 | 5.55× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,230.1 | 221.6 | 5.55× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,760.0 | 496.5 | 5.56× faster |
| zeros like: dtype=float | 8 elements | 1,074.4 | 192.3 | 5.59× faster |
| searchsorted | 3 elements | 912.4 | 163.3 | 5.59× faster |
| unique: return index | 512 elements | 14,498.4 | 2,591.3 | 5.60× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 781.0 | 139.1 | 5.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,810.6 | 500.0 | 5.62× faster |
| Arguments: interp period | 8 elements | 9,160.0 | 1,628.6 | 5.62× faster |
| zeros like: dtype=int | 8 elements | 1,076.7 | 191.3 | 5.63× faster |
| expand dims | 1,024 elements | 1,303.6 | 231.2 | 5.64× faster |
| 3D vector subtraction | existing row, tuple as left operand | 786.3 | 139.3 | 5.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,367.4 | 596.3 | 5.65× faster |
| around | 3 elements | 937.9 | 165.5 | 5.67× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,103.5 | 28,396.8 | 5.67× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,384.2 | 10,111.5 | 5.68× faster |
| expand dims | 3 elements | 1,309.3 | 230.7 | 5.68× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,743.5 | 481.0 | 5.70× faster |
| zeros like: dtype=int | 512 elements | 1,278.1 | 223.8 | 5.71× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 657.1 | 114.9 | 5.72× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 657.2 | 114.8 | 5.72× faster |
| Array method: sum | 3 elements | 517.2 | 90.2 | 5.73× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,897.2 | 504.5 | 5.74× faster |
| zeros like: dtype=bool | 512 elements | 1,189.2 | 205.9 | 5.78× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,550.8 | 612.3 | 5.80× faster |
| Output reuse: stack | 512 × 3, float64 | 7,067.7 | 1,214.5 | 5.82× faster |
| zeros like: dtype=float | 512 elements | 1,307.1 | 224.2 | 5.83× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,388.9 | 11,730.2 | 5.83× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,385.4 | 408.8 | 5.84× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,612.3 | 11,554.8 | 5.85× faster |
| array split | 1,024 elements | 5,712.2 | 973.7 | 5.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,593.5 | 441.0 | 5.88× faster |
| interp.periodic | 3 elements | 8,647.2 | 1,464.5 | 5.90× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,712.4 | 966.5 | 5.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,055.6 | 685.5 | 5.92× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,542.0 | 425.6 | 5.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,598.0 | 434.9 | 5.97× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,405.7 | 569.1 | 5.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,610.0 | 436.0 | 5.99× faster |
| split | 3 elements | 5,456.6 | 911.1 | 5.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,662.5 | 443.0 | 6.01× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,558.0 | 425.5 | 6.01× faster |
| in-place left shift | 3 elements | 848.0 | 141.0 | 6.01× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,217.6 | 201.6 | 6.04× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,200.3 | 363.9 | 6.05× faster |
| array split | 3 elements | 4,914.7 | 811.4 | 6.06× faster |
| in-place bitwise or | 3 elements | 842.4 | 139.0 | 6.06× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,260.6 | 1,526.5 | 6.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,524.1 | 415.4 | 6.08× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,023.3 | 495.0 | 6.11× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,239.0 | 200.8 | 6.17× faster |
| in-place right shift | 3 elements | 870.6 | 141.0 | 6.17× faster |
| operator.matmul | 3 elements | 780.7 | 126.4 | 6.18× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,553.0 | 413.0 | 6.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,855.4 | 461.7 | 6.18× faster |
| meshgrid | two 3-element vectors | 10,220.5 | 1,644.8 | 6.21× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,519.5 | 404.5 | 6.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,935.2 | 470.9 | 6.23× faster |
| in-place bitwise and | 3 elements | 863.5 | 138.5 | 6.23× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,513.9 | 403.0 | 6.24× faster |
| in-place bitwise xor | 3 elements | 880.4 | 141.0 | 6.24× faster |
| split | 1,024 elements | 7,346.2 | 1,175.6 | 6.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,522.5 | 403.0 | 6.26× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,810.4 | 9,998.9 | 6.28× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,484.9 | 2,942.0 | 6.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,901.0 | 619.5 | 6.30× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,561.9 | 10,246.2 | 6.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,587.4 | 410.5 | 6.30× faster |
| Output reuse: round | 8 × 3, float64 | 875.3 | 138.8 | 6.31× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,371.0 | 374.5 | 6.33× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,184.9 | 815.1 | 6.36× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,106.7 | 802.4 | 6.36× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,621.4 | 411.5 | 6.37× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,590.4 | 406.5 | 6.37× faster |
| argmin | 3 elements | 908.7 | 142.5 | 6.38× faster |
| 2D vector cross product | pre-existing rows | 444.1 | 69.6 | 6.38× faster |
| argmax | 3 elements | 913.1 | 142.8 | 6.39× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,979.0 | 463.5 | 6.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,532.6 | 549.0 | 6.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,007.5 | 621.5 | 6.45× faster |
| inner | 3 elements | 756.9 | 117.2 | 6.46× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,559.0 | 396.0 | 6.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,065.7 | 1,550.2 | 6.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,453.5 | 377.0 | 6.51× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,516.0 | 386.0 | 6.52× faster |
| ones like | 3 elements | 1,043.7 | 158.9 | 6.57× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,789.9 | 3,012.0 | 6.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,620.5 | 398.5 | 6.58× faster |
| Array method: mean | 3 elements | 1,921.2 | 292.1 | 6.58× faster |
| ptp | 3 elements | 2,036.3 | 306.6 | 6.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,771.4 | 266.3 | 6.65× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,458.0 | 366.5 | 6.71× faster |
| ravel multi index | 1,024 elements | 6,063.8 | 900.5 | 6.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,350.5 | 349.0 | 6.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,568.1 | 1,268.5 | 6.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,608.5 | 385.0 | 6.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,600.5 | 1,268.5 | 6.78× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,515.1 | 665.0 | 6.79× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,314.8 | 929.8 | 6.79× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 170,050.6 | 25,032.8 | 6.79× faster |
| hstack | 3 elements | 1,224.4 | 180.2 | 6.79× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,564.5 | 375.5 | 6.83× faster |
| sum | 1,024 elements | 1,553.0 | 227.1 | 6.84× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 169,415.8 | 24,742.1 | 6.85× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,590.0 | 232.0 | 6.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,484.1 | 1,232.5 | 6.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,835.0 | 2,881.1 | 6.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,457.5 | 1,223.1 | 6.91× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,073.5 | 588.5 | 6.92× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,303.5 | 332.0 | 6.94× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,520.6 | 219.1 | 6.94× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,464.0 | 643.0 | 6.94× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,012.0 | 289.4 | 6.95× faster |
| nansum | 1,024 elements, finite/NaN | 7,037.0 | 1,010.8 | 6.96× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 712.4 | 101.8 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,881.0 | 554.0 | 7.01× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,222.0 | 602.5 | 7.01× faster |
| Output reuse: take | 512 × 3, float64 | 3,500.4 | 499.4 | 7.01× faster |
| linspace | 1,024 elements | 5,279.3 | 752.6 | 7.01× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,795.6 | 254.0 | 7.07× faster |
| Output reuse: all | 512 × 3, float64 | 8,361.5 | 1,182.6 | 7.07× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,274.5 | 745.8 | 7.07× faster |
| isneginf | 3 elements | 1,225.2 | 172.4 | 7.11× faster |
| tile | 1,024 elements | 2,901.6 | 406.9 | 7.13× faster |
| indices | 2 × 2 | 2,283.1 | 318.9 | 7.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,173.6 | 722.5 | 7.16× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,955.0 | 272.5 | 7.17× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,391.2 | 607.4 | 7.23× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,924.0 | 264.3 | 7.28× faster |
| cumsum | 3 elements | 1,322.8 | 181.6 | 7.28× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,329.5 | 319.5 | 7.29× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 179,118.8 | 24,457.5 | 7.32× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,845.1 | 1,751.4 | 7.33× faster |
| zeros like | 1,024 elements | 1,280.1 | 174.4 | 7.34× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,481.0 | 337.5 | 7.35× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 178,450.4 | 24,263.2 | 7.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,739.4 | 1,594.5 | 7.36× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,307.0 | 311.5 | 7.41× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,396.1 | 3,674.1 | 7.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,124.0 | 418.5 | 7.46× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,339.3 | 578.1 | 7.51× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,142.0 | 685.0 | 7.51× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,133.0 | 550.0 | 7.51× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,392.5 | 316.5 | 7.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,555.5 | 336.4 | 7.60× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,415.3 | 184.7 | 7.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,163.5 | 543.0 | 7.67× faster |
| random.uniform | 3 elements | 1,757.5 | 227.6 | 7.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,349.1 | 692.5 | 7.72× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,439.5 | 186.1 | 7.74× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,437.3 | 572.4 | 7.75× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 25,468.6 | 3,282.4 | 7.76× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,491.1 | 321.0 | 7.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,151.4 | 663.5 | 7.76× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 711.2 | 91.6 | 7.76× faster |
| ones | 3 elements | 780.0 | 100.1 | 7.79× faster |
| round | 3 elements | 932.2 | 119.2 | 7.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,076.5 | 521.0 | 7.82× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 710.5 | 90.7 | 7.83× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,975.8 | 252.0 | 7.84× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,493.8 | 190.5 | 7.84× faster |
| Output reuse: amin | 512 × 3, float64 | 18,789.1 | 2,393.2 | 7.85× faster |
| linspace: dtype=int64 | 8 samples | 5,607.4 | 713.1 | 7.86× faster |
| var | 1,024 elements | 10,688.8 | 1,357.5 | 7.87× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 712.5 | 90.3 | 7.89× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 731.2 | 92.3 | 7.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,627.0 | 331.0 | 7.94× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 723.8 | 90.8 | 7.97× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 726.3 | 91.0 | 7.98× faster |
| std | 1,024 elements | 11,232.7 | 1,398.7 | 8.03× faster |
| Output reuse: std | 512 × 3, float64 | 29,582.6 | 3,660.8 | 8.08× faster |
| Output reuse: sum | 8 × 3, float64 | 1,782.1 | 220.3 | 8.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,758.0 | 588.0 | 8.09× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 833.7 | 103.0 | 8.09× faster |
| Output reuse: amax | 512 × 3, float64 | 18,826.5 | 2,303.3 | 8.17× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 293,822.2 | 35,783.1 | 8.21× faster |
| 2D vector dot product | pre-existing rows | 559.5 | 68.1 | 8.22× faster |
| isclose | 1,024 elements | 16,841.8 | 2,046.8 | 8.23× faster |
| clip | 3 elements | 1,769.7 | 214.3 | 8.26× faster |
| dot | 3 elements | 566.3 | 68.4 | 8.28× faster |
| allclose | 1,024 elements | 18,770.5 | 2,256.9 | 8.32× faster |
| 3D vector dot product | pre-existing rows | 562.5 | 67.6 | 8.32× faster |
| Arguments: std correction | 512 × 3, float64 | 28,827.9 | 3,462.1 | 8.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,687.5 | 562.9 | 8.33× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,888.8 | 224.7 | 8.41× faster |
| diagflat | 32 elements | 4,482.0 | 530.7 | 8.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,550.7 | 3,492.7 | 8.46× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,033.5 | 2,367.2 | 8.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,698.8 | 3,493.7 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,819.0 | 565.0 | 8.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,677.0 | 547.0 | 8.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,677.5 | 547.0 | 8.55× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,518.1 | 294.0 | 8.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,719.4 | 7,368.1 | 8.65× faster |
| diagflat | 3 elements | 9,320.2 | 1,071.0 | 8.70× faster |
| linspace: dtype=float64 | 8 samples | 4,685.7 | 538.4 | 8.70× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,213.2 | 254.2 | 8.71× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,374.0 | 3,366.0 | 8.73× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,252.4 | 372.5 | 8.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 1,209.7 | 138.2 | 8.75× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,543.1 | 970.7 | 8.80× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,925.3 | 559.5 | 8.80× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,490.4 | 167.7 | 8.89× faster |
| mean | 1,024 elements | 2,635.7 | 295.6 | 8.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,257.4 | 253.1 | 8.92× faster |
| isposinf | 3 elements | 1,550.5 | 173.5 | 8.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,961.1 | 219.0 | 8.95× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,582.5 | 2,959.5 | 8.98× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,307.0 | 6,815.7 | 8.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,884.5 | 543.0 | 9.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,299.8 | 6,790.3 | 9.03× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,768.9 | 306.5 | 9.03× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,876.5 | 317.6 | 9.06× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,613.0 | 949.7 | 9.07× faster |
| Output reuse: var | 512 × 3, float64 | 28,428.1 | 3,125.9 | 9.09× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,650.4 | 6,768.5 | 9.11× faster |
| zeros like | 3 elements | 975.7 | 107.1 | 9.11× faster |
| Output reuse: prod | 8 × 3, float64 | 1,723.2 | 189.1 | 9.11× faster |
| Output reuse: amin | 8 × 3, float64 | 1,954.9 | 214.1 | 9.13× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,816.4 | 525.8 | 9.16× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,941.3 | 6,732.8 | 9.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,235.5 | 567.5 | 9.23× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,761.5 | 190.9 | 9.23× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,908.3 | 531.8 | 9.23× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,313.2 | 250.6 | 9.23× faster |
| Output reuse: any | 512 × 3, float64 | 7,458.1 | 805.7 | 9.26× faster |
| cumprod | 3 elements | 1,267.0 | 136.6 | 9.28× faster |
| Output reuse: amax | 8 × 3, float64 | 1,979.6 | 212.8 | 9.30× faster |
| linspace: dtype=bool | 8 samples | 5,177.4 | 556.2 | 9.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,727.4 | 1,581.2 | 9.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,580.5 | 598.5 | 9.32× faster |
| Arguments: var correction | 512 × 3, float64 | 27,894.4 | 2,985.9 | 9.34× faster |
| unique: return index | 8 elements | 4,736.0 | 506.8 | 9.34× faster |
| determinant | 3 × 3 | 2,484.7 | 265.5 | 9.36× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,751.3 | 6,580.6 | 9.38× faster |
| squared length | 3 elements | 615.9 | 65.6 | 9.39× faster |
| 3D vector squared length | pre-existing rows | 616.9 | 65.7 | 9.39× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,133.0 | 1,610.6 | 9.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,422.9 | 1,641.0 | 9.40× faster |
| linalg.det | 3 × 3 | 2,496.8 | 265.4 | 9.41× faster |
| Output reuse: all | 8 × 3, float64 | 1,805.6 | 191.8 | 9.41× faster |
| prod | 3 elements | 1,277.7 | 135.7 | 9.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,123.9 | 1,602.7 | 9.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,209.3 | 6,682.0 | 9.46× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,871.6 | 6,526.6 | 9.48× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,633.6 | 277.1 | 9.50× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,756.8 | 3,017.8 | 9.53× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,638.1 | 275.9 | 9.56× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,399.9 | 6,628.0 | 9.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,069.6 | 1,574.8 | 9.57× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,923.0 | 6,121.0 | 9.63× faster |
| 2D vector squared length | pre-existing rows | 626.0 | 64.9 | 9.65× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,269.9 | 6,644.5 | 9.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,453.5 | 563.0 | 9.69× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,845.4 | 6,588.3 | 9.69× faster |
| linspace: endpoint=False | 8 samples | 3,889.2 | 401.3 | 9.69× faster |
| Arguments: unique options | 512 elements | 30,715.2 | 3,167.6 | 9.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 64,118.9 | 6,595.7 | 9.72× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,583.5 | 2,940.2 | 9.72× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,390.1 | 6,101.3 | 9.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,750.8 | 179.6 | 9.75× faster |
| Output reuse: take | 8 × 3, float64 | 1,443.9 | 147.3 | 9.80× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,358.0 | 850.2 | 9.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,730.6 | 3,216.1 | 9.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,288.7 | 231.4 | 9.89× faster |
| any | 3 elements | 1,787.0 | 180.6 | 9.89× faster |
| Output reuse: any | 8 × 3, float64 | 1,830.3 | 184.3 | 9.93× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,407.9 | 141.4 | 9.96× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,064.4 | 910.3 | 9.96× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,791.7 | 179.7 | 9.97× faster |
| sum method: out | 512 × 4 × 3, float64 | 61,194.9 | 6,124.9 | 9.99× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 668.8 | 66.4 | 10.07× faster |
| Output reuse: clip | 8 × 3, float64 | 1,755.8 | 173.7 | 10.11× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 61,463.3 | 6,061.7 | 10.14× faster |
| linspace: retstep=True | 8 samples | 4,405.2 | 434.1 | 10.15× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 669.0 | 65.9 | 10.15× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,185.3 | 215.1 | 10.16× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,110.8 | 205.4 | 10.28× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,291.5 | 221.3 | 10.35× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,802.4 | 363.0 | 10.47× faster |
| Output reuse: prod | 512 × 3, float64 | 8,571.6 | 815.1 | 10.52× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,811.9 | 353.9 | 10.77× faster |
| Array method: all | 3 elements | 997.6 | 91.3 | 10.93× faster |
| any | 1,024 elements | 2,130.0 | 185.3 | 11.49× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,609.4 | 1,960.2 | 11.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,501.0 | 1,068.5 | 11.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,472.0 | 1,060.5 | 11.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,016.4 | 1,276.3 | 11.77× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,788.0 | 233.7 | 11.93× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,130.5 | 94.3 | 11.99× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,708.9 | 224.4 | 12.07× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,680.9 | 221.5 | 12.10× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,630.5 | 133.9 | 12.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,499.0 | 1,019.4 | 12.26× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,520.0 | 2,131.0 | 12.44× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,880.6 | 631.7 | 12.48× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,986.7 | 238.9 | 12.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,513.9 | 998.0 | 12.54× faster |
| sum | 3 elements | 1,296.4 | 102.8 | 12.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,282.5 | 1,053.0 | 12.61× faster |
| tile | 3 elements | 2,344.7 | 183.1 | 12.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,420.5 | 1,047.4 | 12.81× faster |
| amax | 3 elements | 1,263.7 | 97.8 | 12.92× faster |
| linalg.norm | 3 elements | 1,058.3 | 81.6 | 12.97× faster |
| random.seed | seed value | 1,394.8 | 107.1 | 13.02× faster |
| amin | 3 elements | 1,277.4 | 97.7 | 13.07× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,746.5 | 1,584.3 | 13.10× faster |
| unique: axis=0, return counts | 512 × 2 | 194,454.8 | 14,832.0 | 13.11× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,771.3 | 210.5 | 13.17× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,912.7 | 221.0 | 13.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,385.0 | 1,013.0 | 13.21× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,134.8 | 1,217.0 | 13.26× faster |
| mean | 3 elements | 2,226.3 | 167.9 | 13.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,995.5 | 1,506.1 | 13.28× faster |
| argwhere | 3 elements | 1,958.1 | 146.7 | 13.35× faster |
| 3D vector squared distance | pre-existing rows | 990.7 | 74.2 | 13.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,945.3 | 1,493.8 | 13.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,294.0 | 993.0 | 13.39× faster |
| roll | 1,024 elements | 6,423.7 | 479.0 | 13.41× faster |
| 3D vector length (norm) | pre-existing rows | 1,073.7 | 79.9 | 13.44× faster |
| unravel index | 1,024 elements | 15,462.3 | 1,143.6 | 13.52× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,827.8 | 2,720.2 | 13.54× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,576.5 | 2,100.0 | 13.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,859.5 | 355.5 | 13.67× faster |
| 2D vector length (norm) | pre-existing rows | 1,082.3 | 78.7 | 13.75× faster |
| squared distance | 3 elements | 999.3 | 72.6 | 13.76× faster |
| 2D vector distance | pre-existing rows | 1,550.7 | 112.2 | 13.82× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,546.3 | 183.7 | 13.86× faster |
| distance | 3 elements | 1,571.9 | 112.7 | 13.95× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 270,959.2 | 19,338.3 | 14.01× faster |
| 2D vector squared distance | pre-existing rows | 1,007.5 | 71.0 | 14.19× faster |
| 3D vector distance | pre-existing rows | 1,613.3 | 113.6 | 14.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,687.0 | 324.0 | 14.47× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,849.6 | 875.1 | 14.68× faster |
| unique: axis=0, return index | 512 × 2 | 216,448.7 | 14,702.3 | 14.72× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 178,650.0 | 12,079.2 | 14.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,865.5 | 801.0 | 14.81× faster |
| random.randint | 3 elements | 4,117.4 | 271.6 | 15.16× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,908.7 | 15,088.7 | 15.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,006.5 | 787.4 | 15.25× faster |
| all | 3 elements | 1,727.6 | 110.7 | 15.61× faster |
| sum | 16,384 values, packed bool | 9,660.1 | 607.5 | 15.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,148.0 | 757.6 | 16.03× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,233.6 | 201.3 | 16.06× faster |
| Output reuse: mean | 8 × 3, float64 | 3,644.3 | 226.7 | 16.08× faster |
| normalize | 3 elements | 1,774.4 | 110.1 | 16.12× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,491.9 | 92.5 | 16.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,923.5 | 738.9 | 16.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,758.0 | 765.0 | 16.68× faster |
| sum | 128 values, packed bool | 2,024.9 | 121.2 | 16.71× faster |
| linspace | 3 elements | 4,124.1 | 245.3 | 16.81× faster |
| 3D vector normalization | pre-existing rows | 1,854.7 | 110.1 | 16.85× faster |
| roll | 3 elements | 5,702.2 | 338.1 | 16.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,675.0 | 751.0 | 16.88× faster |
| nanmin | 3 elements, finite/NaN | 2,359.6 | 136.2 | 17.32× faster |
| 2D vector normalization | pre-existing rows | 1,879.8 | 108.3 | 17.36× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,041.4 | 287.6 | 17.53× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,128.2 | 285.7 | 17.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,696.0 | 707.0 | 17.96× faster |
| nanmax | 3 elements, finite/NaN | 2,427.5 | 135.1 | 17.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,032.4 | 717.5 | 18.16× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,384.1 | 785.6 | 18.31× faster |
| Output reuse: var | 8 × 3, float64 | 9,306.9 | 490.9 | 18.96× faster |
| unique: return counts | 8 elements | 8,678.1 | 457.0 | 18.99× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,777.5 | 146.0 | 19.02× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,118.8 | 262.7 | 19.49× faster |
| allclose | 16 × 16, strided float64, broadcast column | 21,854.2 | 1,111.2 | 19.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,754.5 | 544.5 | 19.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,143.5 | 535.5 | 20.81× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,640.5 | 980.2 | 21.06× faster |
| Output reuse: std | 8 × 3, float64 | 9,925.6 | 468.8 | 21.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,954.4 | 517.0 | 21.19× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,438.4 | 209.2 | 21.22× faster |
| isclose | 16 × 16, strided float64, broadcast column | 19,609.6 | 920.6 | 21.30× faster |
| Arguments: unique equal nan | 8 elements | 8,660.1 | 404.9 | 21.39× faster |
| Array protocol: contains | 3 int64 elements | 1,475.5 | 68.0 | 21.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,224.1 | 499.0 | 22.49× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,854.6 | 430.5 | 22.89× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 34,625.3 | 1,509.8 | 22.93× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,881.0 | 749.2 | 23.87× faster |
| nansum | 3 elements, finite/NaN | 3,414.9 | 141.7 | 24.10× faster |
| Arguments: var correction | 8 × 3, float64 | 9,663.9 | 399.4 | 24.20× faster |
| Arguments: unique options | 8 elements | 17,536.3 | 669.3 | 26.20× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,468.0 | 398.9 | 26.24× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,549.8 | 352.9 | 27.06× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,847.0 | 474.0 | 27.10× faster |
| Arguments: std correction | 8 × 3, float64 | 10,030.7 | 365.5 | 27.44× faster |
| isclose | 3 elements | 13,145.2 | 477.0 | 27.56× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,457.5 | 439.0 | 28.38× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,096.9 | 352.6 | 28.64× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,129.9 | 468.5 | 30.16× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,207.0 | 465.5 | 30.52× faster |
| unique | 3 elements | 7,235.0 | 223.8 | 32.33× faster |
| allclose | 3 elements | 14,686.9 | 347.8 | 42.23× faster |
| std | 3 elements | 9,145.3 | 199.5 | 45.84× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 120,388.8 | 2,412.0 | 49.91× faster |
| unique: axis=0, return index | 8 × 2 | 32,162.0 | 629.2 | 51.12× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,489.1 | 765.4 | 54.21× faster |
| var | 3 elements | 8,611.2 | 157.3 | 54.74× faster |
| unique: axis=0, return counts | 8 × 2 | 38,329.2 | 671.8 | 57.05× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,963.8 | 852.5 | 58.61× faster |
| 3D vector cross product | pre-existing rows | 14,753.7 | 117.2 | 125.88× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 32,027.4 | 248.8 | 128.73× faster |
| cross | 3 elements | 15,050.5 | 115.1 | 130.76× faster |
| Array protocol: repr | 3 int64 elements | 19,532.4 | 100.8 | 193.77× faster |
| coplanar | 4 points | 20,373.6 | 69.5 | 293.15× faster |
| coplanar | 1,024 points | 1,111,042.2 | 1,696.8 | 654.79× faster |
| get vector math | Python setting | — | 65.9 | — |
| set vector math | Python setting | — | 56.0 | — |
| vector math | Python setting | — | 1,240.8 | — |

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

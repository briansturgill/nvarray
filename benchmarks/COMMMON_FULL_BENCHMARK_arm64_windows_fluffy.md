# nvarray common-path full benchmark (arm64, windows)

**Run started** 2026-12-16 17:35 Mountain Standard Time on **fluffy**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **1932/2125**
Median nvarray vs NumPy: **2.47× faster** · Average nvarray vs NumPy: **4.04× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,201.0 | 42,950.0 | 8.26× slower |
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 12,886.5 | 96,438.5 | 7.48× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 12,919.5 | 96,471.5 | 7.47× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,192.5 | 37,612.0 | 7.24× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 5,945.5 | 42,517.0 | 7.15× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,337.0 | 35,685.5 | 6.69× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,129.5 | 30,795.0 | 6.00× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,889.5 | 18,057.0 | 3.07× slower |
| Strided predicates: isposinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 14,445.0 | 44,108.0 | 3.05× slower |
| maximum **NumPy wins** | 1,024 elements | 508.4 | 1,549.5 | 3.05× slower |
| minimum **NumPy wins** | 1,024 elements | 514.3 | 1,485.1 | 2.89× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 15,934.0 | 43,090.5 | 2.70× slower |
| fmax **NumPy wins** | 1,024 elements | 540.0 | 1,384.5 | 2.56× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,865.0 | 14,435.0 | 2.46× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,450.0 | 2.45× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 17,007.0 | 41,308.0 | 2.43× slower |
| fmin.different **NumPy wins** | 1,024 elements | 540.5 | 1,285.5 | 2.38× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 880.0 | 2,010.0 | 2.28× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 875.0 | 1,990.0 | 2.27× slower |
| rint **NumPy wins** | 1,024 elements | 459.0 | 1,035.5 | 2.26× slower |
| Column-major output: logical not **NumPy wins** | 128 × 256, float64, transposed | 10,754.5 | 23,420.5 | 2.18× slower |
| trunc **NumPy wins** | 1,024 elements | 464.5 | 1,002.0 | 2.16× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,300.0 | 2.09× slower |
| Strided predicates: isneginf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 13,398.0 | 27,837.5 | 2.08× slower |
| fmin **NumPy wins** | 1,024 elements | 549.0 | 1,102.0 | 2.01× slower |
| Column-major output: logical xor **NumPy wins** | 128 × 256, float64, transposed | 19,820.5 | 39,704.0 | 2.00× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,150.0 | 2,300.0 | 2.00× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 700.0 | 1,340.0 | 1.91× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| right shift **NumPy wins** | 1,024 elements | 548.9 | 959.1 | 1.75× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 710.0 | 1,220.0 | 1.72× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 14,131.5 | 24,247.0 | 1.72× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,548.0 | 16,349.5 | 1.71× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 830.0 | 1,420.0 | 1.71× slower |
| random.rand **NumPy wins** | 1,024 elements | 4,049.5 | 6,776.5 | 1.67× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 2,000.0 | 1.67× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 568.9 | 945.1 | 1.66× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,730.0 | 4,530.0 | 1.66× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 4,300.0 | 1.65× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 450.0 | 725.0 | 1.61× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 405.0 | 650.0 | 1.60× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 395.5 | 624.0 | 1.58× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 389.0 | 612.5 | 1.57× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 381.0 | 594.5 | 1.56× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 404.5 | 624.5 | 1.54× slower |
| Array method: min **NumPy wins** | 1,024 elements | 560.6 | 863.0 | 1.54× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 8,543.5 | 13,041.5 | 1.53× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 8,602.5 | 13,094.0 | 1.52× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 8,702.5 | 13,158.0 | 1.51× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 9,130.0 | 13,761.5 | 1.51× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 15,434.0 | 23,241.5 | 1.51× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 4,500.0 | 1.50× slower |
| Array method: max **NumPy wins** | 1,024 elements | 579.7 | 861.8 | 1.49× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,740.0 | 4,070.0 | 1.49× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 4,300.0 | 1.48× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,300.0 | 1.48× slower |
| copysign **NumPy wins** | 1,024 elements | 778.0 | 1,140.0 | 1.47× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 1,600.0 | 1.45× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 4,500.0 | 1.45× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 1,040.0 | 1,500.0 | 1.44× slower |
| logical xor **NumPy wins** | 1,024 elements | 978.9 | 1,394.3 | 1.42× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,582.6 | 2,240.7 | 1.42× slower |
| divmod **NumPy wins** | 1,024 elements | 7,920.9 | 11,168.0 | 1.41× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,532.3 | 10,582.5 | 1.40× slower |
| left shift **NumPy wins** | 1,024 elements | 553.9 | 777.0 | 1.40× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,998.5 | 6,822.0 | 1.36× slower |
| logical not **NumPy wins** | 1,024 elements | 713.4 | 963.5 | 1.35× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 6,163.0 | 8,263.5 | 1.34× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 8,528.0 | 11,404.5 | 1.34× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,600.0 | 1.33× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,985.0 | 11,944.5 | 1.33× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,532.5 | 11,337.0 | 1.33× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 573.4 | 761.8 | 1.33× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 12,200.0 | 1.33× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,495.0 | 11,243.0 | 1.32× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 3,700.0 | 1.32× slower |
| isnan **NumPy wins** | 1,024 elements | 446.0 | 589.0 | 1.32× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,573.0 | 11,295.5 | 1.32× slower |
| isinf **NumPy wins** | 1,024 elements | 434.0 | 570.0 | 1.31× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,410.0 | 17,580.0 | 1.31× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 880.0 | 1,150.0 | 1.31× slower |
| isfinite **NumPy wins** | 1,024 elements | 436.0 | 569.5 | 1.31× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, row-major output | 26,597.5 | 34,723.0 | 1.31× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 8,666.0 | 11,297.0 | 1.30× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 6,355.5 | 8,264.0 | 1.30× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,417.0 | 1,840.1 | 1.30× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,500.0 | 1.30× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 3,600.0 | 1.29× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 11,800.0 | 1.28× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 890.0 | 1,140.0 | 1.28× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 336.5 | 431.0 | 1.28× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 8,877.5 | 11,345.0 | 1.28× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,435.7 | 1,825.0 | 1.27× slower |
| round **NumPy wins** | 1,024 elements | 841.1 | 1,066.0 | 1.27× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,498.7 | 1,885.9 | 1.26× slower |
| logical and **NumPy wins** | 1,024 elements | 1,081.9 | 1,359.2 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 17,500.0 | 1.25× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 29,575.0 | 36,923.5 | 1.25× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,240.0 | 1.24× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 439.8 | 544.4 | 1.24× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 920.0 | 1,135.0 | 1.23× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,979.2 | 2,439.6 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,300.0 | 17,600.0 | 1.23× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 700.0 | 860.0 | 1.23× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 710.0 | 870.0 | 1.23× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,431.2 | 1,739.7 | 1.22× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 930.0 | 1,130.0 | 1.22× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 710.0 | 860.0 | 1.21× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 2,034.5 | 2,458.7 | 1.21× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,490.0 | 16,230.0 | 1.20× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 437.8 | 525.6 | 1.20× slower |
| Typed indices: unravel index **NumPy wins** | 1,024 indices, strided int64 matrix, C order | 4,143.5 | 4,971.0 | 1.20× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,440.6 | 1,720.2 | 1.19× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,900.0 | 11,800.0 | 1.19× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 11,500.0 | 1.19× slower |
| around **NumPy wins** | 1,024 elements | 929.5 | 1,098.5 | 1.18× slower |
| signbit **NumPy wins** | 1,024 elements | 414.0 | 488.0 | 1.18× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,950.0 | 17,500.0 | 1.17× slower |
| Column-major output: logical or **NumPy wins** | 128 × 256, float64, transposed | 25,730.0 | 29,938.5 | 1.16× slower |
| bitwise not **NumPy wins** | 1,024 elements | 452.4 | 525.2 | 1.16× slower |
| bitwise and **NumPy wins** | 1,024 elements | 486.7 | 561.9 | 1.15× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 3,500.0 | 1.15× slower |
| invert **NumPy wins** | 1,024 elements | 460.8 | 524.7 | 1.14× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 360.5 | 409.5 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 15,350.0 | 17,400.0 | 1.13× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 467.2 | 525.8 | 1.13× slower |
| integer operator.invert **NumPy wins** | 1,024 elements, int64 | 487.6 | 543.3 | 1.11× slower |
| integer operator.absolute **NumPy wins** | 1,024 elements, int64 | 463.8 | 516.7 | 1.11× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,550.0 | 13,970.0 | 1.11× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 15,500.0 | 1.11× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,385.0 | 2,640.0 | 1.11× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 341.5 | 374.5 | 1.10× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,909.0 | 11,959.5 | 1.10× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 343.5 | 375.0 | 1.09× slower |
| bitwise or **NumPy wins** | 1,024 elements | 492.0 | 532.7 | 1.08× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 495.4 | 533.1 | 1.08× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 509.6 | 544.9 | 1.07× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 508.6 | 543.5 | 1.07× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,800.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 78.5 | 83.5 | 1.06× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 456.0 | 483.9 | 1.06× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,435.0 | 2,580.0 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,700.0 | 1.06× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 350.5 | 368.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 79.5 | 83.5 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 14,700.0 | 1.05× slower |
| Strided predicates: isnan **NumPy wins** | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,928.5 | 3,065.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 78.5 | 82.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 78.5 | 82.0 | 1.04× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 450.0 | 470.0 | 1.04× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 450.0 | 470.0 | 1.04× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 450.0 | 470.0 | 1.04× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 445.6 | 463.9 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.0 | 20,750.0 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 14,000.0 | 1.04× slower |
| integer less equal **NumPy wins** | 1,024 elements, int64 | 448.7 | 463.4 | 1.03× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,583.0 | 8,853.0 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,200.0 | 20,800.0 | 1.03× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,750.0 | 14,100.0 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,840.0 | 7,010.0 | 1.02× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 447.3 | 458.3 | 1.02× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 6,185.0 | 6,325.0 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,800.0 | 1.02× slower |
| true divide **NumPy wins** | 1,024 elements | 511.9 | 522.3 | 1.02× slower |
| sinh **NumPy wins** | 1,024 elements | 4,939.0 | 5,030.5 | 1.02× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,450.0 | 8,600.0 | 1.02× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 14,700.0 | 1.02× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,300.0 | 12,500.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,825.0 | 9,970.0 | 1.01× slower |
| logical or **NumPy wins** | 1,024 elements | 1,021.2 | 1,036.1 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 14,600.0 | 14,800.0 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,877.0 | 5,940.5 | 1.01× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,300.0 | 9,400.0 | 1.01× slower |
| log **NumPy wins** | 1,024 elements | 3,162.5 | 3,196.0 | 1.01× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 351.5 | 355.0 | 1.01× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,312.1 | 1,325.0 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,207.2 | 7,277.5 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,851.0 | 6,915.3 | 1.01× slower |
| integer greater equal **NumPy wins** | 1,024 elements, int64 | 477.1 | 480.7 | 1.01× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,700.0 | 14,800.0 | 1.01× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,743.0 | 8,791.5 | 1.01× slower |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| in-place left shift | 1,024 elements | 800.0 | 800.0 | same speed |
| in-place right shift | 1,024 elements | 800.0 | 800.0 | same speed |
| arcsinh | 1,024 elements | 6,731.0 | 6,731.0 | same speed |
| log10 | 1,024 elements | 4,732.5 | 4,728.5 | 1.00× faster |
| divide | 1,024 elements | 511.7 | 509.6 | 1.00× faster |
| ptp | 1,024 elements | 1,684.0 | 1,677.0 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 201.1 | 200.1 | 1.00× faster |
| arcsin | 1,024 elements | 4,245.5 | 4,211.5 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 10,150.0 | 10,060.0 | 1.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,800.0 | 1.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 8,699.9 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 51.3 | 50.7 | 1.01× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,901.0 | 8,783.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,165.0 | 7,070.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,800.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 51.3 | 50.6 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 13,800.0 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,780.0 | 11,605.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,900.0 | 1.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,250.0 | 14,900.0 | 1.02× faster |
| operator.xor | 1,024 elements | 529.5 | 516.9 | 1.02× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,795.0 | 8,581.5 | 1.02× faster |
| arctan2 | 1,024 elements | 8,692.7 | 8,480.7 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 11,700.0 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,080.0 | 6,900.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,000.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,800.0 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,300.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 5,040.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 9,200.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 8,900.0 | 1.03× faster |
| around.decimals | 1,024 elements | 2,301.0 | 2,225.0 | 1.03× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,495.0 | 4,340.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 11,100.0 | 1.04× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 4,365.0 | 1.04× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 4,365.0 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 4,210.0 | 1.04× faster |
| integer not equal | 1,024 elements, int64 | 480.8 | 463.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 5,200.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 5,200.0 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 4,400.0 | 1.04× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 4,010.0 | 1.04× faster |
| integer operator.equal | 1,024 elements, int64 | 473.5 | 454.2 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 8,050.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,700.0 | 1.05× faster |
| log1p | 1,024 elements | 4,870.0 | 4,653.5 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,400.0 | 8,000.0 | 1.05× faster |
| integer operator.greater | 1,024 elements, int64 | 490.9 | 467.4 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,750.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 10,900.0 | 1.06× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 3,070.0 | 1.06× faster |
| sin out | 512 elements | 2,740.0 | 2,595.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 8,000.0 | 1.06× faster |
| round.decimals | 1,024 elements | 2,362.0 | 2,235.5 | 1.06× faster |
| arctan | 1,024 elements | 3,602.0 | 3,407.0 | 1.06× faster |
| Array method: tolist | 3 elements | 106.7 | 100.7 | 1.06× faster |
| integer operator.less equal | 1,024 elements, int64 | 472.3 | 445.7 | 1.06× faster |
| sin | 1,024 elements | 4,337.1 | 4,089.6 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 6,300.0 | 1.06× faster |
| arccos | 1,024 elements | 4,384.0 | 4,113.3 | 1.07× faster |
| tan | 1,024 elements | 3,723.6 | 3,490.3 | 1.07× faster |
| integer operator.less | 1,024 elements, int64 | 498.6 | 467.0 | 1.07× faster |
| expm1 | 1,024 elements | 2,976.0 | 2,780.5 | 1.07× faster |
| integer operator.not equal | 1,024 elements, int64 | 499.8 | 466.9 | 1.07× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,700.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 52,055.0 | 47,937.5 | 1.09× faster |
| integer operator.greater equal | 1,024 elements, int64 | 485.5 | 444.8 | 1.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,800.0 | 5,310.0 | 1.09× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 641.5 | 586.5 | 1.09× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 720.0 | 656.5 | 1.10× faster |
| Array method: tobytes | 3 elements | 86.0 | 78.2 | 1.10× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,875.0 | 10,795.5 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 550.0 | 500.0 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,100.0 | 3,700.0 | 1.11× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,844.5 | 8,833.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 58,447.5 | 52,237.5 | 1.12× faster |
| cos | 1,024 elements | 3,002.3 | 2,666.1 | 1.13× faster |
| log2 | 1,024 elements | 3,303.5 | 2,933.5 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 4,700.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 4,600.0 | 1.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,200.0 | 3,700.0 | 1.14× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,770.0 | 1,550.0 | 1.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 2,100.0 | 1.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,470.0 | 2,160.0 | 1.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 2,050.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 216.1 | 187.8 | 1.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 4,600.0 | 1.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 4,600.0 | 1.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 1,950.0 | 1.15× faster |
| sign | 1,024 elements | 965.6 | 836.2 | 1.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 3,100.0 | 1.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 3,700.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 166.5 | 143.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,653.5 | 9,991.6 | 1.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,200.0 | 3,600.0 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 665.0 | 1.17× faster |
| Array method: reshape | 1,024 elements | 150.4 | 127.9 | 1.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 2,200.0 | 1.18× faster |
| Output reuse: round | 512 × 3, float64 | 900.0 | 760.0 | 1.18× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,365.0 | 1,145.0 | 1.19× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,795.0 | 2,340.0 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 125.0 | 104.0 | 1.20× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 4,400.0 | 1.20× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 4,400.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,530.0 | 3,760.0 | 1.20× faster |
| Array method: transpose | 3 elements | 179.5 | 148.5 | 1.21× faster |
| exp | 1,024 elements | 2,555.0 | 2,111.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| Array method: transpose | 1,024 elements | 187.0 | 153.5 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,340.0 | 2,730.0 | 1.22× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 351.5 | 286.0 | 1.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Array method: ravel | 3 elements | 99.7 | 80.7 | 1.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,490.0 | 2,810.0 | 1.24× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,200.0 | 20,140.0 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,220.0 | 20,140.0 | 1.25× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 101,431.0 | 80,980.0 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 4,100.0 | 1.26× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 4,100.0 | 1.27× faster |
| Array method: ravel | 1,024 elements | 103.5 | 81.3 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| hypot | 1,024 elements | 3,222.6 | 2,520.7 | 1.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,800.0 | 20,110.0 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 53,097.5 | 41,310.5 | 1.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,970.0 | 20,090.0 | 1.29× faster |
| amin | 1,024 elements | 1,065.0 | 819.4 | 1.30× faster |
| amax | 1,024 elements | 1,070.1 | 818.2 | 1.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 1,600.0 | 1.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,630.0 | 20,160.0 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,340.0 | 4,760.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,985.0 | 20,160.0 | 1.34× faster |
| clip | 1,024 elements | 2,011.4 | 1,499.4 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,400.0 | 4,770.0 | 1.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,150.0 | 1,600.0 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,379.8 | 1,026.0 | 1.34× faster |
| pow | 3 elements | 284.2 | 211.0 | 1.35× faster |
| power | 3 elements | 298.4 | 221.2 | 1.35× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 2,000.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,710.0 | 21,190.0 | 1.35× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,748.0 | 1,288.0 | 1.36× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| Array method: reshape | 3 elements | 154.1 | 111.8 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,350.0 | 1,700.0 | 1.38× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 430.0 | 310.0 | 1.39× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 49,454.0 | 35,624.5 | 1.39× faster |
| float64 | scalar 3 | 110.5 | 79.5 | 1.39× faster |
| float64 | scalar 1,024 | 110.0 | 79.0 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 533.3 | 382.9 | 1.39× faster |
| subtract | 3 elements | 266.2 | 190.3 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,610.0 | 1,150.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 2,500.0 | 1.40× faster |
| multiply | 3 elements | 266.5 | 190.2 | 1.40× faster |
| iterable | 1,024 elements | 109.5 | 78.0 | 1.40× faster |
| add | 3 elements | 266.6 | 189.4 | 1.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,455.0 | 20,210.0 | 1.41× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,271.5 | 2,320.5 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,700.0 | 9,000.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 9,700.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,200.0 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,650.0 | 8,900.0 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 370.0 | 260.0 | 1.42× faster |
| iterable | 3 elements | 111.0 | 78.0 | 1.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| sqrt | 1,024 elements | 630.9 | 440.9 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 376.0 | 262.0 | 1.44× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 375.0 | 261.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,311.7 | 1,598.4 | 1.45× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 255.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 550.0 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 9,400.0 | 1.46× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 380.5 | 261.0 | 1.46× faster |
| zeros | 1,024 elements | 261.3 | 179.0 | 1.46× faster |
| remainder | 1,024 elements | 7,521.6 | 5,125.9 | 1.47× faster |
| mod | 1,024 elements | 7,514.2 | 5,120.4 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| count nonzero | 1,024 elements | 627.5 | 426.0 | 1.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,600.0 | 9,200.0 | 1.48× faster |
| integer minimum | 1,024 elements, int64 | 538.9 | 364.4 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 8,700.0 | 1.48× faster |
| mod | 3 elements | 291.5 | 196.2 | 1.49× faster |
| Output reuse: log1p | 8 × 3, float64 | 380.0 | 255.0 | 1.49× faster |
| less equal | 1,024 elements | 599.6 | 401.4 | 1.49× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 351.0 | 234.5 | 1.50× faster |
| random.seed | seed value | 1,505.0 | 1,003.5 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 2,100.0 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 8,400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 390.0 | 260.0 | 1.50× faster |
| equal | 1,024 elements | 603.3 | 401.1 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 920.0 | 610.0 | 1.51× faster |
| floor divide | 3 elements | 291.5 | 192.3 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,500.0 | 8,900.0 | 1.52× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 363.0 | 239.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 364.0 | 239.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| bincount | 1,024 elements | 1,736.0 | 1,138.5 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,900.0 | 1.53× faster |
| Column-major output: less | 16 × 8, float64, transposed | 359.0 | 235.0 | 1.53× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 358.5 | 234.5 | 1.53× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| sqrt out | 512 elements | 460.0 | 300.0 | 1.53× faster |
| Arguments: bincount weights | 512 elements | 1,150.0 | 750.0 | 1.53× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| floor | 1,024 elements | 429.3 | 278.8 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,400.0 | 1.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,895.0 | 10,305.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 2,100.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 386.0 | 249.0 | 1.55× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 377.5 | 243.5 | 1.55× faster |
| remainder | 3 elements | 303.9 | 196.0 | 1.55× faster |
| nvarray | 3 elements | 135.4 | 87.3 | 1.55× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 670.0 | 1.55× faster |
| argmax | 1,024 elements | 1,214.0 | 782.0 | 1.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,800.0 | 1,800.0 | 1.56× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 366.0 | 235.0 | 1.56× faster |
| trunc | 3 elements | 270.5 | 173.5 | 1.56× faster |
| less | 1,024 elements | 632.6 | 405.3 | 1.56× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,884.8 | 2,487.9 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 485.0 | 310.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,850.0 | 1.57× faster |
| Column-major output: add | 16 × 8, float64, transposed | 388.5 | 247.5 | 1.57× faster |
| greater | 1,024 elements | 599.5 | 381.6 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: log | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: log2 | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: floor divide | 8 × 3, float64 | 630.0 | 400.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,300.0 | 1.58× faster |
| not equal | 1,024 elements | 598.0 | 379.0 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,995.0 | 2,530.0 | 1.58× faster |
| greater equal | 1,024 elements | 599.7 | 378.3 | 1.59× faster |
| zeros | 3 elements | 135.3 | 85.3 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 8,000.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,400.0 | 7,800.0 | 1.59× faster |
| interp.periodic | 1,024 elements | 27,066.5 | 17,020.0 | 1.59× faster |
| 3D vector addition | pre-existing rows | 287.5 | 180.6 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 8,400.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 8,200.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| divide | 3 elements | 262.6 | 163.9 | 1.60× faster |
| nvarray | 1,024 elements | 256.9 | 160.2 | 1.60× faster |
| frombuffer.writable | 3 elements | 175.0 | 109.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,400.0 | 1.61× faster |
| ceil | 1,024 elements | 452.3 | 281.2 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,800.0 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,800.0 | 1.61× faster |
| sin out | 8 elements | 290.0 | 180.0 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,800.0 | 1.61× faster |
| frombuffer.writable | 1,024 elements | 175.0 | 108.5 | 1.61× faster |
| Output reuse: expm1 | 8 × 3, float64 | 355.0 | 220.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 3D vector subtraction | pre-existing rows | 297.4 | 183.8 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 455.0 | 280.0 | 1.62× faster |
| ndim | 1,024 elements | 159.0 | 97.5 | 1.63× faster |
| abs | 1,024 elements | 433.0 | 265.5 | 1.63× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 490.0 | 300.0 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D vector addition | pre-existing rows | 286.0 | 174.5 | 1.64× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,460.0 | 1,500.0 | 1.64× faster |
| absolute | 1,024 elements | 434.6 | 264.9 | 1.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,945.0 | 10,320.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Column-major output: add | 16 × 8, int64, transposed | 365.0 | 222.0 | 1.64× faster |
| ndim | 3 elements | 159.5 | 97.0 | 1.64× faster |
| 2D vector subtraction | pre-existing rows | 302.4 | 183.9 | 1.64× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 650.0 | 1.65× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 16,790.0 | 10,155.0 | 1.65× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,100.0 | 3,077.5 | 1.66× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 875.0 | 527.0 | 1.66× faster |
| array | 3 elements | 248.9 | 149.9 | 1.66× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 499.9 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 499.9 | 300.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,000.0 | 3,600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| true divide | 3 elements | 274.3 | 164.2 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 3,350.0 | 1.67× faster |
| Output reuse: arccos | 8 × 3, float64 | 360.0 | 215.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 7,700.0 | 1.68× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 7,450.0 | 1.68× faster |
| fabs | 3 elements | 269.5 | 160.5 | 1.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| Output reuse: exp | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 7,200.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,700.0 | 6,300.0 | 1.70× faster |
| 3D vector component-wise multiplication | pre-existing rows | 307.5 | 181.0 | 1.70× faster |
| empty | 3 elements | 140.9 | 82.9 | 1.70× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| Arguments: fromiter count | 8 Python integers | 510.0 | 300.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 6,050.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,300.0 | 7,800.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,800.0 | 3,400.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,800.0 | 3,400.0 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,600.0 | 6,200.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,650.0 | 3,300.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| frombuffer | 1,024 elements | 176.5 | 102.5 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,850.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,250.0 | 1,300.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 5,600.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| fmax | 3 elements | 307.0 | 176.5 | 1.74× faster |
| vecdot | 1,024 elements | 930.5 | 534.0 | 1.74× faster |
| frombuffer | 3 elements | 176.0 | 101.0 | 1.74× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| bitwise and | 3 elements | 265.5 | 151.4 | 1.75× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,390.0 | 790.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| fromiter | 3 elements | 401.0 | 227.0 | 1.77× faster |
| negative | 1,024 elements | 467.4 | 264.3 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D tile | 48 × 64, reps (2, 3) | 7,138.0 | 4,031.5 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,405.0 | 17,130.0 | 1.77× faster |
| fmin | 3 elements | 306.5 | 172.5 | 1.78× faster |
| arcsinh | 3 elements | 285.5 | 160.5 | 1.78× faster |
| sinh | 3 elements | 283.0 | 158.5 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| 2D vector component-wise multiplication | pre-existing rows | 310.2 | 173.4 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 6,200.0 | 1.79× faster |
| signbit | 3 elements | 267.0 | 149.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,200.0 | 6,800.0 | 1.79× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 390.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 6,400.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: searchsorted right | 512 elements | 720.0 | 400.0 | 1.80× faster |
| integer less equal | 3 elements, int64 | 265.0 | 147.2 | 1.80× faster |
| integer subtract | 3 elements, int64 | 281.5 | 156.2 | 1.80× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 703.0 | 390.0 | 1.80× faster |
| subtract | 1,024 elements | 503.3 | 279.2 | 1.80× faster |
| empty like | 3 elements | 226.5 | 125.5 | 1.80× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,340.0 | 4,620.0 | 1.81× faster |
| unique: return counts | 512 elements | 7,665.0 | 4,245.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 5,900.0 | 1.81× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,912.5 | 1,605.0 | 1.81× faster |
| empty | 1,024 elements | 163.5 | 90.1 | 1.81× faster |
| logical xor | 3 elements | 267.0 | 147.1 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 1,900.0 | 1.82× faster |
| integer add | 1,024 elements, int64 | 495.1 | 272.6 | 1.82× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 31,225.0 | 17,185.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 6,100.0 | 1.82× faster |
| less | 3 elements | 271.3 | 149.0 | 1.82× faster |
| radians | 3 elements | 241.2 | 132.4 | 1.82× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,150.0 | 1.83× faster |
| integer floor divide | 3 elements, int64 | 266.9 | 146.1 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,800.0 | 1.83× faster |
| equal | 3 elements | 272.5 | 149.1 | 1.83× faster |
| Array protocol: unpickle | 3 int64 elements | 1,958.8 | 1,071.7 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,150.0 | 6,100.0 | 1.83× faster |
| integer subtract | 1,024 elements, int64 | 520.0 | 284.3 | 1.83× faster |
| integer power | 3 elements, int64 | 267.8 | 146.3 | 1.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| unique | 1,024 elements | 12,509.0 | 6,809.5 | 1.84× faster |
| integer add | 3 elements, int64 | 274.1 | 149.2 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,550.0 | 1.84× faster |
| Array method: prod | 1,024 elements | 1,811.0 | 984.0 | 1.84× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| Output reuse: sin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| size | 3 elements | 187.0 | 101.5 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,570.0 | 850.0 | 1.85× faster |
| arctan | 3 elements | 278.0 | 150.5 | 1.85× faster |
| left shift | 3 elements | 264.3 | 142.9 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,300.0 | 3,400.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,150.0 | 1,700.0 | 1.85× faster |
| arcsin | 3 elements | 281.0 | 151.5 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| bitwise xor | 3 elements | 265.5 | 142.7 | 1.86× faster |
| size | 1,024 elements | 188.5 | 101.0 | 1.87× faster |
| not equal | 3 elements | 275.0 | 147.2 | 1.87× faster |
| ones | 1,024 elements | 788.7 | 421.9 | 1.87× faster |
| isfinite | 3 elements | 275.0 | 147.0 | 1.87× faster |
| log1p | 3 elements | 282.5 | 151.0 | 1.87× faster |
| integer pow | 3 elements, int64 | 271.8 | 145.1 | 1.87× faster |
| isinf | 3 elements | 274.5 | 146.5 | 1.87× faster |
| square | 3 elements | 278.5 | 148.5 | 1.88× faster |
| right shift | 3 elements | 263.9 | 140.4 | 1.88× faster |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 250.0 | 1.88× faster |
| expm1 | 3 elements | 277.0 | 147.0 | 1.88× faster |
| Output reuse: left shift | 8 × 3, int64 | 490.0 | 260.0 | 1.88× faster |
| add | 1,024 elements | 530.1 | 280.9 | 1.89× faster |
| isnan | 3 elements | 278.5 | 147.5 | 1.89× faster |
| Array method: flatten | 3 elements | 173.2 | 91.6 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| deg2rad | 3 elements | 253.2 | 132.7 | 1.91× faster |
| 3D vector component-wise division | pre-existing rows | 291.7 | 152.8 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| fmin.different | 3 elements | 289.5 | 151.5 | 1.91× faster |
| arctan2 | 3 elements | 287.3 | 150.3 | 1.91× faster |
| integer multiply | 3 elements, int64 | 284.7 | 148.8 | 1.91× faster |
| Array method: astype | 3 elements | 221.8 | 115.9 | 1.91× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,110.0 | 580.0 | 1.91× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,650.0 | 1,900.0 | 1.92× faster |
| integer equal | 3 elements, int64 | 270.2 | 140.6 | 1.92× faster |
| integer remainder | 3 elements, int64 | 265.3 | 138.0 | 1.92× faster |
| integer greater | 3 elements, int64 | 268.8 | 139.8 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| multiply | 1,024 elements | 509.4 | 264.7 | 1.92× faster |
| integer not equal | 3 elements, int64 | 271.4 | 141.0 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,515.0 | 785.0 | 1.93× faster |
| integer mod | 3 elements, int64 | 265.4 | 137.5 | 1.93× faster |
| integer less | 3 elements, int64 | 269.6 | 139.5 | 1.93× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 473.5 | 245.0 | 1.93× faster |
| greater | 3 elements | 273.5 | 141.5 | 1.93× faster |
| log10 | 3 elements | 287.5 | 148.5 | 1.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,305.0 | 17,200.0 | 1.94× faster |
| exp | 3 elements | 277.0 | 143.0 | 1.94× faster |
| isscalar | 1,024 elements | 462.0 | 238.5 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,700.0 | 1.94× faster |
| operator.divmod | 3 elements | 605.2 | 311.5 | 1.94× faster |
| square | 1,024 elements | 454.0 | 233.5 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,800.0 | 1.94× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 473.5 | 243.5 | 1.94× faster |
| logical or | 3 elements | 271.2 | 139.4 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| integer greater equal | 3 elements, int64 | 271.3 | 139.2 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| log2 | 3 elements | 273.0 | 140.0 | 1.95× faster |
| isscalar | 3 elements | 459.0 | 235.0 | 1.95× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 614.0 | 313.5 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 250.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 5,050.0 | 1.96× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,300.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,750.0 | 17,150.0 | 1.97× faster |
| greater equal | 3 elements | 275.8 | 140.0 | 1.97× faster |
| Array method: copy | 3 elements | 181.4 | 92.0 | 1.97× faster |
| Output reuse: equal | 512 × 3, float64 | 830.0 | 420.0 | 1.98× faster |
| full | 1,024 elements | 717.5 | 363.0 | 1.98× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 483.5 | 244.5 | 1.98× faster |
| bitwise or | 3 elements | 281.4 | 142.3 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 990.0 | 500.0 | 1.98× faster |
| 2D vector component-wise division | pre-existing rows | 292.9 | 147.8 | 1.98× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,230.0 | 4,150.0 | 1.98× faster |
| rint | 3 elements | 261.0 | 131.5 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 3,376.2 | 1,694.6 | 1.99× faster |
| log | 3 elements | 274.0 | 137.5 | 1.99× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 999.9 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 7,500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,850.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 450.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place mod | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| argmin | 1,024 elements | 1,216.0 | 606.0 | 2.01× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,420.0 | 1,700.0 | 2.01× faster |
| Output reuse: greater | 512 × 3, float64 | 835.0 | 415.0 | 2.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 252.5 | 125.2 | 2.02× faster |
| Array method: copy | 1,024 elements | 383.2 | 189.9 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,318.3 | 650.1 | 2.03× faster |
| integer divmod | 3 elements, int64 | 636.9 | 313.2 | 2.03× faster |
| integer power | 1,024 elements, int64 | 1,323.2 | 650.6 | 2.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 835.0 | 410.0 | 2.04× faster |
| hypot | 3 elements | 269.7 | 132.3 | 2.04× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 961.5 | 471.5 | 2.04× faster |
| integer operator.subtract | 1,024 elements, int64 | 511.1 | 249.9 | 2.05× faster |
| logical and | 3 elements | 285.3 | 139.3 | 2.05× faster |
| Output reuse: less | 512 × 3, float64 | 840.0 | 410.0 | 2.05× faster |
| Output reuse: less equal | 512 × 3, float64 | 840.0 | 410.0 | 2.05× faster |
| Array method: flatten | 1,024 elements | 361.0 | 176.2 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,969.5 | 960.5 | 2.05× faster |
| squeeze | 1 × 16 × 64 | 261.5 | 127.5 | 2.05× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| less equal | 3 elements | 290.1 | 140.9 | 2.06× faster |
| Output reuse: amin | 512 × 3, float64 | 9,800.0 | 4,755.0 | 2.06× faster |
| where | 1,024 elements | 1,153.0 | 559.1 | 2.06× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,872.0 | 5,259.5 | 2.07× faster |
| linspace: dtype=float64 | 512 samples | 3,690.0 | 1,785.0 | 2.07× faster |
| integer multiply | 1,024 elements, int64 | 836.1 | 404.3 | 2.07× faster |
| integer operator.add | 1,024 elements, int64 | 512.9 | 247.6 | 2.07× faster |
| nanmin | 1,024 elements, finite/NaN | 1,980.5 | 956.0 | 2.07× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 464.0 | 223.5 | 2.08× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| floor | 3 elements | 244.9 | 117.8 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 5,000.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| degrees | 3 elements | 255.8 | 122.5 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 7,700.0 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,020.0 | 965.0 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 7,300.0 | 2.10× faster |
| Output reuse: not equal | 512 × 3, float64 | 860.0 | 410.0 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,740.0 | 1,780.0 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 610.0 | 290.0 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,200.0 | 7,700.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,700.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| integer operator.power | 1,024 elements, int64 | 1,408.5 | 667.1 | 2.11× faster |
| ceil | 3 elements | 244.6 | 115.8 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,450.0 | 7,300.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,530.0 | 1,190.0 | 2.13× faster |
| copysign | 3 elements | 313.5 | 147.0 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,500.0 | 2.13× faster |
| integer operator.add | 3 elements, int64 | 293.3 | 137.2 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 7,000.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,650.0 | 1,700.0 | 2.15× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,050.0 | 7,000.0 | 2.15× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 478.0 | 222.0 | 2.15× faster |
| operator.left shift | 3 elements | 290.5 | 134.8 | 2.16× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 1,600.0 | 2.16× faster |
| Output reuse: isfinite | 8 × 3, float64 | 270.0 | 125.0 | 2.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 7,400.0 | 2.16× faster |
| rad2deg | 3 elements | 265.0 | 122.5 | 2.16× faster |
| full like | 1,024 elements | 880.5 | 407.0 | 2.16× faster |
| integer operator.subtract | 3 elements, int64 | 283.9 | 131.2 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 300.0 | 2.17× faster |
| linalg.norm | 1,024 elements | 1,260.6 | 581.1 | 2.17× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 170.0 | 2.18× faster |
| operator.floordiv | 3 elements | 298.0 | 136.7 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,100.0 | 1,420.0 | 2.18× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,310.0 | 600.0 | 2.18× faster |
| logical not | 3 elements | 246.4 | 112.8 | 2.18× faster |
| normalize | 1,024 elements | 2,083.6 | 951.8 | 2.19× faster |
| arccos | 3 elements | 249.9 | 113.8 | 2.20× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 615.0 | 280.0 | 2.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,155.0 | 980.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| Output reuse: isnan | 8 × 3, float64 | 265.0 | 120.0 | 2.21× faster |
| integer operator.multiply | 3 elements, int64 | 302.6 | 136.9 | 2.21× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: amax | 512 × 3, float64 | 9,820.0 | 4,440.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| around.decimals | 3 elements | 1,625.5 | 734.0 | 2.21× faster |
| operator.right shift | 3 elements | 280.0 | 126.4 | 2.22× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,886.5 | 851.0 | 2.22× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,894.5 | 852.5 | 2.22× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,360.0 | 1,060.0 | 2.23× faster |
| shape | 3 elements | 177.0 | 79.5 | 2.23× faster |
| where(condition): 1d | 8 elements | 290.0 | 130.0 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 283.7 | 127.1 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,800.0 | 1,700.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| integer operator.multiply | 1,024 elements, int64 | 819.9 | 366.4 | 2.24× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 210.0 | 2.24× faster |
| integer operator.bitwise or | 3 elements, int64 | 298.2 | 133.0 | 2.24× faster |
| result type | 1,024 elements | 160.8 | 71.6 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 899.9 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 360.0 | 160.0 | 2.25× faster |
| Output reuse: negative | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| operator.xor | 3 elements | 298.2 | 131.8 | 2.26× faster |
| integer negative | 1,024 elements, int64 | 433.8 | 191.6 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 750.0 | 2.27× faster |
| copy | 1,024 elements | 529.0 | 233.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| shape | 1,024 elements | 178.5 | 78.5 | 2.27× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 291.6 | 127.9 | 2.28× faster |
| tan | 3 elements | 245.9 | 107.8 | 2.28× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Output reuse: sqrt | 8 × 3, float64 | 275.0 | 120.0 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 284.9 | 124.3 | 2.29× faster |
| Array method: all | 1,024 elements | 1,196.6 | 521.6 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: transpose axes | 512 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| integer operator.power | 3 elements, int64 | 283.5 | 123.5 | 2.30× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 690.0 | 300.0 | 2.30× faster |
| integer operator.less equal | 3 elements, int64 | 286.4 | 124.3 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 298.9 | 129.6 | 2.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 1,900.0 | 2.32× faster |
| round.decimals | 3 elements | 1,661.0 | 716.0 | 2.32× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 280.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,850.0 | 2.32× faster |
| invert | 3 elements | 242.8 | 104.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: abs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 299.9 | 2.33× faster |
| bitwise invert | 3 elements | 243.6 | 104.3 | 2.34× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 303.0 | 129.5 | 2.34× faster |
| ones like | 1,024 elements | 1,046.5 | 447.0 | 2.34× faster |
| integer minimum | 3 elements, int64 | 265.3 | 113.3 | 2.34× faster |
| sin | 3 elements | 252.0 | 107.6 | 2.34× faster |
| concatenate | 3 elements | 476.5 | 203.0 | 2.35× faster |
| integer operator.equal | 3 elements, int64 | 289.0 | 123.1 | 2.35× faster |
| transpose | 16 × 64 | 291.5 | 124.0 | 2.35× faster |
| copy | 3 elements | 355.0 | 151.0 | 2.35× faster |
| bitwise not | 3 elements | 245.1 | 104.2 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.greater | 3 elements, int64 | 291.1 | 123.3 | 2.36× faster |
| reshape | 1,024 elements | 460.5 | 195.0 | 2.36× faster |
| integer positive | 3 elements, int64 | 247.2 | 104.6 | 2.36× faster |
| result type | 3 elements | 161.5 | 68.1 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,140.0 | 480.0 | 2.38× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,988.0 | 23,547.5 | 2.38× faster |
| Arguments: interp period | 512 elements | 11,780.0 | 4,950.0 | 2.38× faster |
| integer absolute | 3 elements, int64 | 259.3 | 108.8 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,150.0 | 3,000.0 | 2.38× faster |
| integer abs | 3 elements, int64 | 246.3 | 103.3 | 2.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 835.0 | 350.0 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,545.0 | 5,255.0 | 2.39× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,014.5 | 424.5 | 2.39× faster |
| integer maximum | 3 elements, int64 | 269.5 | 112.5 | 2.40× faster |
| isclose | 1,024 elements | 11,042.0 | 4,607.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 999.9 | 2.40× faster |
| prod | 1,024 elements | 2,176.0 | 904.0 | 2.41× faster |
| Output reuse: divide | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,160.0 | 480.0 | 2.42× faster |
| bincount | 3 elements | 279.0 | 115.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,650.0 | 1,500.0 | 2.43× faster |
| linspace: retstep=True | 512 samples | 3,240.0 | 1,330.0 | 2.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,170.0 | 480.0 | 2.44× faster |
| integer negative | 3 elements, int64 | 255.0 | 104.6 | 2.44× faster |
| cos | 3 elements | 254.5 | 104.2 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| integer operator.less | 3 elements, int64 | 301.1 | 122.9 | 2.45× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 155.0 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| frombuffer.offset | 3 elements | 357.0 | 145.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| maximum | 3 elements | 271.1 | 109.9 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,050.0 | 6,100.0 | 2.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,460.0 | 590.0 | 2.47× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,015.0 | 410.0 | 2.48× faster |
| transpose | 1 × 3 | 307.0 | 124.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,850.0 | 6,400.0 | 2.48× faster |
| absolute | 3 elements | 247.1 | 99.7 | 2.48× faster |
| integer operator.positive | 1,024 elements, int64 | 460.7 | 185.8 | 2.48× faster |
| array equal | 1,024 elements | 1,396.0 | 560.5 | 2.49× faster |
| minimum | 3 elements | 285.0 | 114.4 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 5,900.0 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 249.5 | 100.1 | 2.49× faster |
| positive | 3 elements | 262.8 | 105.4 | 2.49× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| integer operator.negative | 1,024 elements, int64 | 469.3 | 187.6 | 2.50× faster |
| frombuffer.offset | 1,024 elements | 364.0 | 145.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,100.0 | 6,400.0 | 2.52× faster |
| integer positive | 1,024 elements, int64 | 461.0 | 182.9 | 2.52× faster |
| array equiv | 1,024 elements | 1,590.5 | 631.0 | 2.52× faster |
| bool | scalar 3 | 193.0 | 76.5 | 2.52× faster |
| bool | scalar 1,024 | 193.0 | 76.5 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,150.0 | 6,400.0 | 2.52× faster |
| 2D vector absolute value | pre-existing rows | 251.4 | 99.5 | 2.53× faster |
| sqrt | 3 elements | 246.1 | 97.4 | 2.53× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| linspace: dtype=bool | 512 samples | 4,135.0 | 1,630.0 | 2.54× faster |
| abs | 3 elements | 253.4 | 99.8 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 5,900.0 | 2.54× faster |
| negative | 3 elements | 247.2 | 97.2 | 2.54× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 758.0 | 298.0 | 2.54× faster |
| count nonzero | 3 elements | 248.5 | 97.5 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,550.0 | 6,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,303.5 | 1,683.5 | 2.56× faster |
| Output reuse: sum | 512 × 3, float64 | 4,300.0 | 1,680.0 | 2.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 640.0 | 250.0 | 2.56× faster |
| column stack | 1,024 elements | 2,358.5 | 920.5 | 2.56× faster |
| Output reuse: add | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: subtract | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| unravel index | 3 elements | 551.0 | 215.0 | 2.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,590.0 | 620.0 | 2.56× faster |
| sign | 3 elements | 261.4 | 101.9 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,650.0 | 6,100.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,800.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| concatenate | 1,024 elements | 986.0 | 383.0 | 2.57× faster |
| Output reuse: vecdot | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Arguments: index range | 512 × 3, float64 | 18,050.0 | 6,970.0 | 2.59× faster |
| arange | 1,024 elements | 515.9 | 198.7 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| linspace: dtype=int64 | 512 samples | 4,270.0 | 1,640.0 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 900.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,600.0 | 2.62× faster |
| where(condition): 1d | 512 elements | 1,220.0 | 465.0 | 2.62× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,890.0 | 720.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 400.0 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,700.0 | 2.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,700.0 | 2.63× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 190.0 | 2.63× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,125.0 | 425.0 | 2.65× faster |
| atleast 1d | 1,024 elements | 238.5 | 90.0 | 2.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,650.0 | 2,500.0 | 2.66× faster |
| fliplr | 3 elements | 279.5 | 105.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,700.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| fliplr | 1,024 elements | 280.5 | 105.0 | 2.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,500.0 | 2.68× faster |
| atleast 1d | 3 elements | 240.0 | 89.5 | 2.68× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,640.0 | 610.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| integer operator.absolute | 3 elements, int64 | 262.3 | 97.2 | 2.70× faster |
| diagonal | 32 × 32 | 506.0 | 187.5 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 350.0 | 2.71× faster |
| integer operator.negative | 3 elements, int64 | 273.6 | 100.6 | 2.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| Output reuse: argmax | 8 × 3, float64 | 680.0 | 250.0 | 2.72× faster |
| arange | 3 elements | 286.2 | 105.0 | 2.73× faster |
| reshape | 3 elements | 491.0 | 180.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 2,300.0 | 2.74× faster |
| diagonal | 1 × 3 | 509.5 | 186.0 | 2.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,350.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,087.5 | 10,576.5 | 2.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,150.0 | 1,500.0 | 2.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,600.0 | 1,300.0 | 2.77× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,080.0 | 390.0 | 2.77× faster |
| Array method: prod | 3 elements | 489.0 | 176.5 | 2.77× faster |
| integer divide | 1,024 elements, int64 | 1,743.6 | 628.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,700.0 | 2.78× faster |
| atleast 2d | 1,024 elements | 408.5 | 146.5 | 2.79× faster |
| divmod | 3 elements | 647.4 | 232.1 | 2.79× faster |
| atleast 2d | 3 elements | 411.5 | 147.5 | 2.79× faster |
| take | 1,024 elements | 2,630.0 | 942.0 | 2.79× faster |
| 2D vector addition | indexed row, tuple as left operand | 572.8 | 204.6 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 999.9 | 2.80× faster |
| 3D vector unary plus | pre-existing rows | 272.6 | 97.3 | 2.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,350.0 | 2.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,700.0 | 2.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,342.5 | 1,535.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D vector unary plus | pre-existing rows | 275.3 | 97.1 | 2.84× faster |
| unravel index | 1,024 elements | 1,977.0 | 694.5 | 2.85× faster |
| flip | 3 elements | 377.5 | 132.5 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 564.6 | 197.4 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 795.0 | 277.5 | 2.86× faster |
| Output reuse: var | 512 × 3, float64 | 13,305.0 | 4,640.0 | 2.87× faster |
| flip | 1,024 elements | 380.5 | 132.5 | 2.87× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,138.0 | 744.0 | 2.87× faster |
| 3D vector addition | indexed row, tuple as right operand | 577.5 | 200.9 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 400.0 | 2.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 580.6 | 201.7 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| diag | 32 elements | 1,076.5 | 373.5 | 2.88× faster |
| Array method: min | 3 elements | 459.3 | 159.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| integer operator.invert | 3 elements, int64 | 273.9 | 94.7 | 2.89× faster |
| allclose | 1,024 elements | 12,254.0 | 4,236.5 | 2.89× faster |
| int64 | scalar 1,024 | 217.0 | 75.0 | 2.89× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 583.1 | 201.3 | 2.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,760.1 | 607.5 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 999.9 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,660.0 | 570.0 | 2.91× faster |
| int64 | scalar 3 | 218.5 | 75.0 | 2.91× faster |
| Arguments: index range | 8 × 3, float64 | 1,355.0 | 465.0 | 2.91× faster |
| sort | 1,024 elements, non-monotonic, repeated | 12,072.5 | 4,139.0 | 2.92× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 574.5 | 196.9 | 2.92× faster |
| Array method: any | 3 elements | 807.5 | 276.5 | 2.92× faster |
| outer | 1,024 elements | 7,189.0 | 2,458.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| integer true divide | 1,024 elements, int64 | 1,838.1 | 627.6 | 2.93× faster |
| squeeze | 1 × 3 | 269.5 | 92.0 | 2.93× faster |
| nonzero | 3 elements | 444.0 | 151.5 | 2.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,350.0 | 2.94× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 277.5 | 94.5 | 2.94× faster |
| Output reuse: argmin | 8 × 3, float64 | 705.0 | 240.0 | 2.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,450.0 | 2.94× faster |
| intp | scalar 1,024 | 220.5 | 75.0 | 2.94× faster |
| random.rand | 3 elements | 443.0 | 150.5 | 2.94× faster |
| 2D vector addition | indexed row, tuple as right operand | 555.9 | 188.8 | 2.94× faster |
| integer operator.positive | 3 elements, int64 | 271.5 | 92.1 | 2.95× faster |
| 3D vector addition | indexed row, tuple as left operand | 587.6 | 198.4 | 2.96× faster |
| array equiv | 3 elements | 1,160.5 | 391.5 | 2.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 591.3 | 199.1 | 2.97× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,190.0 | 1,410.0 | 2.97× faster |
| intp | scalar 3 | 223.0 | 75.0 | 2.97× faster |
| Output reuse: clip | 8 × 3, float64 | 1,310.0 | 440.0 | 2.98× faster |
| matmul | 1,024 elements | 982.3 | 329.7 | 2.98× faster |
| 3D vector negation | pre-existing rows | 277.7 | 93.1 | 2.98× faster |
| Arguments: var correction | 512 × 3, float64 | 14,170.0 | 4,735.0 | 2.99× faster |
| Array method: max | 3 elements | 474.7 | 158.5 | 2.99× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,090.0 | 4,700.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,740.0 | 580.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: searchsorted right | 8 elements | 660.0 | 220.0 | 3.00× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,020.0 | 340.0 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| array equal | 3 elements | 964.5 | 321.5 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 900.0 | 299.9 | 3.00× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 597.3 | 198.9 | 3.00× faster |
| linspace: endpoint=False | 512 samples | 3,235.0 | 1,070.0 | 3.02× faster |
| Array method: astype | 1,024 elements | 651.7 | 215.5 | 3.02× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,330.0 | 4,735.0 | 3.03× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,550.0 | 840.0 | 3.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D vector negation | pre-existing rows | 280.5 | 91.9 | 3.05× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 573.6 | 187.9 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 900.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| eye | 32 × 32 | 1,072.0 | 349.5 | 3.07× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,420.0 | 1,440.0 | 3.07× faster |
| Output reuse: greater | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 558.4 | 181.3 | 3.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,595.0 | 840.0 | 3.09× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,640.0 | 530.0 | 3.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 495.6 | 159.9 | 3.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 999.9 | 3.10× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,055.0 | 4,530.0 | 3.10× faster |
| diag | 3 elements | 844.5 | 272.0 | 3.10× faster |
| Output reuse: std | 512 × 3, float64 | 13,855.0 | 4,460.0 | 3.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 587.5 | 189.1 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| sort | 3 elements, non-monotonic | 627.0 | 201.5 | 3.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| squared distance | 1,024 elements | 1,410.4 | 452.1 | 3.12× faster |
| eye | 2 × 2 | 770.0 | 246.5 | 3.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,975.0 | 630.0 | 3.13× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 583.7 | 185.9 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,520.0 | 800.0 | 3.15× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,610.0 | 510.0 | 3.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 950.0 | 3.16× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,410.5 | 2,029.0 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 950.0 | 300.0 | 3.17× faster |
| where(condition): 2d | 512 × 2 | 4,750.0 | 1,500.0 | 3.17× faster |
| Arguments: reshape copy | 8 × 3, float64 | 760.0 | 240.0 | 3.17× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,883.0 | 593.0 | 3.18× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 38,590.0 | 12,143.5 | 3.18× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,780.0 | 560.0 | 3.18× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,610.0 | 820.0 | 3.18× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,020.0 | 320.0 | 3.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 2,100.0 | 3.19× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 609.8 | 191.1 | 3.19× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,885.0 | 590.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 500.0 | 3.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 250.0 | 3.20× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,100.0 | 2,210.0 | 3.21× faster |
| vstack | 1,024 elements | 2,016.0 | 627.5 | 3.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| isneginf | 1,024 elements | 1,450.0 | 450.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,950.0 | 3.23× faster |
| Output reuse: less equal | 8 × 3, float64 | 420.0 | 130.0 | 3.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 616.9 | 190.5 | 3.24× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,897.0 | 583.0 | 3.25× faster |
| Array method: sum | 1,024 elements | 673.7 | 206.5 | 3.26× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,400.0 | 3.26× faster |
| trace | 32 × 32 | 811.5 | 248.5 | 3.27× faster |
| Arguments: std correction | 512 × 3, float64 | 14,810.0 | 4,530.0 | 3.27× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,300.0 | 3.27× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 320.0 | 3.28× faster |
| vstack | 3 elements | 1,421.5 | 433.0 | 3.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,970.0 | 600.0 | 3.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 3,400.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,000.0 | 3.30× faster |
| operator.matmul | 1,024 elements | 954.0 | 289.0 | 3.30× faster |
| determinant | 32 × 32 | 6,461.0 | 1,955.1 | 3.30× faster |
| linalg.det | 32 × 32 | 6,431.8 | 1,945.3 | 3.31× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 130.0 | 3.31× faster |
| Output reuse: less | 8 × 3, float64 | 430.0 | 130.0 | 3.31× faster |
| matmul | 3 elements | 532.7 | 160.6 | 3.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 700.0 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 999.9 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 999.9 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 240.0 | 3.33× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,170.0 | 4,550.0 | 3.33× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,870.0 | 560.0 | 3.34× faster |
| diff | 3 elements | 1,382.5 | 414.0 | 3.34× faster |
| Arguments: unique equal nan | 512 elements | 8,490.0 | 2,535.0 | 3.35× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,260.0 | 1,270.0 | 3.35× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 863.5 | 257.0 | 3.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| repeat | 1,024 elements | 1,861.5 | 551.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,324.4 | 1,277.7 | 3.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,400.0 | 1,300.0 | 3.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,320.0 | 390.0 | 3.38× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 467.4 | 137.8 | 3.39× faster |
| diff | 1,024 elements | 1,674.0 | 493.0 | 3.40× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: take clip | 8 × 3, float64 | 750.0 | 220.0 | 3.41× faster |
| all | 1,024 elements | 1,679.4 | 489.5 | 3.43× faster |
| integer true divide | 3 elements, int64 | 576.1 | 167.8 | 3.43× faster |
| 2D vector subtraction | existing row, tuple as left operand | 471.6 | 137.3 | 3.43× faster |
| column stack | 3 elements | 1,482.0 | 431.0 | 3.44× faster |
| trace | 1 × 3 | 801.5 | 233.0 | 3.44× faster |
| 3D vector addition | existing row, tuple as left operand | 495.6 | 143.9 | 3.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 450.0 | 3.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 900.0 | 3.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 900.0 | 3.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 900.0 | 3.44× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,100.0 | 3.45× faster |
| inner | 1,024 elements | 964.5 | 279.0 | 3.46× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 130.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D vector addition | existing row, tuple as right operand | 496.3 | 142.8 | 3.48× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 467.5 | 133.7 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 900.0 | 3.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| Array protocol: iter | 1,024 int64 elements | 19,477.0 | 5,548.6 | 3.51× faster |
| 2D vector subtraction | existing row, tuple as right operand | 486.5 | 138.2 | 3.52× faster |
| moveaxis | 1 × 3 | 1,734.0 | 492.5 | 3.52× faster |
| dot | 1,024 elements | 843.8 | 239.0 | 3.53× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 490.3 | 138.7 | 3.53× faster |
| 3D vector addition | existing row, tuple as right operand | 510.5 | 144.4 | 3.54× faster |
| moveaxis | 16 × 64 | 1,740.5 | 491.5 | 3.54× faster |
| rollaxis | 16 × 64 | 540.5 | 152.5 | 3.54× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,034.0 | 5,646.0 | 3.55× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 467.7 | 131.8 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 900.0 | 3.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 900.0 | 3.56× faster |
| rollaxis | 1 × 3 | 540.5 | 152.0 | 3.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,235.0 | 1,190.0 | 3.56× faster |
| vecdot | 3 elements | 479.5 | 134.5 | 3.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 485.9 | 136.1 | 3.57× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| integer operator.matmul | 3 elements, int64 | 496.4 | 138.8 | 3.58× faster |
| Array protocol: iter | 3 int64 elements | 409.4 | 114.4 | 3.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 950.0 | 3.58× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 120.0 | 3.58× faster |
| empty like | 1,024 elements | 441.0 | 123.0 | 3.59× faster |
| positive | 1,024 elements | 690.2 | 192.5 | 3.59× faster |
| fromiter | 1,024 elements | 14,394.0 | 4,004.5 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| stack | 1,024 elements | 1,957.3 | 543.1 | 3.60× faster |
| ravel multi index | 3 elements | 649.5 | 180.0 | 3.61× faster |
| 2D vector addition | existing row, tuple as left operand | 493.9 | 135.9 | 3.63× faster |
| 3D vector subtraction | existing row, tuple as left operand | 505.0 | 138.9 | 3.64× faster |
| Arguments: fromiter count | 512 Python integers | 7,505.0 | 2,050.0 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,100.0 | 300.0 | 3.67× faster |
| broadcast arrays | 3 elements | 867.5 | 236.5 | 3.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 975.0 | 265.0 | 3.68× faster |
| Output reuse: mean | 512 × 3, float64 | 5,610.0 | 1,520.0 | 3.69× faster |
| ix  | 3 elements | 1,513.6 | 409.8 | 3.69× faster |
| broadcast arrays | 1,024 elements | 870.5 | 235.5 | 3.70× faster |
| nonzero | 1,024 elements | 3,128.5 | 841.0 | 3.72× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 512.8 | 137.8 | 3.72× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 874.0 | 234.5 | 3.73× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 508.1 | 136.2 | 3.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| rad2deg | 1,024 elements | 1,222.8 | 326.0 | 3.75× faster |
| interp.unordered | 1,024 elements | 42,307.0 | 11,279.0 | 3.75× faster |
| 3D vector subtraction | existing row, tuple as right operand | 522.7 | 139.3 | 3.75× faster |
| integer divide | 3 elements, int64 | 607.9 | 161.4 | 3.77× faster |
| Output reuse: prod | 512 × 3, float64 | 4,075.0 | 1,080.0 | 3.77× faster |
| identity | 32 × 32 | 1,411.5 | 374.0 | 3.77× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 450.0 | 3.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 450.0 | 3.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 950.0 | 250.0 | 3.80× faster |
| isposinf | 1,024 elements | 1,726.5 | 453.5 | 3.81× faster |
| squared length | 1,024 elements | 878.4 | 230.2 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,935.0 | 1,555.0 | 3.82× faster |
| Output reuse: stack | 8 × 3, float64 | 1,680.0 | 440.0 | 3.82× faster |
| ix  | 1,024 elements | 1,605.8 | 420.1 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,450.0 | 900.0 | 3.83× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,150.0 | 300.0 | 3.83× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,575.0 | 670.0 | 3.84× faster |
| cross | 1,024 × 3 | 17,108.0 | 4,450.4 | 3.84× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,759.5 | 456.5 | 3.85× faster |
| meshgrid | two 32-element vectors | 7,679.0 | 1,984.5 | 3.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,900.0 | 2,800.0 | 3.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 522.9 | 133.7 | 3.91× faster |
| flatnonzero | 3 elements | 813.5 | 208.0 | 3.91× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 900.0 | 230.0 | 3.91× faster |
| Arguments: full like shape | 8 × 3, float64 | 940.0 | 240.0 | 3.92× faster |
| flatnonzero | 1,024 elements | 3,528.5 | 899.0 | 3.92× faster |
| Arguments: take clip | 512 × 3, float64 | 3,935.0 | 1,000.0 | 3.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 900.0 | 3.94× faster |
| degrees | 1,024 elements | 1,222.0 | 309.6 | 3.95× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 420.0 | 3.95× faster |
| distance | 1,024 elements | 1,957.7 | 495.1 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 915.0 | 230.0 | 3.98× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,122.5 | 281.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 850.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 600.0 | 4.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 900.0 | 4.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 400.0 | 100.0 | 4.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,440.0 | 360.0 | 4.00× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,915.0 | 1,720.0 | 4.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,040.0 | 755.0 | 4.03× faster |
| identity | 2 × 2 | 1,100.5 | 272.0 | 4.05× faster |
| broadcast shapes | 3 elements | 874.0 | 216.0 | 4.05× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,580.0 | 390.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,805.0 | 690.0 | 4.07× faster |
| Arguments: ones like shape | 8 × 3, float64 | 940.0 | 230.0 | 4.09× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,010.0 | 490.0 | 4.10× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 576.5 | 140.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| full like | 3 elements | 689.0 | 167.0 | 4.13× faster |
| Array protocol: repr | 1,024 int64 elements | 16,793.0 | 4,069.3 | 4.13× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,240.0 | 300.0 | 4.13× faster |
| full | 3 elements | 527.5 | 127.5 | 4.14× faster |
| interp.unordered | 3 elements | 716.5 | 173.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,450.0 | 350.0 | 4.14× faster |
| unique: return index | 512 elements | 13,755.0 | 3,310.0 | 4.16× faster |
| stack | 3 elements | 1,497.4 | 359.6 | 4.16× faster |
| cumsum | 1,024 elements | 4,276.5 | 1,022.0 | 4.18× faster |
| where | 3 elements | 540.0 | 128.9 | 4.19× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 12,150.0 | 2,900.0 | 4.19× faster |
| integer operator.true divide | 3 elements, int64 | 581.6 | 138.5 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,486.0 | 14,567.5 | 4.22× faster |
| take | 3 elements | 683.5 | 161.5 | 4.23× faster |
| operator.matmul | 3 elements | 511.0 | 120.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 190.0 | 4.26× faster |
| repeat | 3 elements | 639.5 | 150.0 | 4.26× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 38,265.5 | 8,957.5 | 4.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,925.0 | 450.0 | 4.28× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,162.0 | 9,610.0 | 4.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,400.0 | 1,260.0 | 4.29× faster |
| searchsorted | 3 elements | 637.0 | 148.5 | 4.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 430.0 | 4.30× faster |
| interp | 3 elements | 712.0 | 165.0 | 4.32× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,435.0 | 330.0 | 4.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,395.0 | 550.0 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,485.0 | 570.0 | 4.36× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,260.0 | 4.37× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,980.0 | 1,140.0 | 4.37× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,545.0 | 7,220.0 | 4.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| broadcast shapes | 1,024 elements | 893.0 | 203.5 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 250.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,690.0 | 380.0 | 4.45× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,980.0 | 670.0 | 4.45× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,780.0 | 400.0 | 4.45× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,370.0 | 530.0 | 4.47× faster |
| expand dims | 1,024 elements | 1,075.0 | 239.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 900.0 | 200.0 | 4.50× faster |
| argmax | 3 elements | 705.5 | 156.0 | 4.52× faster |
| Array method: mean | 1,024 elements | 1,759.0 | 388.5 | 4.53× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,155.0 | 6,880.0 | 4.53× faster |
| Output reuse: round | 8 × 3, float64 | 635.0 | 140.0 | 4.54× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 450.0 | 4.56× faster |
| hstack | 1,024 elements | 1,534.2 | 336.3 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,880.0 | 1,060.0 | 4.60× faster |
| expand dims | 3 elements | 1,066.0 | 230.5 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,850.0 | 400.0 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,800.0 | 6,010.0 | 4.63× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,950.0 | 1,070.0 | 4.63× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 51,651.5 | 11,108.0 | 4.65× faster |
| Output reuse: stack | 512 × 3, float64 | 4,570.0 | 980.0 | 4.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| nansum | 1,024 elements, finite/NaN | 4,481.0 | 957.0 | 4.68× faster |
| broadcast to | 1,024 elements | 1,573.5 | 336.0 | 4.68× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| Array method: all | 3 elements | 769.8 | 164.1 | 4.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,440.0 | 520.0 | 4.69× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,546.0 | 9,458.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| argmin | 3 elements | 693.5 | 147.0 | 4.72× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,590.0 | 760.0 | 4.72× faster |
| broadcast to | 3 elements | 1,579.5 | 333.5 | 4.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,275.9 | 269.2 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 950.0 | 200.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,723.5 | 780.0 | 4.77× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,580.0 | 330.0 | 4.79× faster |
| inner | 3 elements | 519.5 | 108.5 | 4.79× faster |
| fabs | 1,024 elements | 1,556.0 | 324.5 | 4.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,505.0 | 5,930.0 | 4.81× faster |
| Array method: any | 1,024 elements | 1,327.0 | 276.0 | 4.81× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,795.0 | 370.0 | 4.85× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,975.0 | 2,040.0 | 4.89× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,615.0 | 330.0 | 4.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,995.0 | 2,030.0 | 4.92× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,005.0 | 610.0 | 4.93× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,700.0 | 750.0 | 4.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,995.0 | 400.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| around | 3 elements | 730.5 | 145.5 | 5.02× faster |
| split | 1,024 elements | 4,614.0 | 915.0 | 5.04× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,590.0 | 710.0 | 5.06× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,010.0 | 990.0 | 5.06× faster |
| 2D vector cross product | pre-existing rows | 374.2 | 73.7 | 5.08× faster |
| sum | 1,024 elements | 1,120.5 | 219.9 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 450.0 | 5.11× faster |
| Array method: sum | 3 elements | 450.6 | 88.0 | 5.12× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 460.0 | 5.13× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,755.0 | 5,200.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 620.0 | 120.0 | 5.17× faster |
| array | 1,024 elements | 22,160.5 | 4,277.2 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,340.0 | 450.0 | 5.20× faster |
| argsort | 3 elements, non-monotonic | 857.5 | 163.5 | 5.24× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,590.0 | 5,450.0 | 5.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,060.0 | 580.0 | 5.28× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,680.0 | 5,430.0 | 5.28× faster |
| indices | 32 × 32 | 2,555.0 | 479.5 | 5.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,890.0 | 4,670.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| array split | 1,024 elements | 4,494.0 | 836.5 | 5.37× faster |
| array split | 3 elements | 3,750.5 | 697.0 | 5.38× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,830.0 | 4,975.0 | 5.39× faster |
| meshgrid | two 3-element vectors | 7,538.0 | 1,384.5 | 5.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| Output reuse: amin | 8 × 3, float64 | 1,315.0 | 240.0 | 5.48× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,320.0 | 240.0 | 5.50× faster |
| interp | 1,024 elements | 5,100.0 | 926.0 | 5.51× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,765.0 | 4,635.0 | 5.56× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,920.0 | 1,060.0 | 5.58× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,740.0 | 490.0 | 5.59× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,380.0 | 4,715.0 | 5.59× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 170.0 | 5.65× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 170.0 | 5.65× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,390.0 | 600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 170.0 | 5.71× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 140.0 | 5.71× faster |
| Array method: mean | 3 elements | 1,505.0 | 263.0 | 5.72× faster |
| zeros like | 1,024 elements | 992.3 | 173.2 | 5.73× faster |
| dot | 3 elements | 407.1 | 70.8 | 5.75× faster |
| deg2rad | 1,024 elements | 1,217.4 | 211.7 | 5.75× faster |
| split | 3 elements | 4,330.0 | 752.5 | 5.75× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,158.5 | 1,240.5 | 5.77× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,685.0 | 4,430.0 | 5.80× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 285.0 | 5.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,350.0 | 400.0 | 5.88× faster |
| round | 3 elements | 634.4 | 106.9 | 5.93× faster |
| cumsum | 3 elements | 891.0 | 149.5 | 5.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,400.0 | 400.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| zeros like: dtype=bool | 512 elements | 870.0 | 145.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 165.0 | 6.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,200.0 | 200.0 | 6.00× faster |
| 3D vector dot product | pre-existing rows | 430.2 | 71.4 | 6.03× faster |
| radians | 1,024 elements | 1,293.5 | 212.0 | 6.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,450.0 | 400.0 | 6.13× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,227.5 | 199.5 | 6.15× faster |
| 2D vector dot product | pre-existing rows | 449.8 | 73.1 | 6.15× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 130.0 | 6.15× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,366.5 | 221.5 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 130.0 | 6.23× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,635.0 | 260.0 | 6.29× faster |
| ones like | 3 elements | 828.0 | 130.5 | 6.34× faster |
| Output reuse: prod | 8 × 3, float64 | 1,180.0 | 185.0 | 6.38× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,150.0 | 180.0 | 6.39× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,150.0 | 180.0 | 6.39× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,150.0 | 180.0 | 6.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,935.0 | 300.0 | 6.45× faster |
| isneginf | 3 elements | 910.0 | 141.0 | 6.45× faster |
| Arguments: unique options | 512 elements | 22,535.0 | 3,465.0 | 6.50× faster |
| unique: return index, return counts, return inverse | 512 elements | 23,430.0 | 3,600.0 | 6.51× faster |
| Output reuse: logical or | 8 × 3, float64 | 980.0 | 150.0 | 6.53× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 298,989.0 | 45,534.0 | 6.57× faster |
| diagflat | 32 elements | 2,861.0 | 435.5 | 6.57× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,695.0 | 410.0 | 6.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: take | 8 × 3, float64 | 1,060.0 | 160.0 | 6.62× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,850.0 | 430.0 | 6.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 300.0 | 6.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 300.0 | 6.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,350.0 | 500.0 | 6.70× faster |
| Arguments: interp period | 8 elements | 6,200.0 | 920.0 | 6.74× faster |
| random.uniform | 3 elements | 1,271.0 | 188.5 | 6.74× faster |
| prod | 3 elements | 924.5 | 137.0 | 6.75× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,675.0 | 2,440.0 | 6.83× faster |
| mean | 1,024 elements | 1,886.5 | 274.0 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 450.0 | 6.89× faster |
| any | 3 elements | 1,193.5 | 173.0 | 6.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,450.0 | 500.0 | 6.90× faster |
| unique: return index | 8 elements | 2,905.0 | 420.0 | 6.92× faster |
| Output reuse: any | 8 × 3, float64 | 1,250.0 | 180.0 | 6.94× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,659.5 | 2,088.5 | 7.02× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,300.0 | 185.0 | 7.03× faster |
| ptp | 3 elements | 1,469.0 | 207.0 | 7.10× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,140.0 | 160.0 | 7.12× faster |
| outer | 3 elements | 1,268.0 | 176.5 | 7.18× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,915.0 | 1,795.0 | 7.19× faster |
| squared length | 3 elements | 441.9 | 61.2 | 7.22× faster |
| tile | 1,024 elements | 2,306.0 | 319.0 | 7.23× faster |
| Output reuse: all | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| linspace: dtype=int64 | 8 samples | 3,420.0 | 470.0 | 7.28× faster |
| ones | 3 elements | 632.4 | 86.7 | 7.29× faster |
| 3D vector squared length | pre-existing rows | 446.0 | 61.1 | 7.30× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 1,700.0 | 7.35× faster |
| argwhere | 1,024 elements | 5,738.8 | 779.1 | 7.37× faster |
| 2D vector squared length | pre-existing rows | 441.4 | 59.8 | 7.38× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,643.0 | 222.0 | 7.40× faster |
| interp.periodic | 3 elements | 6,234.0 | 839.5 | 7.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,924.5 | 256.0 | 7.52× faster |
| clip | 3 elements | 1,251.0 | 166.0 | 7.54× faster |
| cumprod | 3 elements | 842.7 | 111.3 | 7.57× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 120.0 | 7.58× faster |
| hstack | 3 elements | 1,069.9 | 140.8 | 7.60× faster |
| diagflat | 3 elements | 2,542.5 | 334.5 | 7.60× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,305.5 | 171.5 | 7.61× faster |
| Arguments: index memoryview | 8 × 3, float64 | 990.0 | 130.0 | 7.62× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 140.0 | 7.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 13,250.0 | 1,730.0 | 7.66× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,600.0 | 1,645.0 | 7.66× faster |
| linspace: dtype=float64 | 8 samples | 3,000.0 | 390.0 | 7.69× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,350.0 | 1,600.0 | 7.72× faster |
| zeros like | 3 elements | 785.1 | 101.0 | 7.77× faster |
| isposinf | 3 elements | 1,126.5 | 144.0 | 7.82× faster |
| amax | 3 elements | 883.7 | 112.9 | 7.83× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 198,620.0 | 25,345.0 | 7.84× faster |
| var | 1,024 elements | 6,168.0 | 775.5 | 7.95× faster |
| Output reuse: take | 512 × 3, float64 | 3,510.0 | 440.0 | 7.98× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,341.5 | 168.0 | 7.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 300.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| std | 1,024 elements | 6,181.0 | 768.5 | 8.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,100.0 | 500.0 | 8.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 500.0 | 8.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 200.0 | 8.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 600.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,500.0 | 300.0 | 8.33× faster |
| amin | 3 elements | 883.0 | 105.9 | 8.34× faster |
| linspace: dtype=bool | 8 samples | 3,350.0 | 395.0 | 8.48× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,610.0 | 1,715.0 | 8.52× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,480.0 | 170.0 | 8.71× faster |
| indices | 2 × 2 | 1,773.5 | 203.0 | 8.74× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,120.0 | 240.0 | 8.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| linspace: retstep=True | 8 samples | 2,765.0 | 310.0 | 8.92× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,599.5 | 179.0 | 8.94× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,546.0 | 283.5 | 8.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,468.0 | 163.0 | 9.01× faster |
| sum | 3 elements | 908.8 | 100.2 | 9.07× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 140.0 | 9.07× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,820.0 | 200.0 | 9.10× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,820.0 | 200.0 | 9.10× faster |
| Output reuse: any | 512 × 3, float64 | 4,580.0 | 500.0 | 9.16× faster |
| roll | 1,024 elements | 4,054.5 | 442.0 | 9.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 800.0 | 9.38× faster |
| linspace: endpoint=False | 8 samples | 2,720.0 | 290.0 | 9.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 200.0 | 9.50× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,140.0 | 120.0 | 9.50× faster |
| linspace | 1,024 elements | 3,584.3 | 376.8 | 9.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| distance | 3 elements | 1,141.2 | 118.5 | 9.63× faster |
| 2D vector distance | pre-existing rows | 1,141.5 | 118.4 | 9.64× faster |
| any | 1,024 elements | 1,676.5 | 173.0 | 9.69× faster |
| 3D vector squared distance | pre-existing rows | 722.0 | 74.5 | 9.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| squared distance | 3 elements | 730.7 | 74.5 | 9.81× faster |
| 3D vector distance | pre-existing rows | 1,197.9 | 119.9 | 9.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,000.0 | 200.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 4,900.0 | 490.0 | 10.00× faster |
| 2D vector squared distance | pre-existing rows | 755.1 | 75.5 | 10.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,935.0 | 190.0 | 10.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 500.0 | 10.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,848.0 | 179.0 | 10.32× faster |
| all | 3 elements | 1,169.6 | 113.1 | 10.34× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,485.0 | 240.0 | 10.35× faster |
| random.randint | 3 elements | 2,569.5 | 247.0 | 10.40× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,500.0 | 240.0 | 10.42× faster |
| linalg.norm | 3 elements | 815.0 | 77.8 | 10.48× faster |
| 3D vector length (norm) | pre-existing rows | 859.5 | 81.8 | 10.51× faster |
| mean | 3 elements | 1,656.0 | 156.0 | 10.62× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,840.0 | 170.0 | 10.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| 2D vector length (norm) | pre-existing rows | 856.9 | 79.0 | 10.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 700.0 | 10.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,640.0 | 790.0 | 10.94× faster |
| linalg.det | 3 × 3 | 1,504.8 | 135.9 | 11.07× faster |
| determinant | 3 × 3 | 1,587.5 | 143.2 | 11.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,750.0 | 600.0 | 11.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 600.0 | 11.33× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,176.5 | 453.0 | 11.43× faster |
| Output reuse: var | 8 × 3, float64 | 5,470.0 | 470.0 | 11.64× faster |
| Output reuse: ptp | 512 × 3, float64 | 19,100.0 | 1,610.0 | 11.86× faster |
| tile | 3 elements | 1,751.5 | 146.0 | 12.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.0 | 600.0 | 12.08× faster |
| Output reuse: mean | 8 × 3, float64 | 2,325.0 | 190.0 | 12.24× faster |
| argwhere | 3 elements | 1,412.4 | 113.7 | 12.42× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,044.5 | 240.0 | 12.69× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 130.0 | 12.69× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,750.0 | 450.0 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,930.0 | 615.0 | 12.89× faster |
| unique: return counts | 8 elements | 5,030.0 | 390.0 | 12.90× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,660.0 | 980.0 | 12.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 500.0 | 13.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,925.0 | 660.0 | 13.52× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,710.0 | 200.0 | 13.55× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,040.0 | 150.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| nanmax | 3 elements, finite/NaN | 1,846.5 | 133.5 | 13.83× faster |
| Output reuse: std | 8 × 3, float64 | 5,810.0 | 420.0 | 13.83× faster |
| nanmin | 3 elements, finite/NaN | 1,842.5 | 131.5 | 14.01× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 26,217.5 | 1,859.0 | 14.10× faster |
| normalize | 3 elements | 1,301.8 | 91.7 | 14.20× faster |
| 3D vector normalization | pre-existing rows | 1,381.7 | 96.4 | 14.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 500.0 | 14.60× faster |
| unique: axis=0, return counts | 512 × 2 | 138,685.0 | 9,380.0 | 14.79× faster |
| 2D vector normalization | pre-existing rows | 1,390.0 | 93.9 | 14.80× faster |
| linspace | 3 elements | 2,784.1 | 184.9 | 15.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| roll | 3 elements | 4,364.0 | 284.5 | 15.34× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,895.0 | 510.0 | 15.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,250.0 | 400.0 | 15.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,400.0 | 400.0 | 16.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,795.0 | 360.0 | 16.10× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,500.0 | 400.0 | 16.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,550.0 | 400.0 | 16.38× faster |
| Arguments: unique options | 8 elements | 8,710.0 | 530.0 | 16.43× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 29,717.0 | 1,806.5 | 16.45× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 165,155.0 | 9,845.0 | 16.78× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,690.0 | 160.0 | 16.81× faster |
| Arguments: unique equal nan | 8 elements | 5,280.0 | 310.0 | 17.03× faster |
| Array protocol: contains | 3 int64 elements | 1,040.8 | 61.1 | 17.03× faster |
| Arguments: var correction | 8 × 3, float64 | 5,910.0 | 345.0 | 17.13× faster |
| unique: axis=0, return index | 512 × 2 | 155,810.0 | 8,985.0 | 17.34× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,950.0 | 400.0 | 17.38× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,107.5 | 176.5 | 17.61× faster |
| nansum | 3 elements, finite/NaN | 2,338.0 | 129.5 | 18.05× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,975.0 | 330.0 | 18.11× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,930.0 | 217.0 | 18.11× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,108.5 | 218.5 | 18.80× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,855.0 | 310.0 | 18.89× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,215.0 | 310.0 | 20.05× faster |
| Arguments: std correction | 8 × 3, float64 | 6,260.0 | 310.0 | 20.19× faster |
| unique | 3 elements | 4,900.0 | 192.2 | 25.49× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,780.0 | 660.0 | 26.94× faster |
| isclose | 3 elements | 8,330.5 | 300.0 | 27.77× faster |
| std | 3 elements | 5,338.0 | 158.0 | 33.78× faster |
| unique: axis=0, return index | 8 × 2 | 15,405.0 | 430.0 | 35.83× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,000.0 | 555.0 | 36.04× faster |
| unique: axis=0, return counts | 8 × 2 | 16,875.0 | 450.0 | 37.50× faster |
| var | 3 elements | 5,184.5 | 134.0 | 38.69× faster |
| allclose | 3 elements | 9,391.0 | 184.5 | 50.90× faster |
| 3D vector cross product | pre-existing rows | 10,226.0 | 109.5 | 93.39× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,082.0 | 249.0 | 100.73× faster |
| cross | 3 elements | 10,279.5 | 96.8 | 106.19× faster |
| Array protocol: repr | 3 int64 elements | 11,890.0 | 90.7 | 131.09× faster |
| coplanar | 4 points | 12,808.5 | 67.0 | 191.17× faster |
| coplanar | 1,024 points | 813,718.0 | 1,040.0 | 782.42× faster |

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

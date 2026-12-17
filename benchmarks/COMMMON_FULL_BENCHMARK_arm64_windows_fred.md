# nvarray common-path full benchmark (arm64, windows)

**Run started** 2026-12-16 17:33 Mountain Standard Time on **fred**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **1939/2125**
Median nvarray vs NumPy: **2.46× faster** · Average nvarray vs NumPy: **4.10× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 5,359.5 | 40,784.5 | 7.61× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,390.5 | 40,574.0 | 7.53× slower |
| Output reuse: nanmax across rows **NumPy wins** | 512 × 64, float64 | 12,294.5 | 91,945.5 | 7.48× slower |
| Output reuse: nanmin across rows **NumPy wins** | 512 × 64, float64 | 12,310.5 | 91,566.0 | 7.44× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,346.0 | 36,093.5 | 6.75× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,343.0 | 35,939.0 | 6.73× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,351.0 | 29,452.0 | 5.50× slower |
| Strided predicates: isposinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 13,523.5 | 41,594.5 | 3.08× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,874.5 | 18,053.0 | 3.07× slower |
| maximum **NumPy wins** | 1,024 elements | 518.1 | 1,490.5 | 2.88× slower |
| minimum **NumPy wins** | 1,024 elements | 519.2 | 1,488.8 | 2.87× slower |
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 16,010.0 | 41,505.5 | 2.59× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,780.5 | 14,475.0 | 2.50× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,000.0 | 2,400.0 | 2.40× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 17,196.0 | 41,111.5 | 2.39× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 840.0 | 2,000.0 | 2.38× slower |
| fmax **NumPy wins** | 1,024 elements | 577.0 | 1,372.5 | 2.38× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 850.0 | 2,010.0 | 2.36× slower |
| fmin.different **NumPy wins** | 1,024 elements | 519.0 | 1,209.5 | 2.33× slower |
| Column-major output: logical not **NumPy wins** | 128 × 256, float64, transposed | 10,595.5 | 23,553.5 | 2.22× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,400.0 | 2.18× slower |
| rint **NumPy wins** | 1,024 elements | 482.0 | 1,031.5 | 2.14× slower |
| trunc **NumPy wins** | 1,024 elements | 472.0 | 994.5 | 2.11× slower |
| Strided predicates: isneginf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 12,565.0 | 26,153.5 | 2.08× slower |
| Column-major output: logical xor **NumPy wins** | 128 × 256, float64, transposed | 19,548.0 | 39,880.5 | 2.04× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,200.0 | 2.00× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| fmin **NumPy wins** | 1,024 elements | 567.0 | 1,076.0 | 1.90× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,600.0 | 1.84× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,590.0 | 4,520.0 | 1.75× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 730.0 | 1,270.0 | 1.74× slower |
| searchsorted **NumPy wins** | 1,024 elements | 9,453.0 | 16,316.5 | 1.73× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 4,300.0 | 1.72× slower |
| right shift **NumPy wins** | 1,024 elements | 560.5 | 958.3 | 1.71× slower |
| Output reuse: nanmin along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 13,295.0 | 22,353.5 | 1.68× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,825.0 | 6,429.5 | 1.68× slower |
| Output reuse: nanmax along axis 0 **NumPy wins** | 512 × 64, float64, finite/NaN | 13,283.5 | 22,160.0 | 1.67× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 571.6 | 943.1 | 1.65× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 4,600.0 | 1.64× slower |
| Array method: min **NumPy wins** | 1,024 elements | 525.0 | 860.8 | 1.64× slower |
| Array method: max **NumPy wins** | 1,024 elements | 530.2 | 862.0 | 1.63× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 400.0 | 650.0 | 1.62× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 840.0 | 1,340.0 | 1.60× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 382.5 | 607.0 | 1.59× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 367.5 | 583.0 | 1.59× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,580.0 | 4,070.0 | 1.58× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 730.0 | 1,150.0 | 1.58× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,700.0 | 13,496.5 | 1.55× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 2,000.0 | 1.54× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 4,300.0 | 1.54× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 8,502.0 | 12,956.0 | 1.52× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 8,511.0 | 12,956.0 | 1.52× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 8,542.0 | 12,965.0 | 1.52× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 470.0 | 710.0 | 1.51× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,510.0 | 1.51× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 411.5 | 617.5 | 1.50× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 4,350.0 | 1.50× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 403.5 | 582.0 | 1.44× slower |
| copysign **NumPy wins** | 1,024 elements | 755.0 | 1,077.0 | 1.43× slower |
| divmod **NumPy wins** | 1,024 elements | 7,929.8 | 11,171.5 | 1.41× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,863.0 | 8,200.0 | 1.40× slower |
| logical xor **NumPy wins** | 1,024 elements | 949.1 | 1,322.4 | 1.39× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 3,550.0 | 1.39× slower |
| left shift **NumPy wins** | 1,024 elements | 532.1 | 736.8 | 1.38× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 5,913.5 | 8,182.0 | 1.38× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 840.0 | 1,160.0 | 1.38× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 840.0 | 1,150.0 | 1.37× slower |
| random.uniform **NumPy wins** | 1,024 elements | 4,744.0 | 6,479.5 | 1.37× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 3,500.0 | 1.35× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 3,500.0 | 1.35× slower |
| floor divide **NumPy wins** | 1,024 elements | 7,519.5 | 10,045.5 | 1.34× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,600.0 | 1.33× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,052.0 | 10,673.5 | 1.33× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 8,668.0 | 11,486.0 | 1.33× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 8,664.5 | 11,420.5 | 1.32× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,659.0 | 11,410.0 | 1.32× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 8,662.5 | 11,402.5 | 1.32× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,682.0 | 11,406.0 | 1.31× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,689.0 | 11,415.0 | 1.31× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 552.3 | 723.1 | 1.31× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 28,174.0 | 36,835.5 | 1.31× slower |
| logical not **NumPy wins** | 1,024 elements | 700.8 | 916.1 | 1.31× slower |
| logical and **NumPy wins** | 1,024 elements | 1,040.0 | 1,358.3 | 1.31× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 333.5 | 435.0 | 1.30× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, row-major output | 25,246.0 | 32,822.0 | 1.30× slower |
| isnan **NumPy wins** | 1,024 elements | 458.0 | 594.5 | 1.30× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 3,500.0 | 1.30× slower |
| integer remainder **NumPy wins** | 1,024 elements, int64 | 1,431.4 | 1,839.7 | 1.29× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 9,200.0 | 11,800.0 | 1.28× slower |
| integer mod **NumPy wins** | 1,024 elements, int64 | 1,438.0 | 1,840.0 | 1.28× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,667.6 | 2,129.3 | 1.28× slower |
| integer operator.remainder **NumPy wins** | 1,024 elements, int64 | 1,443.3 | 1,824.9 | 1.26× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 11,600.0 | 1.26× slower |
| Column-major output: logical or **NumPy wins** | 128 × 256, float64, transposed | 23,813.0 | 29,947.0 | 1.26× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,100.0 | 17,700.0 | 1.26× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 13,405.0 | 16,720.0 | 1.25× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 930.0 | 1,150.0 | 1.24× slower |
| Typed indices: unravel index **NumPy wins** | 1,024 indices, strided int64 matrix, C order | 3,825.0 | 4,724.0 | 1.24× slower |
| isfinite **NumPy wins** | 1,024 elements | 457.5 | 564.5 | 1.23× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 925.0 | 1,140.0 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 14,300.0 | 17,600.0 | 1.23× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 1,000.0 | 1,230.0 | 1.23× slower |
| isinf **NumPy wins** | 1,024 elements | 460.0 | 564.0 | 1.23× slower |
| integer floor divide **NumPy wins** | 1,024 elements, int64 | 1,437.2 | 1,735.5 | 1.21× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 335.5 | 403.5 | 1.20× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 12,820.0 | 15,410.0 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 17,600.0 | 1.20× slower |
| integer divmod **NumPy wins** | 1,024 elements, int64 | 1,940.6 | 2,316.3 | 1.19× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,900.0 | 11,800.0 | 1.19× slower |
| operator.divmod **NumPy wins** | 1,024 elements | 1,960.5 | 2,330.1 | 1.19× slower |
| operator.floordiv **NumPy wins** | 1,024 elements | 1,450.3 | 1,720.7 | 1.19× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 11,500.0 | 1.19× slower |
| round **NumPy wins** | 1,024 elements | 858.8 | 1,011.7 | 1.18× slower |
| in-place mod **NumPy wins** | 1,024 elements | 1,700.0 | 2,000.0 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 15,200.0 | 17,800.0 | 1.17× slower |
| bitwise not **NumPy wins** | 1,024 elements | 448.9 | 524.3 | 1.17× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 449.5 | 524.6 | 1.17× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,500.0 | 1.17× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 3,500.0 | 1.17× slower |
| 2D reflected XOR **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,400.0 | 1.17× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,600.0 | 1.16× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 2,265.0 | 2,630.0 | 1.16× slower |
| around **NumPy wins** | 1,024 elements | 900.0 | 1,044.5 | 1.16× slower |
| integer absolute **NumPy wins** | 1,024 elements, int64 | 452.1 | 522.2 | 1.16× slower |
| invert **NumPy wins** | 1,024 elements | 454.7 | 524.6 | 1.15× slower |
| signbit **NumPy wins** | 1,024 elements | 423.5 | 482.0 | 1.14× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 3,500.0 | 1.13× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 463.0 | 522.6 | 1.13× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 331.0 | 373.0 | 1.13× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 730.0 | 820.0 | 1.12× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 730.0 | 820.0 | 1.12× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 335.0 | 375.0 | 1.12× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 2,300.0 | 2,570.0 | 1.12× slower |
| integer operator.absolute **NumPy wins** | 1,024 elements, int64 | 467.8 | 520.9 | 1.11× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,550.0 | 13,915.0 | 1.11× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 740.0 | 820.0 | 1.11× slower |
| integer operator.invert **NumPy wins** | 1,024 elements, int64 | 468.3 | 515.5 | 1.10× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 341.0 | 375.0 | 1.10× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,961.0 | 12,017.0 | 1.10× slower |
| Strided predicates: isnan **NumPy wins** | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,530.5 | 2,755.0 | 1.09× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 500.1 | 535.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| bitwise or **NumPy wins** | 1,024 elements | 501.6 | 532.2 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,800.0 | 14,600.0 | 1.06× slower |
| 2D axis 1 sum **NumPy wins** | 48 × 64 source, int64, contiguous | 1,900.0 | 2,000.0 | 1.05× slower |
| bitwise and **NumPy wins** | 1,024 elements | 506.3 | 532.6 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,900.0 | 14,600.0 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 14,700.0 | 1.05× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 14,600.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 80.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 20,000.0 | 20,750.0 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,500.0 | 14,000.0 | 1.04× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,711.0 | 9,033.5 | 1.04× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 342.0 | 352.5 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,250.0 | 20,800.0 | 1.03× slower |
| divide **NumPy wins** | 1,024 elements | 520.0 | 532.3 | 1.02× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 6,860.0 | 7,010.0 | 1.02× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 460.0 | 470.0 | 1.02× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 470.0 | 480.0 | 1.02× slower |
| true divide **NumPy wins** | 1,024 elements | 521.8 | 531.8 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,750.0 | 14,000.0 | 1.02× slower |
| integer operator.bitwise or **NumPy wins** | 1,024 elements, int64 | 508.1 | 516.7 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,830.0 | 9,980.0 | 1.02× slower |
| operator.xor **NumPy wins** | 1,024 elements | 511.8 | 517.3 | 1.01× slower |
| integer greater **NumPy wins** | 1,024 elements, int64 | 455.5 | 459.5 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,849.7 | 6,908.6 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.2 | 51.6 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,862.3 | 6,914.8 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,862.0 | 5,902.0 | 1.01× slower |
| integer operator.bitwise and **NumPy wins** | 1,024 elements, int64 | 513.6 | 517.1 | 1.01× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 8,518.0 | 8,554.5 | 1.00× slower |
| integer equal **NumPy wins** | 1,024 elements, int64 | 464.9 | 466.5 | 1.00× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,715.5 | 8,717.0 | 1.00× slower |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,500.0 | same speed |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 14,500.0 | same speed |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 14,500.0 | same speed |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 14,000.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.1 | 51.1 | same speed |
| in-place right shift | 1,024 elements | 800.0 | 800.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| in-place left shift | 1,024 elements | 800.0 | 799.9 | 1.00× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,721.0 | 8,707.5 | 1.00× faster |
| arcsinh | 1,024 elements | 6,744.5 | 6,722.0 | 1.00× faster |
| integer less | 1,024 elements, int64 | 461.0 | 459.3 | 1.00× faster |
| logical or | 1,024 elements | 1,041.0 | 1,034.9 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 14,700.0 | 1.01× faster |
| log10 | 1,024 elements | 4,759.5 | 4,727.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 10,160.0 | 10,065.0 | 1.01× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,650.0 | 14,500.0 | 1.01× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 465.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,165.0 | 7,060.0 | 1.01× faster |
| integer greater equal | 1,024 elements, int64 | 462.6 | 455.2 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 5,100.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 14,700.0 | 1.02× faster |
| integer less equal | 1,024 elements, int64 | 469.2 | 459.3 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,900.0 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,900.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,250.0 | 11,000.0 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,700.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 8,100.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 8,000.0 | 1.03× faster |
| arctan2 | 1,024 elements | 8,694.0 | 8,480.9 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,090.0 | 6,905.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 8,950.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,190.0 | 6,020.0 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,300.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,390.0 | 11,020.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,210.0 | 5,040.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,700.0 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 8,600.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 200.6 | 193.7 | 1.04× faster |
| ptp | 1,024 elements | 1,745.5 | 1,684.0 | 1.04× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,510.0 | 5,310.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 5,100.0 | 1.04× faster |
| sinh | 1,024 elements | 4,958.0 | 4,766.5 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,390.0 | 4,220.0 | 1.04× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,515.0 | 4,340.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 11,100.0 | 1.04× faster |
| Output reuse: log | 512 × 3, float64 | 4,540.0 | 4,360.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,800.0 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 4,590.0 | 4,400.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 9,100.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,450.0 | 10,950.0 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 8,700.0 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 4,560.0 | 4,345.0 | 1.05× faster |
| log1p | 1,024 elements | 4,879.0 | 4,646.0 | 1.05× faster |
| Output reuse: cos | 512 × 3, float64 | 4,210.0 | 4,000.0 | 1.05× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Output reuse: exp | 512 × 3, float64 | 3,250.0 | 3,085.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,255.5 | 4,030.5 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,900.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 8,000.0 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 8,700.0 | 1.06× faster |
| Array method: tolist | 3 elements | 104.5 | 98.5 | 1.06× faster |
| integer not equal | 1,024 elements, int64 | 487.6 | 459.3 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,500.0 | 8,000.0 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 6,300.0 | 1.06× faster |
| arctan | 1,024 elements | 3,624.0 | 3,406.5 | 1.06× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,859.5 | 10,183.5 | 1.07× faster |
| sin | 1,024 elements | 4,138.0 | 3,877.6 | 1.07× faster |
| around.decimals | 1,024 elements | 2,207.5 | 2,064.0 | 1.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 2,100.0 | 1.07× faster |
| log2 | 1,024 elements | 3,145.0 | 2,935.0 | 1.07× faster |
| log | 1,024 elements | 3,165.5 | 2,951.5 | 1.07× faster |
| tan | 1,024 elements | 3,750.8 | 3,487.7 | 1.08× faster |
| Array method: tobytes | 3 elements | 84.4 | 78.4 | 1.08× faster |
| sin out | 512 elements | 2,750.0 | 2,550.0 | 1.08× faster |
| expm1 | 1,024 elements | 2,987.5 | 2,770.0 | 1.08× faster |
| integer operator.greater | 1,024 elements, int64 | 477.8 | 443.0 | 1.08× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,330.0 | 2,160.0 | 1.08× faster |
| integer operator.less equal | 1,024 elements, int64 | 478.4 | 442.6 | 1.08× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 3,700.0 | 1.08× faster |
| cos | 1,024 elements | 2,866.7 | 2,634.6 | 1.09× faster |
| integer operator.less | 1,024 elements, int64 | 482.4 | 443.0 | 1.09× faster |
| integer operator.equal | 1,024 elements, int64 | 483.2 | 442.7 | 1.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 2,100.0 | 1.10× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| exp | 1,024 elements | 2,315.0 | 2,102.5 | 1.10× faster |
| round.decimals | 1,024 elements | 2,291.0 | 2,078.5 | 1.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 4,600.0 | 1.11× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,710.0 | 1,540.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| integer operator.greater equal | 1,024 elements, int64 | 488.7 | 439.2 | 1.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 3,500.0 | 1.11× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 729.5 | 654.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,604.5 | 45,007.5 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 3,100.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 4,600.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 4,600.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,029.0 | 49,157.0 | 1.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 3,500.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 214.8 | 187.9 | 1.14× faster |
| integer operator.not equal | 1,024 elements, int64 | 507.9 | 443.1 | 1.15× faster |
| arccos | 1,024 elements | 4,601.7 | 4,009.4 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,461.4 | 1,271.3 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 115.0 | 100.0 | 1.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 4,500.0 | 1.16× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 796.5 | 689.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,553.0 | 9,938.6 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,400.0 | 1.17× faster |
| sign | 1,024 elements | 982.0 | 839.8 | 1.17× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,848.5 | 8,381.0 | 1.18× faster |
| Array method: reshape | 1,024 elements | 150.9 | 128.3 | 1.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 3,400.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 161.0 | 136.5 | 1.18× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,640.0 | 2,225.0 | 1.19× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,400.0 | 3,700.0 | 1.19× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 2,100.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 175.5 | 147.0 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,130.0 | 2,600.0 | 1.20× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 564.5 | 468.0 | 1.21× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 97,436.0 | 80,552.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 120.5 | 99.5 | 1.21× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 4,200.0 | 1.21× faster |
| hypot | 1,024 elements | 3,064.2 | 2,516.8 | 1.22× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,545.0 | 3,730.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 4,100.0 | 1.22× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,410.0 | 1,150.0 | 1.23× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| amin | 1,024 elements | 1,007.5 | 819.2 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 640.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Array method: transpose | 3 elements | 180.5 | 146.0 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,850.0 | 3,100.0 | 1.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,310.0 | 2,660.0 | 1.24× faster |
| amax | 1,024 elements | 1,018.7 | 817.9 | 1.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 1,600.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 750.0 | 600.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,175.0 | 20,140.0 | 1.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,255.0 | 20,135.0 | 1.25× faster |
| Output reuse: round | 512 × 3, float64 | 880.0 | 700.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 99.9 | 79.0 | 1.26× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 362.5 | 285.5 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 4,000.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 4,000.0 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| Array method: ravel | 3 elements | 101.1 | 78.8 | 1.28× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 350.0 | 1.29× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 350.0 | 1.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,850.0 | 20,100.0 | 1.29× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,890.0 | 20,090.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 1,550.0 | 1.29× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 405.0 | 310.0 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,656.5 | 35,704.5 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,337.5 | 39,084.0 | 1.31× faster |
| Array method: reshape | 3 elements | 151.0 | 113.5 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,950.0 | 20,170.0 | 1.34× faster |
| clip | 1,024 elements | 1,984.8 | 1,482.0 | 1.34× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,080.0 | 4,530.0 | 1.34× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,025.0 | 20,125.0 | 1.34× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,674.5 | 1,246.0 | 1.34× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,080.0 | 4,520.0 | 1.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,285.0 | 20,180.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,210.0 | 20,110.0 | 1.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 1,400.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,376.9 | 1,010.7 | 1.36× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 361.0 | 264.5 | 1.36× faster |
| pow | 3 elements | 283.1 | 207.1 | 1.37× faster |
| power | 3 elements | 283.1 | 207.1 | 1.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,550.0 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 240.0 | 1.38× faster |
| float64 | scalar 1,024 | 108.0 | 78.5 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,650.0 | 9,900.0 | 1.38× faster |
| float64 | scalar 3 | 108.5 | 78.5 | 1.38× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 260.0 | 1.38× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 368.0 | 264.0 | 1.39× faster |
| bincount | 1,024 elements | 1,571.0 | 1,126.5 | 1.39× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 2,000.0 | 1.40× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 250.0 | 1.40× faster |
| iterable | 3 elements | 109.5 | 78.0 | 1.40× faster |
| multiply | 3 elements | 267.8 | 190.3 | 1.41× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,635.0 | 1,160.0 | 1.41× faster |
| iterable | 1,024 elements | 110.0 | 78.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 9,700.0 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 9,400.0 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 9,300.0 | 1.42× faster |
| Output reuse: sinh | 8 × 3, float64 | 370.0 | 260.0 | 1.42× faster |
| zeros | 1,024 elements | 244.9 | 171.9 | 1.42× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,116.5 | 2,182.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 1,050.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,600.0 | 1.44× faster |
| subtract | 3 elements | 270.0 | 187.8 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 371.0 | 257.0 | 1.44× faster |
| add | 3 elements | 270.1 | 186.9 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 2,350.0 | 1.45× faster |
| mod | 1,024 elements | 7,482.5 | 5,152.1 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| remainder | 1,024 elements | 7,506.0 | 5,120.4 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,500.0 | 1.47× faster |
| mod | 3 elements | 286.9 | 194.5 | 1.48× faster |
| count nonzero | 1,024 elements | 596.0 | 404.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| remainder | 3 elements | 288.6 | 194.7 | 1.48× faster |
| sqrt | 1,024 elements | 650.1 | 436.3 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,600.0 | 9,100.0 | 1.49× faster |
| arange | 3 elements | 299.2 | 200.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 8,800.0 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 8,800.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 1,200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,600.0 | 9,050.0 | 1.50× faster |
| random.seed | seed value | 1,432.0 | 952.5 | 1.50× faster |
| integer minimum | 1,024 elements, int64 | 543.5 | 360.3 | 1.51× faster |
| integer maximum | 1,024 elements, int64 | 546.0 | 361.0 | 1.51× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.0 | 665.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 367.5 | 240.5 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,295.7 | 1,498.9 | 1.53× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 710.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,750.0 | 1.54× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 362.0 | 234.5 | 1.54× faster |
| nvarray | 1,024 elements | 247.6 | 160.0 | 1.55× faster |
| Output reuse: divmod | 8 × 3, float64 | 945.0 | 610.0 | 1.55× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 376.0 | 241.5 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 265.0 | 170.0 | 1.56× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 361.0 | 231.5 | 1.56× faster |
| nvarray | 3 elements | 134.9 | 86.5 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,920.0 | 2,510.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 8,500.0 | 1.56× faster |
| zeros | 3 elements | 134.7 | 86.0 | 1.57× faster |
| sqrt out | 512 elements | 470.0 | 300.0 | 1.57× faster |
| frombuffer.writable | 3 elements | 167.0 | 106.5 | 1.57× faster |
| Column-major output: add | 16 × 8, float64, transposed | 384.5 | 245.0 | 1.57× faster |
| floor divide | 3 elements | 287.6 | 183.1 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 8,200.0 | 1.57× faster |
| argmax | 1,024 elements | 1,220.0 | 774.5 | 1.58× faster |
| frombuffer.writable | 1,024 elements | 168.0 | 106.5 | 1.58× faster |
| floor | 1,024 elements | 442.4 | 280.3 | 1.58× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 366.5 | 232.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 3,100.0 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,162.5 | 3,872.5 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,050.0 | 8,200.0 | 1.59× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,390.0 | 1,500.0 | 1.59× faster |
| divide | 3 elements | 261.2 | 163.9 | 1.59× faster |
| equal | 1,024 elements | 608.3 | 380.5 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: floor divide | 8 × 3, float64 | 640.0 | 400.0 | 1.60× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 373.0 | 233.0 | 1.60× faster |
| interp.periodic | 1,024 elements | 25,830.5 | 16,130.5 | 1.60× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 369.5 | 230.0 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| Column-major output: less | 16 × 8, float64, transposed | 376.0 | 233.5 | 1.61× faster |
| true divide | 3 elements | 263.5 | 163.4 | 1.61× faster |
| empty | 3 elements | 135.2 | 83.8 | 1.61× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 650.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| greater | 1,024 elements | 611.2 | 377.9 | 1.62× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| ceil | 1,024 elements | 450.7 | 277.2 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 8,300.0 | 1.63× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 505.0 | 310.0 | 1.63× faster |
| less equal | 1,024 elements | 616.0 | 377.6 | 1.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,055.0 | 9,830.0 | 1.63× faster |
| less | 1,024 elements | 616.9 | 377.2 | 1.64× faster |
| greater equal | 1,024 elements | 619.2 | 378.2 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 295.0 | 180.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,350.0 | 6,300.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,920.0 | 9,690.0 | 1.64× faster |
| not equal | 1,024 elements | 619.1 | 376.8 | 1.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,930.0 | 9,690.0 | 1.64× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,080.5 | 3,090.0 | 1.64× faster |
| negative | 1,024 elements | 436.7 | 264.8 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 6,300.0 | 1.65× faster |
| 3D vector subtraction | pre-existing rows | 282.7 | 171.1 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 6,050.0 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,936.8 | 2,381.4 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 6,100.0 | 1.66× faster |
| 3D vector component-wise multiplication | pre-existing rows | 281.5 | 169.5 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| trunc | 3 elements | 285.0 | 170.5 | 1.67× faster |
| 2D vector subtraction | pre-existing rows | 282.5 | 168.5 | 1.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| ndim | 1,024 elements | 160.0 | 95.0 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,200.0 | 7,800.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| abs | 1,024 elements | 448.1 | 264.6 | 1.69× faster |
| 2D vector component-wise multiplication | pre-existing rows | 282.9 | 167.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 3,300.0 | 1.70× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 500.0 | 1.70× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 300.0 | 1.70× faster |
| 3D vector addition | pre-existing rows | 287.1 | 168.6 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,300.0 | 7,800.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,650.0 | 3,300.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 6,600.0 | 1.71× faster |
| 2D vector addition | pre-existing rows | 285.1 | 166.5 | 1.71× faster |
| absolute | 1,024 elements | 454.0 | 265.1 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| frombuffer | 3 elements | 169.0 | 98.5 | 1.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,600.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 7,500.0 | 1.72× faster |
| frombuffer | 1,024 elements | 172.0 | 100.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 7,550.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,295.0 | 750.0 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,750.0 | 6,800.0 | 1.73× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,020.0 | 590.0 | 1.73× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,625.0 | 17,100.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 6,800.0 | 1.74× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| fromiter | 3 elements | 402.5 | 231.5 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 6,200.0 | 1.74× faster |
| Column-major output: add | 16 × 8, int64, transposed | 378.0 | 216.5 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 6,500.0 | 1.75× faster |
| empty | 1,024 elements | 159.4 | 90.6 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,900.0 | 1.76× faster |
| fabs | 3 elements | 279.5 | 158.5 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 2,019.0 | 1,143.3 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 6,100.0 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,450.0 | 5,900.0 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,365.0 | 17,080.0 | 1.78× faster |
| array | 3 elements | 240.1 | 135.0 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 330.0 | 185.0 | 1.78× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,692.5 | 1,509.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| vecdot | 1,024 elements | 915.5 | 512.0 | 1.79× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 899.9 | 500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| integer add | 3 elements, int64 | 265.3 | 147.2 | 1.80× faster |
| integer multiply | 3 elements, int64 | 266.0 | 147.3 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 320.0 | 1.81× faster |
| Arguments: searchsorted right | 512 elements | 690.0 | 380.0 | 1.82× faster |
| Array method: copy | 3 elements | 172.3 | 94.4 | 1.83× faster |
| Arguments: fromiter count | 8 Python integers | 530.0 | 290.0 | 1.83× faster |
| sinh | 3 elements | 279.5 | 152.5 | 1.83× faster |
| fmin | 3 elements | 310.5 | 169.0 | 1.84× faster |
| integer floor divide | 3 elements, int64 | 264.9 | 143.9 | 1.84× faster |
| isscalar | 3 elements | 433.0 | 235.0 | 1.84× faster |
| square | 3 elements | 278.5 | 151.0 | 1.84× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 390.0 | 1.85× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,460.0 | 790.0 | 1.85× faster |
| size | 3 elements | 186.0 | 100.5 | 1.85× faster |
| integer subtract | 3 elements, int64 | 268.7 | 145.1 | 1.85× faster |
| fmax | 3 elements | 318.0 | 171.5 | 1.85× faster |
| size | 1,024 elements | 187.5 | 101.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| empty like | 3 elements | 232.5 | 125.0 | 1.86× faster |
| bitwise or | 3 elements | 267.2 | 142.7 | 1.87× faster |
| ones | 1,024 elements | 781.6 | 417.4 | 1.87× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| sin out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 3,200.0 | 1.88× faster |
| ndim | 3 elements | 180.0 | 96.0 | 1.88× faster |
| bitwise and | 3 elements | 266.1 | 141.9 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| arcsinh | 3 elements | 294.5 | 156.5 | 1.88× faster |
| left shift | 3 elements | 265.2 | 140.8 | 1.88× faster |
| integer add | 1,024 elements, int64 | 500.9 | 265.9 | 1.88× faster |
| right shift | 3 elements | 265.1 | 140.5 | 1.89× faster |
| Array method: prod | 1,024 elements | 1,740.5 | 922.0 | 1.89× faster |
| arcsin | 3 elements | 284.5 | 150.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| Array method: flatten | 3 elements | 179.5 | 94.6 | 1.90× faster |
| expm1 | 3 elements | 279.0 | 147.0 | 1.90× faster |
| bitwise xor | 3 elements | 266.7 | 140.5 | 1.90× faster |
| integer subtract | 1,024 elements, int64 | 501.8 | 264.3 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 500.0 | 1.90× faster |
| deg2rad | 3 elements | 241.6 | 127.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,360.0 | 4,390.0 | 1.90× faster |
| integer less equal | 3 elements, int64 | 266.7 | 140.0 | 1.91× faster |
| integer equal | 3 elements, int64 | 266.6 | 139.9 | 1.91× faster |
| isscalar | 1,024 elements | 435.5 | 228.5 | 1.91× faster |
| operator.divmod | 3 elements | 591.4 | 309.9 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| Output reuse: greater | 512 × 3, float64 | 805.0 | 420.0 | 1.92× faster |
| isnan | 3 elements | 287.0 | 149.5 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 1,900.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| integer greater equal | 3 elements, int64 | 268.9 | 139.7 | 1.92× faster |
| radians | 3 elements | 245.6 | 127.4 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: equal | 512 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| integer greater | 3 elements, int64 | 272.5 | 141.1 | 1.93× faster |
| unique | 1,024 elements | 12,528.5 | 6,485.5 | 1.93× faster |
| integer less | 3 elements, int64 | 270.0 | 139.7 | 1.93× faster |
| integer not equal | 3 elements, int64 | 271.5 | 140.2 | 1.94× faster |
| arctan | 3 elements | 290.5 | 150.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| unique: return counts | 512 elements | 7,480.0 | 3,860.0 | 1.94× faster |
| Output reuse: greater equal | 512 × 3, float64 | 805.0 | 415.0 | 1.94× faster |
| fmin.different | 3 elements | 277.5 | 143.0 | 1.94× faster |
| multiply | 1,024 elements | 520.7 | 268.0 | 1.94× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,800.0 | 1.94× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 565.0 | 290.5 | 1.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,300.0 | 17,120.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,850.0 | 1.95× faster |
| add | 1,024 elements | 519.8 | 267.1 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| subtract | 1,024 elements | 516.7 | 265.3 | 1.95× faster |
| logical xor | 3 elements | 269.0 | 138.1 | 1.95× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,570.0 | 805.0 | 1.95× faster |
| Output reuse: less | 512 × 3, float64 | 800.0 | 410.0 | 1.95× faster |
| Output reuse: less equal | 512 × 3, float64 | 800.0 | 410.0 | 1.95× faster |
| greater | 3 elements | 275.6 | 141.2 | 1.95× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 470.0 | 240.5 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| signbit | 3 elements | 279.5 | 143.0 | 1.95× faster |
| logical or | 3 elements | 271.6 | 138.8 | 1.96× faster |
| integer pow | 3 elements, int64 | 268.9 | 137.3 | 1.96× faster |
| integer power | 3 elements, int64 | 269.3 | 137.4 | 1.96× faster |
| not equal | 3 elements | 276.2 | 140.9 | 1.96× faster |
| degrees | 3 elements | 241.8 | 123.3 | 1.96× faster |
| integer remainder | 3 elements, int64 | 266.4 | 135.5 | 1.97× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| isfinite | 3 elements | 281.5 | 143.0 | 1.97× faster |
| log1p | 3 elements | 294.5 | 149.5 | 1.97× faster |
| rad2deg | 3 elements | 242.8 | 123.0 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,670.0 | 17,050.0 | 1.97× faster |
| integer mod | 3 elements, int64 | 266.6 | 135.0 | 1.97× faster |
| less | 3 elements | 275.5 | 139.5 | 1.97× faster |
| greater equal | 3 elements | 277.7 | 140.6 | 1.98× faster |
| 3D vector component-wise division | pre-existing rows | 280.4 | 141.7 | 1.98× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 479.0 | 242.0 | 1.98× faster |
| less equal | 3 elements | 279.1 | 140.8 | 1.98× faster |
| exp | 3 elements | 282.0 | 142.0 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,190.2 | 1,606.3 | 1.99× faster |
| full | 1,024 elements | 718.0 | 360.5 | 1.99× faster |
| equal | 3 elements | 280.4 | 140.6 | 1.99× faster |
| integer divmod | 3 elements, int64 | 582.5 | 291.8 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 999.9 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,750.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 150.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place mod | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,600.0 | 1,800.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 480.0 | 240.0 | 2.00× faster |
| isinf | 3 elements | 288.0 | 144.0 | 2.00× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 481.5 | 240.5 | 2.00× faster |
| square | 1,024 elements | 467.5 | 233.5 | 2.00× faster |
| 2D vector component-wise division | pre-existing rows | 277.8 | 138.6 | 2.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 251.8 | 125.6 | 2.00× faster |
| Array method: copy | 1,024 elements | 357.4 | 177.9 | 2.01× faster |
| argmin | 1,024 elements | 1,220.0 | 606.5 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 5,050.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,800.0 | 2.02× faster |
| arctan2 | 3 elements | 286.3 | 141.6 | 2.02× faster |
| log | 3 elements | 277.0 | 137.0 | 2.02× faster |
| where | 1,024 elements | 1,130.5 | 557.6 | 2.03× faster |
| log10 | 3 elements | 295.5 | 145.5 | 2.03× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 913.0 | 449.5 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,750.0 | 4,800.0 | 2.03× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 955.0 | 470.0 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| integer pow | 1,024 elements, int64 | 1,324.2 | 649.0 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 513.5 | 250.7 | 2.05× faster |
| integer operator.subtract | 1,024 elements, int64 | 513.2 | 250.0 | 2.05× faster |
| linspace: dtype=float64 | 512 samples | 3,470.0 | 1,690.0 | 2.05× faster |
| integer power | 1,024 elements, int64 | 1,333.1 | 649.2 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 796.6 | 386.5 | 2.06× faster |
| logical and | 3 elements | 272.8 | 132.3 | 2.06× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,510.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,836.5 | 5,252.5 | 2.06× faster |
| floor | 3 elements | 246.5 | 119.3 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 7,700.0 | 2.08× faster |
| log2 | 3 elements | 290.0 | 139.5 | 2.08× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 125.0 | 2.08× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 125.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 355.0 | 170.0 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,235.0 | 3,940.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 458.0 | 219.0 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 7,600.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 1,600.0 | 2.09× faster |
| nanmin | 1,024 elements, finite/NaN | 1,898.0 | 906.0 | 2.09× faster |
| Array method: astype | 3 elements | 231.5 | 110.5 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,950.0 | 7,600.0 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,000.0 | 7,600.0 | 2.11× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,390.0 | 1,610.0 | 2.11× faster |
| Array method: flatten | 1,024 elements | 376.5 | 178.8 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 7,400.0 | 2.11× faster |
| integer operator.power | 1,024 elements, int64 | 1,338.4 | 634.7 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 450.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 450.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 7,400.0 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 7,400.0 | 2.12× faster |
| squeeze | 1 × 16 × 64 | 252.5 | 119.0 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 7,300.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| ceil | 3 elements | 246.8 | 116.1 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,550.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,285.0 | 600.0 | 2.14× faster |
| integer operator.subtract | 3 elements, int64 | 280.6 | 130.8 | 2.15× faster |
| nanmax | 1,024 elements, finite/NaN | 1,945.0 | 906.0 | 2.15× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,560.0 | 1,190.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,450.0 | 1,600.0 | 2.16× faster |
| integer operator.add | 3 elements, int64 | 284.8 | 131.9 | 2.16× faster |
| hypot | 3 elements | 272.4 | 126.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| integer operator.multiply | 3 elements, int64 | 282.6 | 130.3 | 2.17× faster |
| copysign | 3 elements | 298.5 | 137.5 | 2.17× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 170.0 | 2.18× faster |
| full like | 1,024 elements | 871.0 | 400.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,040.0 | 935.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| concatenate | 3 elements | 444.0 | 203.5 | 2.18× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 270.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 210.0 | 2.19× faster |
| operator.floordiv | 3 elements | 284.9 | 129.7 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 4,220.0 | 2.20× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 457.0 | 207.5 | 2.20× faster |
| operator.left shift | 3 elements | 280.4 | 127.3 | 2.20× faster |
| Output reuse: isnan | 8 × 3, float64 | 265.0 | 120.0 | 2.21× faster |
| integer operator.multiply | 1,024 elements, int64 | 814.0 | 367.4 | 2.22× faster |
| rint | 3 elements | 280.5 | 126.5 | 2.22× faster |
| result type | 1,024 elements | 151.9 | 68.5 | 2.22× faster |
| shape | 3 elements | 173.0 | 78.0 | 2.22× faster |
| result type | 3 elements | 152.2 | 68.5 | 2.22× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,796.0 | 807.5 | 2.22× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,796.5 | 806.5 | 2.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,350.0 | 1,500.0 | 2.23× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 899.9 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Output reuse: negative | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| operator.xor | 3 elements | 281.2 | 124.6 | 2.26× faster |
| shape | 1,024 elements | 175.0 | 77.5 | 2.26× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 115.0 | 2.26× faster |
| integer operator.bitwise and | 3 elements, int64 | 285.9 | 126.4 | 2.26× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 340.0 | 150.0 | 2.27× faster |
| integer operator.bitwise or | 3 elements, int64 | 285.0 | 125.7 | 2.27× faster |
| Output reuse: vecdot | 8 × 3, float64 | 635.0 | 280.0 | 2.27× faster |
| normalize | 1,024 elements | 2,048.5 | 901.6 | 2.27× faster |
| logical not | 3 elements | 246.5 | 108.1 | 2.28× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,420.0 | 1,060.0 | 2.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,060.0 | 1,340.0 | 2.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 285.3 | 124.7 | 2.29× faster |
| operator.right shift | 3 elements | 286.0 | 124.8 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 430.0 | 2.30× faster |
| linalg.norm | 1,024 elements | 1,273.6 | 553.1 | 2.30× faster |
| integer operator.less equal | 3 elements, int64 | 284.9 | 123.6 | 2.31× faster |
| where(condition): 1d | 8 elements | 300.0 | 130.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,350.0 | 1,450.0 | 2.31× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 670.0 | 290.0 | 2.31× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 301.5 | 130.5 | 2.31× faster |
| arccos | 3 elements | 250.5 | 108.2 | 2.32× faster |
| integer operator.remainder | 3 elements, int64 | 280.5 | 121.1 | 2.32× faster |
| integer operator.power | 3 elements, int64 | 286.0 | 123.2 | 2.32× faster |
| integer operator.less | 3 elements, int64 | 286.7 | 123.4 | 2.32× faster |
| integer negative | 3 elements, int64 | 245.6 | 105.6 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 287.4 | 123.5 | 2.33× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,125.0 | 23,642.0 | 2.33× faster |
| invert | 3 elements | 245.1 | 105.1 | 2.33× faster |
| tan | 3 elements | 250.5 | 107.4 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| bitwise not | 3 elements | 245.2 | 105.1 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 299.9 | 2.33× faster |
| integer operator.equal | 3 elements, int64 | 288.5 | 123.5 | 2.34× faster |
| bitwise invert | 3 elements | 246.5 | 105.2 | 2.34× faster |
| sin | 3 elements | 253.4 | 108.0 | 2.35× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,080.0 | 460.0 | 2.35× faster |
| integer negative | 1,024 elements, int64 | 443.6 | 188.7 | 2.35× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| integer minimum | 3 elements, int64 | 266.2 | 113.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 280.0 | 2.36× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 280.0 | 2.36× faster |
| cos | 3 elements | 247.0 | 104.4 | 2.37× faster |
| integer maximum | 3 elements, int64 | 265.9 | 112.3 | 2.37× faster |
| integer operator.not equal | 3 elements, int64 | 293.0 | 123.5 | 2.37× faster |
| transpose | 1 × 3 | 289.5 | 122.0 | 2.37× faster |
| transpose | 16 × 64 | 289.5 | 122.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,016.5 | 427.5 | 2.38× faster |
| Arguments: interp period | 512 elements | 11,205.0 | 4,710.0 | 2.38× faster |
| integer abs | 3 elements, int64 | 245.4 | 103.1 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,560.0 | 5,260.0 | 2.39× faster |
| prod | 1,024 elements | 2,179.0 | 911.5 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.0 | 2,800.0 | 2.39× faster |
| copy | 3 elements | 359.0 | 150.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,550.0 | 1,900.0 | 2.39× faster |
| round.decimals | 3 elements | 1,571.5 | 656.0 | 2.40× faster |
| copy | 1,024 elements | 553.0 | 230.5 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 999.9 | 2.40× faster |
| integer absolute | 3 elements, int64 | 248.1 | 103.2 | 2.40× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,450.0 | 1,850.0 | 2.41× faster |
| around.decimals | 3 elements | 1,580.5 | 657.0 | 2.41× faster |
| concatenate | 1,024 elements | 937.0 | 388.5 | 2.41× faster |
| frombuffer.offset | 3 elements | 332.0 | 137.5 | 2.41× faster |
| integer positive | 1,024 elements, int64 | 446.3 | 184.6 | 2.42× faster |
| maximum | 3 elements | 270.6 | 111.5 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| minimum | 3 elements | 274.8 | 113.1 | 2.43× faster |
| Array method: all | 1,024 elements | 1,177.2 | 484.3 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,670.0 | 2.43× faster |
| isclose | 1,024 elements | 11,224.5 | 4,598.5 | 2.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| sign | 3 elements | 249.7 | 102.1 | 2.45× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,370.0 | 560.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,000.0 | 2.45× faster |
| sqrt | 3 elements | 240.0 | 97.9 | 2.45× faster |
| positive | 3 elements | 245.8 | 100.2 | 2.45× faster |
| integer positive | 3 elements, int64 | 246.8 | 100.6 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 702.0 | 286.0 | 2.45× faster |
| bincount | 3 elements | 282.5 | 115.0 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,750.0 | 6,400.0 | 2.46× faster |
| linspace: retstep=True | 512 samples | 3,280.0 | 1,330.0 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 850.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: add | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 6,350.0 | 2.47× faster |
| frombuffer.offset | 1,024 elements | 338.5 | 136.5 | 2.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 270.0 | 2.48× faster |
| negative | 3 elements | 248.2 | 99.3 | 2.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 160.0 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 275.0 | 110.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 999.9 | 2.50× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,041.0 | 1,614.5 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,900.0 | 6,350.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 6,300.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,100.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,100.0 | 2.51× faster |
| array equal | 1,024 elements | 1,405.5 | 559.0 | 2.51× faster |
| abs | 3 elements | 251.3 | 99.9 | 2.52× faster |
| 3D vector absolute value | pre-existing rows | 251.4 | 99.9 | 2.52× faster |
| array equiv | 1,024 elements | 1,598.5 | 635.0 | 2.52× faster |
| unravel index | 3 elements | 544.0 | 216.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 6,100.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,100.0 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 950.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 950.0 | 2.53× faster |
| Output reuse: hypot | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| integer operator.negative | 1,024 elements, int64 | 452.0 | 178.5 | 2.53× faster |
| reshape | 1,024 elements | 493.5 | 194.5 | 2.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,650.0 | 650.0 | 2.54× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 890.0 | 350.0 | 2.54× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 110.0 | 2.55× faster |
| linspace: dtype=bool | 512 samples | 3,950.0 | 1,550.0 | 2.55× faster |
| column stack | 1,024 elements | 2,330.5 | 912.5 | 2.55× faster |
| 2D vector absolute value | pre-existing rows | 252.9 | 99.0 | 2.55× faster |
| Output reuse: divide | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| count nonzero | 3 elements | 236.0 | 92.0 | 2.57× faster |
| Arguments: tobytes order | 512 × 3, float64 | 975.0 | 380.0 | 2.57× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 350.0 | 2.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 350.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.0 | 2,600.0 | 2.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,600.0 | 620.0 | 2.58× faster |
| absolute | 3 elements | 257.9 | 99.9 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| atleast 1d | 3 elements | 233.5 | 90.0 | 2.59× faster |
| atleast 1d | 1,024 elements | 233.5 | 90.0 | 2.59× faster |
| Arguments: index range | 512 × 3, float64 | 17,160.0 | 6,610.0 | 2.60× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 165.0 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,650.0 | 1,400.0 | 2.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 425.0 | 2.61× faster |
| bool | scalar 1,024 | 201.5 | 77.0 | 2.62× faster |
| linspace: dtype=int64 | 512 samples | 4,295.0 | 1,640.0 | 2.62× faster |
| reshape | 3 elements | 464.0 | 177.0 | 2.62× faster |
| bool | scalar 3 | 202.0 | 77.0 | 2.62× faster |
| Output reuse: subtract | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| integer operator.positive | 1,024 elements, int64 | 465.5 | 175.8 | 2.65× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,443.5 | 10,300.5 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: remainder | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 240.0 | 2.67× faster |
| take | 1,024 elements | 2,501.5 | 937.5 | 2.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,895.0 | 710.0 | 2.67× faster |
| fliplr | 1,024 elements | 278.0 | 104.0 | 2.67× faster |
| arange | 1,024 elements | 508.1 | 189.7 | 2.68× faster |
| where(condition): 1d | 512 elements | 1,180.0 | 440.0 | 2.68× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 758.5 | 282.5 | 2.68× faster |
| fliplr | 3 elements | 278.0 | 103.5 | 2.69× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| divmod | 3 elements | 606.2 | 224.7 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,000.0 | 370.0 | 2.70× faster |
| integer operator.negative | 3 elements, int64 | 259.5 | 95.8 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,500.0 | 2.73× faster |
| integer operator.absolute | 3 elements, int64 | 258.2 | 93.9 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| atleast 2d | 1,024 elements | 407.0 | 148.0 | 2.75× faster |
| atleast 2d | 3 elements | 407.5 | 148.0 | 2.75× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,680.0 | 610.0 | 2.75× faster |
| 2D vector unary plus | pre-existing rows | 258.9 | 93.6 | 2.77× faster |
| Array method: max | 3 elements | 419.9 | 151.7 | 2.77× faster |
| 3D vector unary plus | pre-existing rows | 259.4 | 93.6 | 2.77× faster |
| integer true divide | 1,024 elements, int64 | 1,766.3 | 636.9 | 2.77× faster |
| flip | 3 elements | 347.0 | 125.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| integer operator.invert | 3 elements, int64 | 265.6 | 95.5 | 2.78× faster |
| Array method: min | 3 elements | 416.1 | 149.4 | 2.79× faster |
| integer divide | 1,024 elements, int64 | 1,776.0 | 636.4 | 2.79× faster |
| Output reuse: argmax | 8 × 3, float64 | 670.0 | 240.0 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| integer operator.positive | 3 elements, int64 | 259.2 | 92.4 | 2.81× faster |
| nonzero | 3 elements | 415.5 | 148.0 | 2.81× faster |
| array equiv | 3 elements | 1,130.0 | 402.5 | 2.81× faster |
| squeeze | 1 × 3 | 258.5 | 92.0 | 2.81× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,103.0 | 1,454.0 | 2.82× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 300.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 850.0 | 300.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 751.5 | 265.0 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 259.5 | 91.5 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,290.0 | 1,510.0 | 2.84× faster |
| flip | 1,024 elements | 356.5 | 125.0 | 2.85× faster |
| ones like | 1,024 elements | 1,272.0 | 446.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| matmul | 1,024 elements | 937.0 | 326.8 | 2.87× faster |
| diag | 32 elements | 1,015.5 | 353.5 | 2.87× faster |
| diagonal | 1 × 3 | 509.0 | 176.5 | 2.88× faster |
| 3D vector negation | pre-existing rows | 262.7 | 91.0 | 2.89× faster |
| Output reuse: var | 512 × 3, float64 | 13,470.0 | 4,660.0 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 622.0 | 213.0 | 2.92× faster |
| 2D vector negation | pre-existing rows | 262.9 | 90.0 | 2.92× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,787.2 | 610.0 | 2.93× faster |
| diagonal | 32 × 32 | 522.5 | 178.0 | 2.94× faster |
| outer | 1,024 elements | 7,243.5 | 2,466.0 | 2.94× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 560.8 | 190.9 | 2.94× faster |
| Array method: prod | 3 elements | 476.5 | 162.0 | 2.94× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,479.0 | 3,897.5 | 2.95× faster |
| allclose | 1,024 elements | 12,455.0 | 4,228.0 | 2.95× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 950.0 | 2.95× faster |
| Output reuse: clip | 8 × 3, float64 | 1,300.0 | 440.0 | 2.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 557.0 | 188.4 | 2.96× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,660.0 | 560.0 | 2.96× faster |
| 2D vector addition | indexed row, tuple as right operand | 558.9 | 188.4 | 2.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,300.0 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,300.0 | 2.98× faster |
| Array method: sum | 1,024 elements | 622.6 | 208.9 | 2.98× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 563.3 | 188.3 | 2.99× faster |
| unravel index | 1,024 elements | 2,099.5 | 701.5 | 2.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| array equal | 3 elements | 975.5 | 325.0 | 3.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 572.8 | 190.5 | 3.01× faster |
| Array method: any | 3 elements | 774.5 | 256.5 | 3.02× faster |
| linspace: endpoint=False | 512 samples | 3,050.0 | 1,010.0 | 3.02× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,129.5 | 704.0 | 3.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 584.0 | 193.0 | 3.03× faster |
| Arguments: var correction | 512 × 3, float64 | 13,630.0 | 4,500.0 | 3.03× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 554.0 | 182.9 | 3.03× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,152.0 | 2,031.0 | 3.03× faster |
| isneginf | 1,024 elements | 1,356.0 | 447.0 | 3.03× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 585.9 | 193.1 | 3.03× faster |
| 3D vector addition | indexed row, tuple as right operand | 578.4 | 190.4 | 3.04× faster |
| vstack | 1,024 elements | 1,937.5 | 637.0 | 3.04× faster |
| Arguments: reshape copy | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D vector addition | indexed row, tuple as left operand | 571.1 | 187.6 | 3.04× faster |
| Arguments: index range | 8 × 3, float64 | 1,310.0 | 430.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 461.1 | 151.1 | 3.05× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,770.0 | 4,510.0 | 3.05× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,660.0 | 4,470.0 | 3.06× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 980.0 | 320.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| diag | 3 elements | 792.5 | 258.0 | 3.07× faster |
| intp | scalar 3 | 230.5 | 75.0 | 3.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 585.2 | 190.4 | 3.07× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 770.0 | 250.0 | 3.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,435.0 | 790.0 | 3.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 588.5 | 190.9 | 3.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,200.0 | 3.08× faster |
| int64 | scalar 1,024 | 230.0 | 74.5 | 3.09× faster |
| int64 | scalar 3 | 230.5 | 74.5 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| intp | scalar 1,024 | 231.0 | 74.5 | 3.10× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,160.0 | 1,340.0 | 3.10× faster |
| 3D vector addition | indexed row, tuple as left operand | 588.2 | 189.2 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 560.3 | 179.9 | 3.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 760.0 | 3.12× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,761.5 | 563.5 | 3.13× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.0 | 310.0 | 3.13× faster |
| random.rand | 3 elements | 440.0 | 140.5 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| eye | 32 × 32 | 1,088.5 | 347.0 | 3.14× faster |
| Output reuse: std | 512 × 3, float64 | 14,050.0 | 4,470.0 | 3.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,470.0 | 785.0 | 3.15× faster |
| vstack | 3 elements | 1,386.0 | 440.0 | 3.15× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 3,550.0 | 3.15× faster |
| column stack | 3 elements | 1,344.5 | 426.0 | 3.16× faster |
| squared distance | 1,024 elements | 1,411.5 | 446.2 | 3.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 585.2 | 184.7 | 3.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,450.0 | 3.17× faster |
| sort | 3 elements, non-monotonic | 640.0 | 201.0 | 3.18× faster |
| eye | 2 × 2 | 775.5 | 243.5 | 3.18× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 581.2 | 182.2 | 3.19× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,350.0 | 3.19× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 3,500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,250.0 | 3.20× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,700.0 | 530.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| Array method: astype | 1,024 elements | 688.4 | 214.4 | 3.21× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,784.0 | 552.5 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 740.0 | 3.23× faster |
| Arguments: index tuple | 8 × 3, float64 | 970.0 | 300.0 | 3.23× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,300.0 | 3.24× faster |
| linalg.det | 32 × 32 | 6,360.6 | 1,953.0 | 3.26× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 135.0 | 3.26× faster |
| matmul | 3 elements | 509.1 | 156.1 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 950.0 | 3.26× faster |
| determinant | 32 × 32 | 6,357.3 | 1,945.5 | 3.27× faster |
| operator.matmul | 1,024 elements | 946.0 | 288.5 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| repeat | 1,024 elements | 1,713.0 | 520.5 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.0 | 2,050.0 | 3.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 999.9 | 3.30× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,215.0 | 4,300.0 | 3.31× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,620.0 | 490.0 | 3.31× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 130.0 | 3.31× faster |
| Output reuse: greater | 8 × 3, float64 | 430.0 | 130.0 | 3.31× faster |
| trace | 32 × 32 | 774.0 | 234.0 | 3.31× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,265.0 | 4,310.0 | 3.31× faster |
| Arguments: std correction | 512 × 3, float64 | 14,240.0 | 4,300.0 | 3.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,480.0 | 1,350.0 | 3.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,030.0 | 610.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: fromiter count | 512 Python integers | 7,310.0 | 2,190.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| Output reuse: not equal | 8 × 3, float64 | 435.0 | 130.0 | 3.35× faster |
| Output reuse: less equal | 8 × 3, float64 | 435.0 | 130.0 | 3.35× faster |
| Arguments: unique equal nan | 512 elements | 7,965.0 | 2,380.0 | 3.35× faster |
| Arguments: searchsorted right | 8 elements | 670.0 | 200.0 | 3.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 240.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,060.0 | 610.0 | 3.38× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 130.0 | 3.38× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,630.0 | 480.0 | 3.40× faster |
| cumprod | 1,024 elements | 4,343.5 | 1,277.9 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,850.0 | 3.41× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,330.0 | 390.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,360.0 | 690.0 | 3.42× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,780.0 | 520.0 | 3.42× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,780.0 | 520.0 | 3.42× faster |
| 2D vector subtraction | existing row, tuple as right operand | 469.3 | 136.9 | 3.43× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 565.0 | 3.43× faster |
| 2D vector addition | existing row, tuple as right operand | 465.6 | 135.4 | 3.44× faster |
| 2D vector subtraction | existing row, tuple as left operand | 469.4 | 136.5 | 3.44× faster |
| trace | 1 × 3 | 752.0 | 218.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| fromiter | 1,024 elements | 14,159.5 | 4,102.0 | 3.45× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 468.9 | 135.7 | 3.46× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,225.0 | 2,090.0 | 3.46× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 879.0 | 254.0 | 3.46× faster |
| Array protocol: iter | 3 int64 elements | 397.4 | 114.5 | 3.47× faster |
| integer true divide | 3 elements, int64 | 579.4 | 166.8 | 3.47× faster |
| integer divide | 3 elements, int64 | 577.1 | 166.1 | 3.47× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 471.7 | 135.5 | 3.48× faster |
| diff | 3 elements | 1,345.5 | 386.5 | 3.48× faster |
| 2D vector addition | existing row, tuple as left operand | 474.7 | 135.7 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| Output reuse: mean | 512 × 3, float64 | 5,390.0 | 1,540.0 | 3.50× faster |
| 3D vector subtraction | existing row, tuple as right operand | 486.5 | 138.9 | 3.50× faster |
| Array protocol: iter | 1,024 int64 elements | 19,431.0 | 5,542.0 | 3.51× faster |
| diff | 1,024 elements | 1,626.0 | 463.0 | 3.51× faster |
| rollaxis | 16 × 64 | 530.5 | 151.0 | 3.51× faster |
| stack | 1,024 elements | 1,885.1 | 536.0 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,270.0 | 1,210.0 | 3.53× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,050.0 | 3.54× faster |
| rollaxis | 1 × 3 | 533.5 | 150.5 | 3.54× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 487.7 | 137.5 | 3.55× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,955.5 | 5,619.3 | 3.55× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 900.0 | 3.56× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 900.0 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 900.0 | 3.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 900.0 | 3.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 900.0 | 3.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 900.0 | 3.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 468.4 | 131.7 | 3.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,020.0 | 1,130.0 | 3.56× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 488.2 | 137.2 | 3.56× faster |
| 3D vector addition | existing row, tuple as left operand | 487.8 | 137.0 | 3.56× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 474.8 | 133.3 | 3.56× faster |
| Arguments: take clip | 8 × 3, float64 | 750.0 | 210.0 | 3.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 950.0 | 3.58× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 120.0 | 3.58× faster |
| 3D vector addition | existing row, tuple as right operand | 490.4 | 136.7 | 3.59× faster |
| dot | 1,024 elements | 862.7 | 240.0 | 3.59× faster |
| moveaxis | 1 × 3 | 1,713.0 | 476.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 250.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 250.0 | 3.60× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 250.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.1 | 2,000.0 | 3.60× faster |
| Output reuse: prod | 512 × 3, float64 | 3,860.0 | 1,070.0 | 3.61× faster |
| all | 1,024 elements | 1,600.5 | 443.2 | 3.61× faster |
| 3D vector subtraction | existing row, tuple as left operand | 499.4 | 138.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,450.0 | 400.0 | 3.62× faster |
| broadcast arrays | 3 elements | 851.0 | 234.5 | 3.63× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 950.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,000.0 | 3.65× faster |
| inner | 1,024 elements | 1,004.5 | 274.5 | 3.66× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 450.0 | 3.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 900.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| positive | 1,024 elements | 672.5 | 183.3 | 3.67× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 467.1 | 127.0 | 3.68× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,114.5 | 1,659.0 | 3.69× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 477.9 | 129.3 | 3.70× faster |
| Arguments: astype dtype | 512 × 3, float64 | 925.0 | 250.0 | 3.70× faster |
| moveaxis | 16 × 64 | 1,764.5 | 476.0 | 3.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 890.0 | 240.0 | 3.71× faster |
| empty like | 1,024 elements | 453.0 | 122.0 | 3.71× faster |
| cross | 1,024 × 3 | 16,909.0 | 4,545.7 | 3.72× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,800.0 | 2,900.0 | 3.72× faster |
| broadcast arrays | 1,024 elements | 872.0 | 234.0 | 3.73× faster |
| integer operator.matmul | 3 elements, int64 | 502.7 | 134.7 | 3.73× faster |
| identity | 32 × 32 | 1,391.0 | 372.5 | 3.73× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,010.0 | 1,070.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| nonzero | 1,024 elements | 3,004.0 | 801.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| Arguments: take wrap | 8 × 3, float64 | 760.0 | 200.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,610.0 | 1,470.0 | 3.82× faster |
| ravel multi index | 3 elements | 683.5 | 179.0 | 3.82× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,560.0 | 670.0 | 3.82× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 920.0 | 240.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,150.0 | 1,600.0 | 3.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| squared length | 1,024 elements | 889.8 | 230.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| ix  | 1,024 elements | 1,518.7 | 391.5 | 3.88× faster |
| Arguments: take clip | 512 × 3, float64 | 3,730.0 | 960.0 | 3.89× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| meshgrid | two 32-element vectors | 7,167.0 | 1,839.0 | 3.90× faster |
| Output reuse: stack | 8 × 3, float64 | 1,640.0 | 420.0 | 3.90× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,530.0 | 1,670.0 | 3.91× faster |
| isposinf | 1,024 elements | 1,751.0 | 446.5 | 3.92× faster |
| distance | 1,024 elements | 1,922.5 | 486.9 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 220.0 | 3.95× faster |
| flatnonzero | 1,024 elements | 3,390.5 | 856.5 | 3.96× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,709.5 | 431.5 | 3.96× faster |
| degrees | 1,024 elements | 1,232.7 | 310.5 | 3.97× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,390.0 | 350.0 | 3.97× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,670.0 | 420.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 250.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 799.9 | 4.00× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,128.5 | 282.0 | 4.00× faster |
| flatnonzero | 3 elements | 810.5 | 202.0 | 4.01× faster |
| interp.unordered | 1,024 elements | 42,898.5 | 10,689.5 | 4.01× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,050.0 | 2,750.0 | 4.02× faster |
| identity | 2 × 2 | 1,087.5 | 270.5 | 4.02× faster |
| unique: return index | 512 elements | 13,260.0 | 3,290.0 | 4.03× faster |
| rad2deg | 1,024 elements | 1,250.3 | 310.2 | 4.03× faster |
| vecdot | 3 elements | 492.5 | 122.0 | 4.04× faster |
| ix  | 3 elements | 1,526.1 | 376.5 | 4.05× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 220.0 | 4.09× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,765.0 | 8,961.5 | 4.10× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,080.0 | 750.0 | 4.11× faster |
| Array protocol: repr | 1,024 int64 elements | 16,052.0 | 3,896.3 | 4.12× faster |
| stack | 3 elements | 1,403.1 | 340.4 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| interp.unordered | 3 elements | 685.0 | 165.0 | 4.15× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,394.5 | 14,538.0 | 4.15× faster |
| where | 3 elements | 522.3 | 125.7 | 4.16× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,580.0 | 380.0 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 900.0 | 215.0 | 4.19× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,680.0 | 640.0 | 4.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,935.0 | 460.0 | 4.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 530.0 | 4.21× faster |
| cumsum | 1,024 elements | 4,299.0 | 1,014.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| broadcast shapes | 3 elements | 872.0 | 205.0 | 4.25× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,053.5 | 9,618.0 | 4.27× faster |
| take | 3 elements | 642.5 | 150.0 | 4.28× faster |
| broadcast shapes | 1,024 elements | 876.0 | 204.5 | 4.28× faster |
| integer operator.true divide | 3 elements, int64 | 597.6 | 139.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| searchsorted | 3 elements | 632.5 | 147.5 | 4.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 440.0 | 4.30× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 556.5 | 129.0 | 4.31× faster |
| full like | 3 elements | 707.5 | 164.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| operator.matmul | 3 elements | 513.5 | 118.0 | 4.35× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 1,080.0 | 4.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| repeat | 3 elements | 623.0 | 142.0 | 4.39× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,700.0 | 1,070.0 | 4.39× faster |
| interp | 3 elements | 682.0 | 155.0 | 4.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,190.0 | 270.0 | 4.41× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,340.0 | 530.0 | 4.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 380.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Array method: all | 3 elements | 692.5 | 156.2 | 4.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 800.0 | 4.44× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.0 | 420.0 | 4.45× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 49,032.5 | 10,982.0 | 4.46× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,705.0 | 380.0 | 4.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,210.0 | 6,950.0 | 4.49× faster |
| Array method: sum | 3 elements | 407.4 | 90.6 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 800.0 | 4.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 500.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| full | 3 elements | 566.5 | 125.0 | 4.53× faster |
| hstack | 1,024 elements | 1,476.7 | 324.4 | 4.55× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,420.0 | 1,190.0 | 4.55× faster |
| Array method: mean | 1,024 elements | 1,671.0 | 366.5 | 4.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,890.0 | 630.0 | 4.59× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,520.0 | 6,865.0 | 4.59× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,475.0 | 1,190.0 | 4.60× faster |
| argmin | 3 elements | 686.5 | 149.0 | 4.61× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 180.0 | 4.61× faster |
| expand dims | 3 elements | 1,064.5 | 230.5 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,805.0 | 6,015.0 | 4.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| Output reuse: round | 8 × 3, float64 | 650.0 | 140.0 | 4.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,440.0 | 310.0 | 4.65× faster |
| broadcast to | 3 elements | 1,540.0 | 331.5 | 4.65× faster |
| broadcast to | 1,024 elements | 1,541.0 | 331.5 | 4.65× faster |
| expand dims | 1,024 elements | 1,072.5 | 230.5 | 4.65× faster |
| argmax | 3 elements | 686.5 | 147.5 | 4.65× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,236.0 | 9,427.5 | 4.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,355.0 | 500.0 | 4.71× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,440.0 | 730.0 | 4.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 950.0 | 200.0 | 4.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,234.0 | 259.2 | 4.76× faster |
| fabs | 1,024 elements | 1,560.0 | 323.5 | 4.82× faster |
| ravel multi index | 1,024 elements | 3,745.0 | 776.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,595.0 | 5,910.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,970.0 | 2,040.0 | 4.89× faster |
| Output reuse: stack | 512 × 3, float64 | 4,550.0 | 930.0 | 4.89× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,990.0 | 2,040.0 | 4.90× faster |
| nansum | 1,024 elements, finite/NaN | 4,607.5 | 939.5 | 4.90× faster |
| 2D vector cross product | pre-existing rows | 347.5 | 70.6 | 4.92× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,080.0 | 620.0 | 4.97× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,540.0 | 310.0 | 4.97× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,530.0 | 710.0 | 4.97× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 380.0 | 4.97× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,760.0 | 950.0 | 5.01× faster |
| split | 1,024 elements | 4,401.5 | 877.0 | 5.02× faster |
| array split | 1,024 elements | 4,036.0 | 799.5 | 5.05× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,565.0 | 310.0 | 5.05× faster |
| meshgrid | two 3-element vectors | 6,533.0 | 1,291.0 | 5.06× faster |
| around | 3 elements | 693.0 | 136.5 | 5.08× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,555.0 | 700.0 | 5.08× faster |
| Array method: any | 1,024 elements | 1,281.0 | 251.5 | 5.09× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,740.0 | 340.0 | 5.12× faster |
| array split | 3 elements | 3,416.5 | 665.5 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 350.0 | 5.14× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,740.0 | 5,195.0 | 5.15× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,315.0 | 1,225.0 | 5.16× faster |
| sum | 1,024 elements | 1,129.4 | 218.8 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,785.0 | 5,175.0 | 5.18× faster |
| array | 1,024 elements | 21,003.5 | 4,024.6 | 5.22× faster |
| argsort | 3 elements, non-monotonic | 806.0 | 154.0 | 5.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,170.0 | 5,160.0 | 5.27× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 110.0 | 5.27× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,600.0 | 1,060.0 | 5.28× faster |
| split | 3 elements | 4,004.0 | 757.0 | 5.29× faster |
| indices | 32 × 32 | 2,526.0 | 476.5 | 5.30× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 450.0 | 5.31× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,390.0 | 450.0 | 5.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,045.0 | 4,680.0 | 5.35× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 240.0 | 5.38× faster |
| inner | 3 elements | 567.5 | 105.5 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: amax | 8 × 3, float64 | 1,305.0 | 240.0 | 5.44× faster |
| zeros like | 1,024 elements | 929.7 | 169.8 | 5.48× faster |
| argwhere | 1,024 elements | 4,034.1 | 736.7 | 5.48× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| interp | 1,024 elements | 4,859.0 | 880.0 | 5.52× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,590.0 | 4,630.0 | 5.53× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,080.0 | 4,895.0 | 5.53× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,745.0 | 4,630.0 | 5.56× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 145.0 | 5.59× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,845.0 | 4,440.0 | 5.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,250.0 | 400.0 | 5.62× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,095.0 | 550.0 | 5.63× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 170.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| Array method: mean | 3 elements | 1,448.0 | 254.5 | 5.69× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 170.0 | 5.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,150.0 | 200.0 | 5.75× faster |
| radians | 1,024 elements | 1,239.4 | 214.0 | 5.79× faster |
| deg2rad | 1,024 elements | 1,240.5 | 214.0 | 5.80× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 150.0 | 5.87× faster |
| 3D vector dot product | pre-existing rows | 420.6 | 71.4 | 5.89× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,710.0 | 460.0 | 5.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 950.0 | 5.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,120.0 | 190.0 | 5.89× faster |
| round | 3 elements | 632.1 | 107.2 | 5.90× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 195.0 | 5.90× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,435.0 | 580.0 | 5.92× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,010.0 | 170.0 | 5.94× faster |
| dot | 3 elements | 426.6 | 71.7 | 5.95× faster |
| Output reuse: radians | 512 × 3, float64 | 1,670.0 | 280.0 | 5.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| 2D vector dot product | pre-existing rows | 423.0 | 70.3 | 6.02× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,000.0 | 165.0 | 6.06× faster |
| zeros like: dtype=float | 8 elements | 805.0 | 130.0 | 6.19× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 130.0 | 6.23× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,480.0 | 3,445.0 | 6.24× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,230.5 | 197.0 | 6.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,200.0 | 190.0 | 6.32× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,322.5 | 209.0 | 6.33× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: unique options | 512 elements | 21,275.0 | 3,290.0 | 6.47× faster |
| ones like | 3 elements | 843.0 | 130.0 | 6.48× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,950.0 | 300.0 | 6.50× faster |
| cumsum | 3 elements | 932.0 | 143.0 | 6.52× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,115.0 | 170.0 | 6.56× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,580.0 | 240.0 | 6.58× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,715.0 | 410.0 | 6.62× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 410.0 | 6.66× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 300.0 | 6.67× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,872.5 | 279.5 | 6.70× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,850.0 | 275.0 | 6.73× faster |
| Arguments: interp period | 8 elements | 6,280.0 | 930.0 | 6.75× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,150.0 | 170.0 | 6.76× faster |
| ones | 3 elements | 597.5 | 87.7 | 6.81× faster |
| isneginf | 3 elements | 942.5 | 138.0 | 6.83× faster |
| diagflat | 32 elements | 2,789.5 | 407.5 | 6.85× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,030.0 | 150.0 | 6.87× faster |
| outer | 3 elements | 1,221.5 | 177.5 | 6.88× faster |
| random.uniform | 3 elements | 1,266.0 | 182.0 | 6.96× faster |
| prod | 3 elements | 929.5 | 133.5 | 6.96× faster |
| mean | 1,024 elements | 1,890.5 | 271.0 | 6.98× faster |
| unique: return index | 8 elements | 2,930.0 | 420.0 | 6.98× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,916.0 | 1,989.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| any | 3 elements | 1,204.0 | 172.0 | 7.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,040.0 | 2,290.0 | 7.00× faster |
| tile | 1,024 elements | 2,206.5 | 314.0 | 7.03× faster |
| Output reuse: take | 8 × 3, float64 | 1,060.0 | 150.0 | 7.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 450.0 | 7.11× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 293,258.0 | 40,707.0 | 7.20× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,010.0 | 140.0 | 7.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,450.0 | 200.0 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,310.0 | 180.0 | 7.28× faster |
| hstack | 3 elements | 1,029.2 | 141.1 | 7.29× faster |
| Output reuse: all | 8 × 3, float64 | 1,240.0 | 170.0 | 7.29× faster |
| Output reuse: any | 8 × 3, float64 | 1,250.0 | 170.0 | 7.35× faster |
| clip | 3 elements | 1,227.3 | 166.5 | 7.37× faster |
| squared length | 3 elements | 456.6 | 61.9 | 7.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,075.0 | 25,260.0 | 7.41× faster |
| ptp | 3 elements | 1,543.0 | 207.0 | 7.45× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,750.0 | 1,700.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,500.0 | 200.0 | 7.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 905.0 | 120.0 | 7.54× faster |
| 2D vector squared length | pre-existing rows | 457.9 | 60.5 | 7.57× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,475.0 | 1,645.0 | 7.58× faster |
| 3D vector squared length | pre-existing rows | 465.4 | 61.3 | 7.59× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,915.0 | 1,700.0 | 7.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 250.0 | 7.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,571.0 | 206.5 | 7.61× faster |
| linspace: dtype=int64 | 8 samples | 3,430.0 | 450.0 | 7.62× faster |
| interp.periodic | 3 elements | 6,101.5 | 798.5 | 7.64× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,185.0 | 155.0 | 7.65× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,700.0 | 1,660.0 | 7.65× faster |
| zeros like | 3 elements | 741.6 | 96.9 | 7.65× faster |
| cumprod | 3 elements | 858.7 | 112.1 | 7.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,300.0 | 300.0 | 7.67× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,400.0 | 1,600.0 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,090.0 | 140.0 | 7.79× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,338.0 | 170.5 | 7.85× faster |
| var | 1,024 elements | 5,803.0 | 732.5 | 7.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 300.0 | 8.00× faster |
| diagflat | 3 elements | 2,516.5 | 313.0 | 8.04× faster |
| linspace: dtype=float64 | 8 samples | 2,990.0 | 370.0 | 8.08× faster |
| std | 1,024 elements | 6,181.5 | 762.0 | 8.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| isposinf | 3 elements | 1,130.5 | 139.0 | 8.13× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,716.0 | 1,313.0 | 8.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,670.0 | 1,670.0 | 8.19× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,363.0 | 166.0 | 8.21× faster |
| indices | 2 × 2 | 1,669.0 | 202.5 | 8.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| amax | 3 elements | 898.1 | 107.0 | 8.39× faster |
| amin | 3 elements | 892.7 | 106.1 | 8.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 400.0 | 8.50× faster |
| linspace: dtype=bool | 8 samples | 3,170.0 | 370.0 | 8.57× faster |
| Output reuse: take | 512 × 3, float64 | 3,525.0 | 410.0 | 8.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,420.0 | 160.0 | 8.88× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,130.0 | 240.0 | 8.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,421.5 | 268.5 | 9.02× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,805.0 | 200.0 | 9.03× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 140.0 | 9.14× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| sum | 3 elements | 922.7 | 100.7 | 9.16× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,421.5 | 155.0 | 9.17× faster |
| roll | 1,024 elements | 4,023.5 | 438.0 | 9.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 500.0 | 9.20× faster |
| Output reuse: any | 512 × 3, float64 | 4,350.0 | 470.0 | 9.26× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,655.0 | 178.5 | 9.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 500.0 | 9.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 200.0 | 9.50× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,140.0 | 120.0 | 9.50× faster |
| 3D vector squared distance | pre-existing rows | 720.7 | 75.2 | 9.58× faster |
| linspace: retstep=True | 8 samples | 2,780.0 | 290.0 | 9.59× faster |
| linspace | 1,024 elements | 3,393.2 | 353.5 | 9.60× faster |
| linspace: endpoint=False | 8 samples | 2,610.0 | 270.0 | 9.67× faster |
| Output reuse: all | 512 × 3, float64 | 4,640.0 | 480.0 | 9.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| any | 1,024 elements | 1,677.5 | 172.5 | 9.72× faster |
| squared distance | 3 elements | 727.8 | 74.4 | 9.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| all | 3 elements | 1,113.0 | 112.4 | 9.90× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,905.0 | 190.0 | 10.03× faster |
| 2D vector squared distance | pre-existing rows | 727.6 | 71.7 | 10.15× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,804.0 | 176.0 | 10.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| random.randint | 3 elements | 2,433.0 | 236.0 | 10.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.0 | 700.0 | 10.36× faster |
| 3D vector distance | pre-existing rows | 1,175.9 | 112.8 | 10.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,350.0 | 700.0 | 10.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,430.0 | 230.0 | 10.57× faster |
| distance | 3 elements | 1,205.0 | 113.7 | 10.60× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,440.0 | 230.0 | 10.61× faster |
| 2D vector distance | pre-existing rows | 1,185.5 | 111.7 | 10.61× faster |
| determinant | 3 × 3 | 1,447.5 | 135.6 | 10.67× faster |
| 2D vector length (norm) | pre-existing rows | 834.5 | 77.6 | 10.75× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 170.0 | 10.76× faster |
| 3D vector length (norm) | pre-existing rows | 838.8 | 77.9 | 10.77× faster |
| linalg.norm | 3 elements | 841.9 | 77.7 | 10.84× faster |
| mean | 3 elements | 1,662.5 | 152.0 | 10.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,300.0 | 750.0 | 11.07× faster |
| linalg.det | 3 × 3 | 1,509.5 | 135.9 | 11.11× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,125.0 | 1,610.0 | 11.26× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,084.0 | 450.5 | 11.29× faster |
| Output reuse: mean | 8 × 3, float64 | 2,330.0 | 205.0 | 11.37× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 200.0 | 11.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,850.0 | 499.9 | 11.70× faster |
| tile | 3 elements | 1,757.5 | 146.0 | 12.04× faster |
| Output reuse: var | 8 × 3, float64 | 5,595.0 | 450.0 | 12.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 550.0 | 12.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 550.0 | 12.73× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,135.0 | 935.0 | 12.98× faster |
| argwhere | 3 elements | 1,418.3 | 109.0 | 13.01× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,938.0 | 225.5 | 13.03× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,261.0 | 172.5 | 13.11× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,710.0 | 130.0 | 13.15× faster |
| unique: return counts | 8 elements | 5,130.0 | 385.0 | 13.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 200.0 | 13.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 500.0 | 13.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,700.0 | 630.0 | 13.81× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,780.0 | 200.0 | 13.90× faster |
| Output reuse: std | 8 × 3, float64 | 5,885.0 | 420.0 | 14.01× faster |
| roll | 3 elements | 3,747.5 | 267.0 | 14.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 500.0 | 14.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 500.0 | 14.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 500.0 | 14.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 500.0 | 14.40× faster |
| nanmin | 3 elements, finite/NaN | 1,748.5 | 121.0 | 14.45× faster |
| normalize | 3 elements | 1,334.1 | 92.2 | 14.47× faster |
| unique: axis=0, return counts | 512 × 2 | 137,085.0 | 9,470.0 | 14.48× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,100.0 | 145.0 | 14.48× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,800.0 | 400.0 | 14.50× faster |
| nanmax | 3 elements, finite/NaN | 1,774.5 | 120.5 | 14.73× faster |
| 3D vector normalization | pre-existing rows | 1,373.9 | 93.0 | 14.77× faster |
| 2D vector normalization | pre-existing rows | 1,371.3 | 90.6 | 15.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| linspace | 3 elements | 2,670.8 | 174.7 | 15.29× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,580.0 | 495.0 | 15.31× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,670.0 | 480.0 | 15.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 400.0 | 16.00× faster |
| Arguments: unique equal nan | 8 elements | 4,995.0 | 310.0 | 16.11× faster |
| unique: axis=0, return index | 512 × 2 | 146,450.0 | 9,065.0 | 16.16× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,590.0 | 160.0 | 16.19× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,500.0 | 400.0 | 16.25× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,550.0 | 400.0 | 16.38× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,650.0 | 9,420.0 | 16.42× faster |
| Arguments: unique options | 8 elements | 8,770.0 | 530.0 | 16.55× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,830.0 | 350.0 | 16.66× faster |
| Array protocol: contains | 3 int64 elements | 992.9 | 59.6 | 16.66× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 30,065.5 | 1,775.0 | 16.94× faster |
| Arguments: var correction | 8 × 3, float64 | 5,670.0 | 330.0 | 17.18× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,950.0 | 217.5 | 18.16× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,650.0 | 300.0 | 18.83× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,903.0 | 206.5 | 18.90× faster |
| nansum | 3 elements, finite/NaN | 2,440.5 | 126.5 | 19.29× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,975.0 | 300.0 | 19.92× faster |
| Arguments: std correction | 8 × 3, float64 | 5,970.0 | 295.0 | 20.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,195.0 | 300.0 | 20.65× faster |
| unique | 3 elements | 4,000.0 | 191.2 | 20.92× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,005.0 | 650.0 | 27.70× faster |
| isclose | 3 elements | 8,612.5 | 268.5 | 32.08× faster |
| std | 3 elements | 5,278.5 | 154.5 | 34.17× faster |
| unique: axis=0, return index | 8 × 2 | 14,530.0 | 410.0 | 35.44× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,175.0 | 555.0 | 36.35× faster |
| var | 3 elements | 4,944.5 | 125.5 | 39.40× faster |
| unique: axis=0, return counts | 8 × 2 | 16,500.0 | 410.0 | 40.24× faster |
| allclose | 3 elements | 9,565.0 | 188.5 | 50.74× faster |
| 3D vector cross product | pre-existing rows | 10,021.5 | 97.4 | 102.89× faster |
| cross | 3 elements | 10,078.0 | 97.6 | 103.26× faster |
| Array protocol: repr | 3 int64 elements | 11,396.0 | 86.2 | 132.20× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,703.5 | 204.0 | 150.51× faster |
| coplanar | 4 points | 12,656.0 | 66.0 | 191.76× faster |
| coplanar | 1,024 points | 812,244.0 | 986.5 | 823.36× faster |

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

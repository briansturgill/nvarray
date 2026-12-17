# nvarray common-path full benchmark (x86_64, linux)

**Run started** 2026-12-16 17:39 MST on **bill**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **2020/2125**
Median nvarray vs NumPy: **2.62× faster** · Average nvarray vs NumPy: **4.79× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Order queries: argmax **NumPy wins** | 256 × 128 float64, axis 1 | 11,593.7 | 60,850.4 | 5.25× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 10,320.6 | 48,817.2 | 4.73× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 8,781.1 | 32,861.5 | 3.74× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,854.1 | 33,807.5 | 3.43× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,450.5 | 52,501.0 | 3.40× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,085.6 | 28,347.9 | 3.12× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 21,783.8 | 66,347.4 | 3.05× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 8,603.6 | 20,858.8 | 2.42× slower |
| floor **NumPy wins** | 1,024 elements | 679.0 | 1,637.1 | 2.41× slower |
| ceil **NumPy wins** | 1,024 elements | 709.8 | 1,635.3 | 2.30× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 9,571.6 | 21,815.8 | 2.28× slower |
| trunc **NumPy wins** | 1,024 elements | 806.5 | 1,691.0 | 2.10× slower |
| rint **NumPy wins** | 1,024 elements | 838.0 | 1,694.0 | 2.02× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,700.0 | 8,800.5 | 1.87× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 15,253.7 | 28,265.4 | 1.85× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 9,100.0 | 1.82× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 8,100.0 | 1.76× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 9,350.0 | 1.73× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 630.0 | 1,067.5 | 1.69× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,900.0 | 8,300.0 | 1.69× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 8,850.5 | 1.67× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 1,400.0 | 2,185.1 | 1.56× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 8,100.0 | 1.56× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 1,410.0 | 2,160.0 | 1.53× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,550.0 | 8,200.5 | 1.48× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 870.0 | 1,270.0 | 1.46× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 741.5 | 1,080.0 | 1.46× slower |
| Column-major output: logical xor **NumPy wins** | 128 × 256, float64, transposed | 35,925.0 | 48,595.2 | 1.35× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 570.0 | 762.5 | 1.34× slower |
| Strided predicates: isneginf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 20,150.3 | 26,658.9 | 1.32× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 8,284.6 | 10,798.2 | 1.30× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 8,079.1 | 10,506.1 | 1.30× slower |
| operator.right shift **NumPy wins** | 1,024 elements | 982.6 | 1,276.0 | 1.30× slower |
| Column-major output: logical not **NumPy wins** | 128 × 256, float64, transposed | 22,372.3 | 29,005.4 | 1.30× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 8,362.6 | 10,728.7 | 1.28× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 16,950.0 | 21,500.0 | 1.27× slower |
| Column-major output: less equal **NumPy wins** | 128 × 256, float64, transposed | 8,214.6 | 10,404.6 | 1.27× slower |
| Column-major output: logical and **NumPy wins** | 128 × 256, float64, transposed | 36,365.0 | 46,031.2 | 1.27× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 600.5 | 758.5 | 1.26× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 764.5 | 964.5 | 1.26× slower |
| right shift **NumPy wins** | 1,024 elements | 888.1 | 1,116.4 | 1.26× slower |
| Strided predicates: isnan **NumPy wins** | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,344.5 | 4,194.1 | 1.25× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 598.0 | 747.5 | 1.25× slower |
| Strided predicates: isposinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 21,682.3 | 26,722.4 | 1.23× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 17,700.0 | 21,800.0 | 1.23× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 2,950.5 | 1.23× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 728.5 | 894.0 | 1.23× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 571.0 | 699.5 | 1.23× slower |
| maximum **NumPy wins** | 1,024 elements | 746.3 | 896.1 | 1.20× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 8,378.1 | 10,058.1 | 1.20× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 8,638.1 | 10,365.2 | 1.20× slower |
| fmin.different **NumPy wins** | 1,024 elements | 858.5 | 1,023.5 | 1.19× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 890.0 | 1,050.0 | 1.18× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 13,420.2 | 15,800.3 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 17,950.5 | 21,100.0 | 1.18× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 17,800.0 | 20,800.0 | 1.17× slower |
| fmin **NumPy wins** | 1,024 elements | 947.0 | 1,090.0 | 1.15× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 12,800.2 | 14,730.2 | 1.15× slower |
| minimum **NumPy wins** | 1,024 elements | 777.6 | 890.8 | 1.15× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,801.0 | 18,100.0 | 1.15× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 9,191.1 | 10,476.2 | 1.14× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 22,700.0 | 25,300.0 | 1.11× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 19,381.8 | 21,279.3 | 1.10× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 9,512.1 | 10,362.2 | 1.09× slower |
| sum method: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 60,535.8 | 65,725.9 | 1.09× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 24,001.0 | 26,050.5 | 1.09× slower |
| random.rand **NumPy wins** | 1,024 elements | 6,006.1 | 6,518.6 | 1.09× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,700.0 | 17,000.0 | 1.08× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 22,675.3 | 24,501.3 | 1.08× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 24,050.5 | 25,901.0 | 1.08× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 582.0 | 626.5 | 1.08× slower |
| Arguments: round decimals **NumPy wins** | 512 × 3, float64 | 4,570.1 | 4,910.1 | 1.07× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 7,230.1 | 7,705.2 | 1.07× slower |
| operator.left shift **NumPy wins** | 1,024 elements | 897.5 | 954.4 | 1.06× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,301.0 | 16,200.0 | 1.06× slower |
| Column-major output: bitwise and **NumPy wins** | 128 × 256, int64, transposed | 12,038.7 | 12,689.2 | 1.05× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 9,752.6 | 10,266.6 | 1.05× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 15,400.0 | 16,200.0 | 1.05× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,100.0 | 2,200.0 | 1.05× slower |
| sum function: dtype=bool **NumPy wins** | 512 × 4 × 3, float64 | 63,790.9 | 66,775.9 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 22,900.0 | 23,900.0 | 1.04× slower |
| Arguments: divmod partial out **NumPy wins** | 512 × 3, float64 | 16,420.2 | 17,100.3 | 1.04× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 12,338.2 | 12,829.2 | 1.04× slower |
| floor divide **NumPy wins** | 1,024 elements | 8,342.8 | 8,673.0 | 1.04× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 895.0 | 930.0 | 1.04× slower |
| Column-major output: bitwise or **NumPy wins** | 128 × 256, int64, transposed | 12,290.2 | 12,717.2 | 1.03× slower |
| isnan **NumPy wins** | 1,024 elements | 637.5 | 659.0 | 1.03× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 12,396.7 | 12,797.2 | 1.03× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 15,600.0 | 16,101.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 117.5 | 121.0 | 1.03× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, row-major output | 33,887.5 | 34,842.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 117.0 | 120.0 | 1.03× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 9,915.6 | 10,165.6 | 1.03× slower |
| divide **NumPy wins** | 1,024 elements | 948.5 | 972.3 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 120.5 | 123.5 | 1.02× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 860.0 | 880.0 | 1.02× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,900.0 | 18,200.0 | 1.02× slower |
| logical xor **NumPy wins** | 1,024 elements | 1,591.3 | 1,614.6 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 122.0 | 123.5 | 1.01× slower |
| Output reuse: logical not **NumPy wins** | 512 × 3, float64 | 1,510.1 | 1,520.0 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 16,201.0 | 16,300.0 | 1.01× slower |
| true divide **NumPy wins** | 1,024 elements | 956.8 | 959.2 | 1.00× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 28,100.4 | 28,140.4 | 1.00× slower |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,900.0 | 1,900.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 79.2 | 79.2 | same speed |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 16,300.0 | 16,200.0 | 1.01× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 640.0 | 636.0 | 1.01× faster |
| exp | 1,024 elements | 5,637.1 | 5,597.6 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,135.1 | 9,050.2 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 48,800.0 | 48,301.0 | 1.01× faster |
| arcsinh | 1,024 elements | 18,184.8 | 17,998.8 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 17,020.2 | 16,770.3 | 1.01× faster |
| Output reuse: sin | 512 × 3, float64 | 8,830.2 | 8,690.2 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 16,200.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,815.1 | 11,600.1 | 1.02× faster |
| divmod | 1,024 elements | 9,649.2 | 9,432.0 | 1.02× faster |
| expm1 | 1,024 elements | 5,602.1 | 5,473.6 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 25,500.5 | 24,900.0 | 1.02× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,445.1 | 9,220.1 | 1.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 16,601.0 | 16,200.5 | 1.02× faster |
| power | 1,024 elements | 13,993.2 | 13,648.2 | 1.03× faster |
| sinh | 1,024 elements | 11,633.2 | 11,346.2 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 294.2 | 286.6 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 14,800.0 | 1.03× faster |
| Arguments: asarray copy | 8 × 3, float64 | 185.0 | 180.0 | 1.03× faster |
| Output reuse: sign | 512 × 3, float64 | 1,730.1 | 1,680.0 | 1.03× faster |
| Output reuse: power | 512 × 3, float64 | 21,010.3 | 20,400.3 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 16,400.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 16,101.0 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 49,801.0 | 48,301.0 | 1.03× faster |
| arctan2 | 1,024 elements | 14,816.2 | 14,364.2 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,950.5 | 17,400.5 | 1.03× faster |
| Output reuse: log | 512 × 3, float64 | 7,330.1 | 7,090.1 | 1.03× faster |
| log10 | 1,024 elements | 8,590.1 | 8,307.6 | 1.03× faster |
| logical and | 1,024 elements | 1,616.7 | 1,563.1 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 16,500.0 | 15,950.5 | 1.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 67,725.9 | 65,460.9 | 1.03× faster |
| vecdot | 1,024 elements | 899.0 | 867.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 128,246.3 | 123,679.8 | 1.04× faster |
| remainder | 1,024 elements | 7,408.9 | 7,141.9 | 1.04× faster |
| Array protocol: len | 3 int64 elements | 83.0 | 79.9 | 1.04× faster |
| left shift | 1,024 elements | 792.7 | 763.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,200.0 | 20,400.0 | 1.04× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,220.1 | 9,830.2 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 25,900.0 | 24,901.0 | 1.04× faster |
| pow | 1,024 elements | 14,244.2 | 13,679.2 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,500.0 | 20,600.0 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,455.1 | 8,095.2 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 17,350.5 | 16,600.0 | 1.05× faster |
| Output reuse: clip | 512 × 3, float64 | 3,230.1 | 3,090.1 | 1.05× faster |
| isfinite | 1,024 elements | 749.0 | 716.5 | 1.05× faster |
| Array method: tolist | 3 elements | 226.4 | 216.3 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 17,900.0 | 17,100.0 | 1.05× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 33,201.0 | 31,700.5 | 1.05× faster |
| mod | 1,024 elements | 7,385.5 | 7,043.9 | 1.05× faster |
| arcsin | 1,024 elements | 6,610.6 | 6,304.6 | 1.05× faster |
| arctan | 1,024 elements | 6,383.6 | 6,083.6 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 16,901.0 | 16,100.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 108,208.5 | 103,017.5 | 1.05× faster |
| log1p | 1,024 elements | 6,912.6 | 6,578.1 | 1.05× faster |
| in-place mod | 1,024 elements | 8,000.0 | 7,600.0 | 1.05× faster |
| tan | 1,024 elements | 8,403.3 | 7,963.8 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 190.0 | 180.0 | 1.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,650.5 | 14,800.0 | 1.06× faster |
| log | 1,024 elements | 5,489.1 | 5,190.1 | 1.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,700.1 | 8,215.1 | 1.06× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,920.3 | 19,695.3 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 17,101.0 | 1.06× faster |
| sin out | 512 elements | 3,520.1 | 3,305.0 | 1.07× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,471.0 | 64,216.0 | 1.07× faster |
| arccos | 1,024 elements | 6,712.4 | 6,289.3 | 1.07× faster |
| Array method: transpose | 1,024 elements | 317.5 | 297.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,300.0 | 17,100.0 | 1.07× faster |
| sin | 1,024 elements | 6,394.7 | 5,975.2 | 1.07× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 34,700.0 | 32,400.5 | 1.07× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,500.0 | 1,400.0 | 1.07× faster |
| Output reuse: cos | 512 × 3, float64 | 8,555.1 | 7,965.1 | 1.07× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 1,300.0 | 1.08× faster |
| integer mod | 1,024 elements, int64 | 7,746.4 | 7,169.5 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,200.0 | 1.08× faster |
| Array method: reshape | 1,024 elements | 279.9 | 258.0 | 1.08× faster |
| logical not | 1,024 elements | 1,133.6 | 1,044.1 | 1.09× faster |
| operator.floordiv | 1,024 elements | 8,949.2 | 8,236.2 | 1.09× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 19,000.0 | 1.09× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,931.1 | 7,265.4 | 1.09× faster |
| integer remainder | 1,024 elements, int64 | 7,752.0 | 7,100.4 | 1.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,750.5 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 2,914.0 | 2,661.7 | 1.09× faster |
| Array method: transpose | 3 elements | 308.5 | 281.5 | 1.10× faster |
| integer greater | 1,024 elements, int64 | 724.1 | 657.4 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 15,500.0 | 1.10× faster |
| integer less | 1,024 elements, int64 | 732.0 | 662.4 | 1.11× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,300.0 | 6,600.5 | 1.11× faster |
| Output reuse: tan | 512 × 3, float64 | 11,510.2 | 10,400.1 | 1.11× faster |
| Array method: tolist | 1,024 elements | 24,461.3 | 22,052.8 | 1.11× faster |
| integer operator.greater | 1,024 elements, int64 | 772.6 | 695.7 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| integer less equal | 1,024 elements, int64 | 729.8 | 656.2 | 1.11× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,691.6 | 7,814.1 | 1.11× faster |
| integer greater equal | 1,024 elements, int64 | 737.2 | 660.8 | 1.12× faster |
| cos | 1,024 elements | 6,886.9 | 6,168.4 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 190.0 | 170.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 104,883.5 | 93,672.3 | 1.12× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 720.0 | 1.12× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 14,100.0 | 1.13× faster |
| sign | 1,024 elements | 1,253.1 | 1,110.3 | 1.13× faster |
| Output reuse: log2 | 512 × 3, float64 | 7,700.1 | 6,810.1 | 1.13× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,210.0 | 1,070.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 327.0 | 288.0 | 1.14× faster |
| Array method: tobytes | 3 elements | 167.1 | 146.8 | 1.14× faster |
| around.decimals | 1,024 elements | 4,465.6 | 3,920.6 | 1.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 773.8 | 678.4 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,982.6 | 2,609.5 | 1.14× faster |
| Array method: max | 1,024 elements | 861.6 | 753.3 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 84,617.7 | 73,707.5 | 1.15× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,600.0 | 6,600.0 | 1.15× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,800.0 | 18,900.0 | 1.15× faster |
| log2 | 1,024 elements | 5,661.1 | 4,905.6 | 1.15× faster |
| Output reuse: remainder | 512 × 3, float64 | 11,125.2 | 9,595.1 | 1.16× faster |
| remainder | 3 elements | 434.4 | 374.4 | 1.16× faster |
| mod | 3 elements | 434.1 | 373.9 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 14,100.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 4,900.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 5,050.5 | 1.17× faster |
| integer operator.less | 1,024 elements, int64 | 810.1 | 691.7 | 1.17× faster |
| Array method: reshape | 3 elements | 292.1 | 248.9 | 1.17× faster |
| empty | 1,024 elements | 225.1 | 191.7 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 435.4 | 370.5 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 200.0 | 170.0 | 1.18× faster |
| power | 3 elements | 452.1 | 384.1 | 1.18× faster |
| Output reuse: sinh | 8 × 3, float64 | 660.1 | 560.0 | 1.18× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 59,361.3 | 50,358.2 | 1.18× faster |
| round.decimals | 1,024 elements | 4,586.1 | 3,888.6 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 228.5 | 192.5 | 1.19× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 32,851.5 | 27,621.9 | 1.19× faster |
| pow | 3 elements | 451.5 | 379.2 | 1.19× faster |
| Output reuse: log1p | 8 × 3, float64 | 560.0 | 470.0 | 1.19× faster |
| random.uniform | 1,024 elements | 7,875.6 | 6,607.6 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 5,000.0 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 450.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 4,900.0 | 1.20× faster |
| Output reuse: expm1 | 8 × 3, float64 | 530.0 | 440.0 | 1.20× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 18,900.5 | 15,601.0 | 1.21× faster |
| around | 1,024 elements | 1,943.5 | 1,604.0 | 1.21× faster |
| Output reuse: log10 | 8 × 3, float64 | 600.0 | 495.0 | 1.21× faster |
| Array method: ravel | 1,024 elements | 205.9 | 169.6 | 1.21× faster |
| fmax | 1,024 elements | 1,299.5 | 1,065.5 | 1.22× faster |
| argmax | 1,024 elements | 1,698.0 | 1,392.0 | 1.22× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 621.0 | 508.0 | 1.22× faster |
| bincount | 1,024 elements | 1,334.0 | 1,091.0 | 1.22× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 606.5 | 494.5 | 1.23× faster |
| Array method: min | 1,024 elements | 1,099.4 | 893.3 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 210.0 | 170.0 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,760.0 | 1,420.0 | 1.24× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,310.0 | 1,850.0 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| round | 1,024 elements | 2,039.2 | 1,627.3 | 1.25× faster |
| integer operator.greater equal | 1,024 elements, int64 | 816.2 | 648.8 | 1.26× faster |
| Output reuse: arcsin | 8 × 3, float64 | 580.0 | 460.0 | 1.26× faster |
| Output reuse: log2 | 8 × 3, float64 | 530.0 | 420.0 | 1.26× faster |
| Array method: ravel | 3 elements | 211.0 | 166.7 | 1.27× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 32,995.5 | 26,039.9 | 1.27× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 330.0 | 1.27× faster |
| floor divide | 3 elements | 432.6 | 338.7 | 1.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 3,200.0 | 1.28× faster |
| Column-major output: add | 16 × 8, float64, transposed | 637.0 | 494.5 | 1.29× faster |
| sqrt | 1,024 elements | 1,102.1 | 851.6 | 1.29× faster |
| Output reuse: exp | 8 × 3, float64 | 570.0 | 440.0 | 1.30× faster |
| integer divmod | 1,024 elements, int64 | 9,221.8 | 7,081.9 | 1.30× faster |
| Output reuse: log | 8 × 3, float64 | 550.0 | 420.0 | 1.31× faster |
| integer absolute | 1,024 elements, int64 | 805.4 | 615.0 | 1.31× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,150.0 | 1,640.0 | 1.31× faster |
| integer equal | 1,024 elements, int64 | 676.1 | 514.6 | 1.31× faster |
| Output reuse: trunc | 8 × 3, float64 | 460.0 | 350.0 | 1.31× faster |
| integer not equal | 1,024 elements, int64 | 700.4 | 528.7 | 1.32× faster |
| zeros | 1,024 elements | 373.2 | 281.7 | 1.32× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 18,754.8 | 14,135.2 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 4,650.5 | 3,500.0 | 1.33× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 18,930.3 | 14,243.2 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 5,100.0 | 1.33× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.5 | 3,000.0 | 1.33× faster |
| nvarray | 3 elements | 200.3 | 149.2 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 3,100.0 | 1.35× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,400.0 | 1.36× faster |
| square | 3 elements | 439.5 | 323.5 | 1.36× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,400.0 | 1,030.0 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,450.5 | 1,800.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 4,900.5 | 1.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,200.0 | 3,800.0 | 1.37× faster |
| sqrt out | 512 elements | 890.0 | 650.0 | 1.37× faster |
| Column-major output: add | 128 × 256, float64, transposed | 19,051.3 | 13,902.7 | 1.37× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,480.1 | 1,080.0 | 1.37× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,540.0 | 1,120.0 | 1.38× faster |
| integer operator.equal | 1,024 elements, int64 | 723.9 | 526.4 | 1.38× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,390.0 | 1,010.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,600.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,600.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,000.0 | 5,050.5 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 3,100.0 | 1.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,150.5 | 3,700.0 | 1.39× faster |
| Output reuse: signbit | 512 × 3, float64 | 710.0 | 510.0 | 1.39× faster |
| Output reuse: square | 512 × 3, float64 | 850.1 | 610.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,850.5 | 4,900.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,000.0 | 1.40× faster |
| Output reuse: divide | 512 × 3, float64 | 1,460.1 | 1,040.0 | 1.40× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,350.0 | 960.0 | 1.41× faster |
| zeros | 3 elements | 220.2 | 156.2 | 1.41× faster |
| empty | 3 elements | 198.7 | 140.9 | 1.41× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,100.0 | 780.0 | 1.41× faster |
| integer operator.not equal | 1,024 elements, int64 | 752.5 | 532.2 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 766.4 | 539.9 | 1.42× faster |
| trunc | 3 elements | 494.0 | 348.0 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 840.5 | 590.8 | 1.42× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 58,400.8 | 40,970.6 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 750.0 | 1.43× faster |
| isinf | 1,024 elements | 766.5 | 537.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 3,000.0 | 1.43× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,760.2 | 9,580.1 | 1.44× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,290.0 | 2,280.1 | 1.44× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,639.5 | 2,501.0 | 1.46× faster |
| float64 | scalar 3 | 190.0 | 130.5 | 1.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 707.1 | 484.7 | 1.46× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 408.0 | 278.9 | 1.46× faster |
| integer operator.multiply | 1,024 elements, int64 | 839.1 | 572.8 | 1.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,000.0 | 1.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,060.1 | 4,130.1 | 1.47× faster |
| float64 | scalar 1,024 | 195.5 | 133.0 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 7,783.8 | 5,283.8 | 1.47× faster |
| integer multiply | 1,024 elements, int64 | 813.1 | 551.5 | 1.47× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,300.1 | 880.0 | 1.48× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,150.0 | 1.48× faster |
| less | 1,024 elements | 640.2 | 433.0 | 1.48× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 38,609.5 | 26,029.4 | 1.48× faster |
| nvarray | 1,024 elements | 330.6 | 222.0 | 1.49× faster |
| Output reuse: round | 512 × 3, float64 | 2,000.0 | 1,340.0 | 1.49× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 25,720.9 | 17,207.7 | 1.49× faster |
| interp.periodic | 1,024 elements | 36,302.5 | 24,230.8 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,800.0 | 1,200.0 | 1.50× faster |
| Array method: astype | 1,024 elements | 968.8 | 642.0 | 1.51× faster |
| Output reuse: floor divide | 8 × 3, float64 | 845.1 | 560.0 | 1.51× faster |
| integer abs | 1,024 elements, int64 | 773.8 | 510.7 | 1.52× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,300.0 | 6,750.0 | 1.53× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 602.0 | 394.5 | 1.53× faster |
| equal | 1,024 elements | 628.7 | 411.4 | 1.53× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 669.0 | 437.0 | 1.53× faster |
| Output reuse: power | 8 × 3, float64 | 980.0 | 640.0 | 1.53× faster |
| greater equal | 1,024 elements | 634.9 | 414.6 | 1.53× faster |
| integer true divide | 1,024 elements, int64 | 2,394.0 | 1,557.1 | 1.54× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,800.0 | 2,470.0 | 1.54× faster |
| signbit | 1,024 elements | 682.0 | 442.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,850.5 | 1.54× faster |
| multiply | 1,024 elements | 768.7 | 497.4 | 1.55× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| integer subtract | 1,024 elements, int64 | 747.6 | 482.2 | 1.55× faster |
| greater | 1,024 elements | 645.9 | 416.5 | 1.55× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,899.1 | 3,803.1 | 1.55× faster |
| iterable | 3 elements | 188.5 | 121.5 | 1.55× faster |
| integer divide | 1,024 elements, int64 | 2,388.6 | 1,536.7 | 1.55× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,400.0 | 900.0 | 1.56× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 4,029.6 | 2,586.5 | 1.56× faster |
| hypot | 1,024 elements | 9,358.5 | 6,004.3 | 1.56× faster |
| subtract | 1,024 elements | 768.7 | 491.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,900.5 | 7,600.0 | 1.57× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,885.3 | 36,316.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,410.1 | 900.0 | 1.57× faster |
| not equal | 1,024 elements | 644.3 | 411.1 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,650.5 | 14,450.5 | 1.57× faster |
| integer add | 1,024 elements, int64 | 746.2 | 475.3 | 1.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 2,800.0 | 1.57× faster |
| array | 3 elements | 366.3 | 232.8 | 1.57× faster |
| deg2rad | 3 elements | 364.0 | 231.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,350.5 | 7,200.0 | 1.58× faster |
| Array method: prod | 1,024 elements | 1,951.0 | 1,235.5 | 1.58× faster |
| operator.divmod | 1,024 elements | 10,782.1 | 6,815.3 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,515.3 | 1,589.5 | 1.58× faster |
| Array method: copy | 3 elements | 270.1 | 170.3 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,700.0 | 14,300.0 | 1.59× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,150.2 | 7,645.1 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.5 | 6,100.0 | 1.59× faster |
| iterable | 1,024 elements | 189.5 | 119.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,200.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,200.0 | 7,000.0 | 1.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,700.0 | 13,500.0 | 1.61× faster |
| Column-major output: less | 16 × 8, float64, transposed | 603.0 | 375.0 | 1.61× faster |
| less equal | 1,024 elements | 676.5 | 418.4 | 1.62× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 607.0 | 374.5 | 1.62× faster |
| linalg.norm | 1,024 elements | 1,670.8 | 1,030.6 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,200.0 | 14,300.5 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,100.0 | 13,600.0 | 1.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,220.0 | 750.0 | 1.63× faster |
| Output reuse: tan | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,050.5 | 3,100.0 | 1.63× faster |
| Output reuse: less | 512 × 3, float64 | 880.0 | 540.0 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D vector component-wise multiplication | pre-existing rows | 454.7 | 278.2 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,100.5 | 13,500.0 | 1.64× faster |
| Array method: flatten | 3 elements | 289.7 | 176.8 | 1.64× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 631.5 | 384.5 | 1.64× faster |
| Column-major output: add | 16 × 8, int64, transposed | 617.5 | 375.5 | 1.64× faster |
| radians | 3 elements | 379.2 | 230.5 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,450.5 | 13,601.0 | 1.65× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 914.0 | 553.5 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 480.0 | 290.1 | 1.65× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 960.0 | 580.0 | 1.66× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,225.0 | 740.0 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,050.5 | 11,500.0 | 1.66× faster |
| vector norm: ord=3, axis=0 | 512 elements | 16,100.3 | 9,715.2 | 1.66× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 636.5 | 384.0 | 1.66× faster |
| Output reuse: greater | 512 × 3, float64 | 880.0 | 530.0 | 1.66× faster |
| Output reuse: greater equal | 512 × 3, float64 | 880.0 | 530.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,500.0 | 14,100.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.5 | 3,000.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,500.5 | 2,700.0 | 1.67× faster |
| add | 1,024 elements | 827.9 | 496.6 | 1.67× faster |
| add | 3 elements | 395.8 | 237.4 | 1.67× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 640.0 | 383.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 510.0 | 305.1 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,050.5 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,400.5 | 12,200.0 | 1.67× faster |
| random.seed | seed value | 1,677.5 | 1,003.0 | 1.67× faster |
| Output reuse: cos | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| multiply | 3 elements | 413.5 | 246.2 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,200.0 | 1.68× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 629.0 | 373.5 | 1.68× faster |
| Output reuse: less equal | 512 × 3, float64 | 910.0 | 540.0 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,650.0 | 12,250.5 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 801.5 | 474.9 | 1.69× faster |
| square | 1,024 elements | 809.5 | 479.5 | 1.69× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 801.0 | 473.5 | 1.69× faster |
| Output reuse: degrees | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,510.0 | 890.0 | 1.70× faster |
| Output reuse: equal | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| integer negative | 1,024 elements, int64 | 640.7 | 376.9 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 1,000.0 | 1.70× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 639.5 | 375.0 | 1.71× faster |
| degrees | 3 elements | 365.6 | 214.2 | 1.71× faster |
| subtract | 3 elements | 419.5 | 245.7 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 2,400.0 | 1.71× faster |
| unique | 1,024 elements | 18,255.8 | 10,665.1 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,701.0 | 11,500.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 565.0 | 1.72× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 642.5 | 374.0 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.5 | 2,850.0 | 1.72× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 56,228.8 | 32,687.0 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 740.0 | 430.0 | 1.72× faster |
| 3D vector component-wise multiplication | pre-existing rows | 469.2 | 272.1 | 1.72× faster |
| squeeze | 1 × 16 × 64 | 356.5 | 206.5 | 1.73× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,100.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 570.0 | 330.0 | 1.73× faster |
| normalize | 1,024 elements | 3,179.6 | 1,839.5 | 1.73× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,230.0 | 710.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,000.0 | 1.73× faster |
| Output reuse: sin | 8 × 3, float64 | 555.0 | 320.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,300.0 | 11,700.0 | 1.74× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,360.0 | 1,360.0 | 1.74× faster |
| Output reuse: arccos | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,692.5 | 1,551.0 | 1.74× faster |
| Output reuse: isnan | 512 × 3, float64 | 730.0 | 420.0 | 1.74× faster |
| 2D vector subtraction | pre-existing rows | 465.3 | 267.4 | 1.74× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 750.1 | 430.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,700.0 | 10,700.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,200.0 | 2,400.0 | 1.75× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,200.0 | 1.75× faster |
| rad2deg | 3 elements | 369.7 | 211.2 | 1.75× faster |
| Array protocol: unpickle | 1,024 int64 elements | 5,298.3 | 3,022.8 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,850.5 | 1.75× faster |
| Output reuse: not equal | 512 × 3, float64 | 930.0 | 530.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,550.5 | 11,700.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.5 | 6,200.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,750.0 | 2,700.0 | 1.76× faster |
| 3D vector subtraction | pre-existing rows | 471.0 | 267.5 | 1.76× faster |
| 2D vector addition | pre-existing rows | 451.5 | 256.3 | 1.76× faster |
| bitwise or | 1,024 elements | 757.9 | 429.2 | 1.77× faster |
| sin out | 8 elements | 460.0 | 260.0 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.1 | 310.0 | 1.77× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,030.0 | 580.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 900.0 | 1.78× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: remainder | 8 × 3, float64 | 820.0 | 460.0 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 2,800.0 | 1.79× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,090.0 | 610.0 | 1.79× faster |
| bitwise invert | 1,024 elements | 632.3 | 353.6 | 1.79× faster |
| 3D vector addition | pre-existing rows | 458.8 | 256.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.5 | 2,900.0 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 880.0 | 490.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 880.1 | 490.0 | 1.80× faster |
| logical or | 3 elements | 395.8 | 220.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| invert | 1,024 elements | 639.7 | 355.1 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,300.5 | 10,700.0 | 1.80× faster |
| isscalar | 1,024 elements | 813.0 | 450.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,600.0 | 1.81× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,650.0 | 1,465.1 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| concatenate | 1,024 elements | 1,108.0 | 611.0 | 1.81× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 745.0 | 410.0 | 1.82× faster |
| integer operator.negative | 1,024 elements, int64 | 653.4 | 359.2 | 1.82× faster |
| fabs | 3 elements | 440.0 | 241.0 | 1.83× faster |
| Output reuse: rint | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,050.0 | 14,800.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.5 | 3,000.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,650.5 | 900.0 | 1.83× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,878.0 | 1,022.5 | 1.84× faster |
| bitwise not | 1,024 elements | 648.6 | 352.9 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,600.0 | 2,500.0 | 1.84× faster |
| divide | 3 elements | 400.5 | 216.9 | 1.85× faster |
| empty like | 3 elements | 374.0 | 202.5 | 1.85× faster |
| negative | 1,024 elements | 653.1 | 352.2 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,600.5 | 11,100.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,850.0 | 1.86× faster |
| integer operator.subtract | 1,024 elements, int64 | 762.9 | 409.9 | 1.86× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,900.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 5,400.0 | 2,900.0 | 1.86× faster |
| integer operator.power | 1,024 elements, int64 | 2,056.7 | 1,104.4 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,600.0 | 11,050.5 | 1.86× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,100.1 | 590.1 | 1.86× faster |
| clip | 1,024 elements | 3,087.5 | 1,655.7 | 1.86× faster |
| logical and | 3 elements | 425.8 | 228.2 | 1.87× faster |
| integer power | 1,024 elements, int64 | 1,992.3 | 1,067.2 | 1.87× faster |
| Output reuse: invert | 512 × 3, int64 | 860.0 | 460.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,050.5 | 2,700.0 | 1.87× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| logical xor | 3 elements | 415.7 | 222.1 | 1.87× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,750.5 | 2,000.0 | 1.88× faster |
| integer operator.invert | 1,024 elements, int64 | 639.6 | 340.7 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 1,997.8 | 1,064.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 470.0 | 250.0 | 1.88× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,740.1 | 4,116.6 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,600.0 | 850.5 | 1.88× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 850.0 | 1.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,000.0 | 13,801.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,150.0 | 2,200.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 900.0 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| operator.xor | 1,024 elements | 885.7 | 468.5 | 1.89× faster |
| true divide | 3 elements | 408.7 | 216.1 | 1.89× faster |
| Arguments: fromiter count | 8 Python integers | 890.0 | 470.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,900.0 | 1.90× faster |
| operator.divmod | 3 elements | 1,097.1 | 578.1 | 1.90× faster |
| frombuffer.writable | 3 elements | 284.0 | 149.5 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 570.0 | 300.0 | 1.90× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,690.1 | 1,415.1 | 1.90× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 970.0 | 510.0 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,950.5 | 2,600.0 | 1.90× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,400.0 | 13,800.0 | 1.91× faster |
| Output reuse: ceil | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| Array method: all | 1,024 elements | 1,541.7 | 804.2 | 1.92× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 4,550.0 | 2,370.0 | 1.92× faster |
| argmin | 1,024 elements | 1,664.0 | 866.5 | 1.92× faster |
| integer operator.add | 1,024 elements, int64 | 859.3 | 447.3 | 1.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,300.5 | 14,200.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,000.0 | 2,600.0 | 1.92× faster |
| Arguments: argsort descending | 512 × 3, float64 | 11,605.1 | 6,020.1 | 1.93× faster |
| bitwise xor | 1,024 elements | 779.4 | 404.0 | 1.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,700.5 | 12,800.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,700.0 | 10,200.0 | 1.93× faster |
| Array method: astype | 3 elements | 416.5 | 215.6 | 1.93× faster |
| Output reuse: add | 512 × 3, float64 | 1,140.0 | 590.1 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,800.0 | 3,000.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,500.0 | 10,051.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,700.0 | 1.94× faster |
| arccos | 3 elements | 374.1 | 192.4 | 1.94× faster |
| arctan2 | 3 elements | 445.7 | 229.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| bitwise invert | 3 elements | 364.4 | 187.1 | 1.95× faster |
| Output reuse: isfinite | 512 × 3, float64 | 780.0 | 400.0 | 1.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,800.5 | 12,700.0 | 1.95× faster |
| log1p | 3 elements | 490.0 | 250.5 | 1.96× faster |
| integer operator.multiply | 3 elements, int64 | 460.6 | 235.0 | 1.96× faster |
| integer multiply | 3 elements, int64 | 416.3 | 212.1 | 1.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,950.5 | 12,200.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 5,600.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.5 | 2,900.0 | 1.97× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 340.0 | 1.97× faster |
| Output reuse: divide | 8 × 3, float64 | 670.0 | 340.0 | 1.97× faster |
| fmax | 3 elements | 527.0 | 267.0 | 1.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,400.0 | 11,850.5 | 1.97× faster |
| bitwise not | 3 elements | 363.0 | 183.8 | 1.97× faster |
| integer add | 3 elements, int64 | 413.2 | 208.7 | 1.98× faster |
| Arguments: bincount weights | 8 elements | 585.0 | 295.0 | 1.98× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 15,356.7 | 7,733.6 | 1.99× faster |
| integer subtract | 3 elements, int64 | 411.1 | 206.9 | 1.99× faster |
| sinh | 3 elements | 493.0 | 248.0 | 1.99× faster |
| integer negative | 3 elements, int64 | 369.8 | 186.0 | 1.99× faster |
| integer divmod | 3 elements, int64 | 969.0 | 486.0 | 1.99× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,669.1 | 4,847.6 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,750.0 | 11,400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,800.0 | 5,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 900.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| sqrt out | 8 elements | 460.0 | 230.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 920.0 | 460.0 | 2.00× faster |
| invert | 3 elements | 365.2 | 182.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.5 | 450.0 | 2.00× faster |
| abs | 1,024 elements | 699.8 | 349.2 | 2.00× faster |
| 2D vector component-wise division | pre-existing rows | 458.3 | 228.6 | 2.00× faster |
| bitwise and | 1,024 elements | 784.1 | 391.0 | 2.01× faster |
| empty like | 1,024 elements | 408.5 | 203.0 | 2.01× faster |
| 3D vector component-wise division | pre-existing rows | 462.2 | 229.2 | 2.02× faster |
| isscalar | 3 elements | 814.5 | 403.5 | 2.02× faster |
| signbit | 3 elements | 434.5 | 215.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,300.0 | 4,600.5 | 2.02× faster |
| frombuffer.writable | 1,024 elements | 301.5 | 149.0 | 2.02× faster |
| fromiter | 3 elements | 768.0 | 378.5 | 2.03× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 330.0 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,300.5 | 3,100.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,800.5 | 11,200.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.5 | 5,600.0 | 2.04× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 2,700.0 | 2.04× faster |
| ptp | 1,024 elements | 2,953.0 | 1,449.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,650.0 | 1,300.0 | 2.04× faster |
| fmin | 3 elements | 525.0 | 257.0 | 2.04× faster |
| log10 | 3 elements | 486.5 | 238.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,701.0 | 11,100.0 | 2.05× faster |
| Output reuse: sign | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| arcsinh | 3 elements | 513.5 | 251.0 | 2.05× faster |
| integer positive | 3 elements, int64 | 363.9 | 177.8 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,650.5 | 5,200.0 | 2.05× faster |
| integer floor divide | 3 elements, int64 | 433.2 | 211.3 | 2.05× faster |
| tan | 3 elements | 375.0 | 182.9 | 2.05× faster |
| Output reuse: left shift | 8 × 3, int64 | 760.0 | 370.0 | 2.05× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,910.1 | 1,900.0 | 2.06× faster |
| integer remainder | 3 elements, int64 | 428.9 | 208.3 | 2.06× faster |
| Output reuse: add | 8 × 3, float64 | 680.1 | 330.1 | 2.06× faster |
| integer mod | 3 elements, int64 | 429.2 | 208.2 | 2.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,600.0 | 2,230.0 | 2.06× faster |
| sin | 3 elements | 367.0 | 177.8 | 2.06× faster |
| ndim | 1,024 elements | 287.0 | 139.0 | 2.06× faster |
| size | 3 elements | 318.0 | 154.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,200.5 | 5,900.0 | 2.07× faster |
| bitwise or | 3 elements | 412.2 | 199.2 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 2,800.0 | 2.07× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 700.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,200.0 | 5,400.0 | 2.07× faster |
| ndim | 3 elements | 287.5 | 138.5 | 2.08× faster |
| isinf | 3 elements | 422.0 | 203.0 | 2.08× faster |
| take | 1,024 elements | 2,534.0 | 1,217.5 | 2.08× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,350.0 | 2,090.0 | 2.08× faster |
| bitwise and | 3 elements | 413.3 | 198.4 | 2.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| cos | 3 elements | 381.3 | 183.0 | 2.08× faster |
| floor | 3 elements | 400.9 | 192.4 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,550.5 | 11,300.0 | 2.08× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,147.6 | 3,425.0 | 2.09× faster |
| Array protocol: pickle | 1,024 int64 elements | 9,119.8 | 4,366.6 | 2.09× faster |
| concatenate | 3 elements | 657.0 | 314.5 | 2.09× faster |
| left shift | 3 elements | 410.4 | 196.4 | 2.09× faster |
| absolute | 1,024 elements | 721.7 | 345.1 | 2.09× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.5 | 1,100.0 | 2.09× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| integer absolute | 3 elements, int64 | 379.5 | 181.1 | 2.10× faster |
| right shift | 3 elements | 410.1 | 195.5 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: signbit | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,050.5 | 500.0 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,500.0 | 10,700.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,900.0 | 2.10× faster |
| bitwise xor | 3 elements | 418.5 | 198.5 | 2.11× faster |
| hypot | 3 elements | 424.9 | 201.4 | 2.11× faster |
| size | 1,024 elements | 324.0 | 153.5 | 2.11× faster |
| ceil | 3 elements | 406.4 | 192.5 | 2.11× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 98,407.9 | 46,507.2 | 2.12× faster |
| logical not | 3 elements | 372.8 | 176.1 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 850.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,950.0 | 3,750.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,600.0 | 5,000.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 320.0 | 2.12× faster |
| isnan | 3 elements | 427.5 | 201.0 | 2.13× faster |
| operator.right shift | 3 elements | 472.3 | 221.1 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 2,900.0 | 2.14× faster |
| divmod | 3 elements | 970.2 | 453.7 | 2.14× faster |
| Array protocol: unpickle | 3 int64 elements | 5,324.2 | 2,488.6 | 2.14× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.0 | 355.0 | 2.14× faster |
| integer pow | 3 elements, int64 | 411.8 | 192.2 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,550.5 | 10,500.0 | 2.15× faster |
| rint | 3 elements | 436.0 | 203.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,800.0 | 2,700.0 | 2.15× faster |
| Array method: copy | 1,024 elements | 512.9 | 238.7 | 2.15× faster |
| Output reuse: vecdot | 8 × 3, float64 | 860.0 | 400.1 | 2.15× faster |
| sign | 3 elements | 376.4 | 175.1 | 2.15× faster |
| Output reuse: isnan | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: invert | 8 × 3, int64 | 430.0 | 200.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,600.0 | 10,500.5 | 2.15× faster |
| integer power | 3 elements, int64 | 413.9 | 192.2 | 2.15× faster |
| log | 3 elements | 493.5 | 229.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 320.0 | 2.16× faster |
| Array protocol: pickle | 3 int64 elements | 7,515.0 | 3,480.4 | 2.16× faster |
| log2 | 3 elements | 494.5 | 229.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,500.0 | 2.16× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,530.0 | 1,630.1 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,514.5 | 698.5 | 2.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,700.0 | 4,000.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| integer abs | 3 elements, int64 | 396.1 | 182.1 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| sqrt | 3 elements | 354.4 | 162.1 | 2.19× faster |
| integer less | 3 elements, int64 | 413.6 | 189.1 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,600.0 | 2,100.0 | 2.19× faster |
| Output reuse: negative | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| Output reuse: isinf | 512 × 3, float64 | 790.0 | 360.0 | 2.19× faster |
| integer less equal | 3 elements, int64 | 414.1 | 188.7 | 2.19× faster |
| expm1 | 3 elements | 504.0 | 229.5 | 2.20× faster |
| operator.floordiv | 3 elements | 512.2 | 233.1 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 618.0 | 281.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 880.0 | 400.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| isfinite | 3 elements | 484.0 | 220.0 | 2.20× faster |
| where | 1,024 elements | 1,920.6 | 872.7 | 2.20× faster |
| equal | 3 elements | 419.7 | 190.7 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,400.0 | 2.21× faster |
| arctan | 3 elements | 490.0 | 221.5 | 2.21× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 700.0 | 2.21× faster |
| exp | 3 elements | 500.5 | 226.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,600.5 | 10,200.0 | 2.22× faster |
| integer equal | 3 elements, int64 | 414.0 | 186.6 | 2.22× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,100.0 | 4,100.0 | 2.22× faster |
| fmin.different | 3 elements | 458.5 | 206.5 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 450.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,700.0 | 2.22× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Array method: flatten | 1,024 elements | 526.0 | 236.7 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,450.0 | 2,000.0 | 2.23× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,710.0 | 1,215.0 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 465.5 | 208.5 | 2.23× faster |
| integer greater | 3 elements, int64 | 415.0 | 185.7 | 2.23× faster |
| less | 3 elements | 427.7 | 191.3 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,590.1 | 710.0 | 2.24× faster |
| not equal | 3 elements | 429.9 | 191.9 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 7,200.0 | 3,200.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| integer operator.remainder | 3 elements, int64 | 471.5 | 209.5 | 2.25× faster |
| positive | 3 elements | 372.9 | 165.0 | 2.26× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,825.2 | 5,230.1 | 2.26× faster |
| integer operator.subtract | 3 elements, int64 | 502.7 | 222.1 | 2.26× faster |
| arcsin | 3 elements | 525.5 | 232.0 | 2.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 750.0 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.5 | 750.0 | 2.27× faster |
| greater | 3 elements | 434.5 | 191.5 | 2.27× faster |
| integer operator.power | 3 elements, int64 | 448.6 | 197.7 | 2.27× faster |
| absolute | 3 elements | 377.6 | 166.3 | 2.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,100.0 | 4,000.0 | 2.27× faster |
| Arguments: transpose axes | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| integer maximum | 3 elements, int64 | 418.3 | 183.6 | 2.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,400.0 | 8,500.0 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 36,210.0 | 15,816.7 | 2.29× faster |
| maximum | 3 elements | 425.7 | 185.8 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 3D vector absolute value | pre-existing rows | 395.4 | 172.3 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,301.0 | 8,400.0 | 2.30× faster |
| Output reuse: positive | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| cumprod | 1,024 elements | 6,710.0 | 2,915.6 | 2.30× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,880.0 | 1,250.0 | 2.30× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 650.0 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 650.0 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| where(condition): 2d | 8 × 2 | 810.0 | 350.0 | 2.31× faster |
| integer greater equal | 3 elements, int64 | 431.6 | 186.3 | 2.32× faster |
| abs | 3 elements | 374.5 | 161.6 | 2.32× faster |
| Arguments: transpose axes | 8 × 3, float64 | 650.0 | 280.0 | 2.32× faster |
| integer operator.bitwise and | 3 elements, int64 | 461.5 | 198.7 | 2.32× faster |
| integer minimum | 3 elements, int64 | 450.0 | 193.3 | 2.33× faster |
| integer not equal | 3 elements, int64 | 441.8 | 189.5 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,301.0 | 11,700.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.5 | 600.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.5 | 600.0 | 2.33× faster |
| copy | 3 elements | 559.5 | 239.5 | 2.34× faster |
| column stack | 1,024 elements | 3,169.0 | 1,355.5 | 2.34× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 722.3 | 308.9 | 2.34× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 2,600.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 2,600.0 | 2.35× faster |
| frombuffer | 1,024 elements | 325.0 | 138.5 | 2.35× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,200.0 | 511.0 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,700.0 | 2,000.0 | 2.35× faster |
| Arguments: tobytes order | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,401.0 | 11,650.5 | 2.35× faster |
| greater equal | 3 elements | 451.4 | 191.9 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| frombuffer | 3 elements | 327.5 | 139.0 | 2.36× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 660.0 | 280.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,950.5 | 2,100.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,200.0 | 2.36× faster |
| minimum | 3 elements | 439.7 | 185.9 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,750.5 | 11,300.0 | 2.37× faster |
| atleast 1d | 3 elements | 362.5 | 153.0 | 2.37× faster |
| Output reuse: hypot | 8 × 3, float64 | 830.0 | 350.0 | 2.37× faster |
| integer operator.invert | 3 elements, int64 | 411.5 | 173.5 | 2.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| Arguments: interp period | 512 elements | 17,820.3 | 7,500.1 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 2,100.0 | 2.38× faster |
| atleast 2d | 3 elements | 627.5 | 263.5 | 2.38× faster |
| unravel index | 3 elements | 906.0 | 380.0 | 2.38× faster |
| copysign | 1,024 elements | 1,410.0 | 591.0 | 2.39× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,950.0 | 815.0 | 2.39× faster |
| squared distance | 1,024 elements | 1,648.1 | 688.6 | 2.39× faster |
| 2D vector unary plus | pre-existing rows | 424.4 | 177.1 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,500.0 | 11,050.5 | 2.40× faster |
| atleast 2d | 1,024 elements | 632.0 | 263.5 | 2.40× faster |
| atleast 1d | 1,024 elements | 363.5 | 151.5 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.5 | 500.0 | 2.40× faster |
| integer operator.greater | 3 elements, int64 | 457.7 | 190.6 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 412.0 | 171.5 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 5,050.5 | 2,100.0 | 2.40× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,334.4 | 554.4 | 2.41× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,550.5 | 3,550.0 | 2.41× faster |
| less equal | 3 elements | 483.7 | 200.8 | 2.41× faster |
| integer operator.negative | 3 elements, int64 | 426.6 | 177.0 | 2.41× faster |
| operator.left shift | 3 elements | 512.6 | 212.4 | 2.41× faster |
| arange | 3 elements | 467.0 | 193.5 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,850.0 | 7,800.0 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,710.1 | 1,120.1 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,000.0 | 1,650.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,850.0 | 2,000.0 | 2.43× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 850.0 | 350.0 | 2.43× faster |
| operator.xor | 3 elements | 521.6 | 213.4 | 2.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,150.0 | 470.0 | 2.45× faster |
| integer operator.add | 3 elements, int64 | 634.1 | 258.9 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,000.0 | 2.45× faster |
| negative | 3 elements | 406.3 | 165.7 | 2.45× faster |
| bincount | 3 elements | 423.0 | 172.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,100.5 | 4,100.5 | 2.46× faster |
| 3D vector unary plus | pre-existing rows | 431.0 | 174.8 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.not equal | 3 elements, int64 | 455.9 | 184.7 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| integer operator.less | 3 elements, int64 | 468.2 | 189.0 | 2.48× faster |
| matmul | 1,024 elements | 930.4 | 375.1 | 2.48× faster |
| integer operator.equal | 3 elements, int64 | 459.5 | 185.2 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,265.1 | 2,110.1 | 2.50× faster |
| Arguments: take clip | 512 × 3, float64 | 2,820.1 | 1,130.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 500.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,731.5 | 1,487.5 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,950.5 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,700.0 | 7,800.0 | 2.53× faster |
| column stack | 3 elements | 1,876.5 | 742.5 | 2.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,040.1 | 410.0 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.greater equal | 3 elements, int64 | 478.0 | 188.0 | 2.54× faster |
| copysign | 3 elements | 516.5 | 203.0 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 2,000.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,600.0 | 1,800.0 | 2.56× faster |
| logical or | 1,024 elements | 1,567.4 | 612.8 | 2.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 37,515.5 | 14,645.2 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,600.0 | 2.56× faster |
| reshape | 1,024 elements | 909.5 | 354.5 | 2.57× faster |
| transpose | 16 × 64 | 509.5 | 198.5 | 2.57× faster |
| bool | scalar 3 | 309.5 | 120.5 | 2.57× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,500.1 | 2,140.1 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,950.5 | 9,700.0 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,650.0 | 1,030.0 | 2.57× faster |
| shape | 3 elements | 298.5 | 116.0 | 2.57× faster |
| integer operator.less equal | 3 elements, int64 | 472.9 | 183.7 | 2.57× faster |
| count nonzero | 3 elements | 400.5 | 155.5 | 2.58× faster |
| integer operator.absolute | 3 elements, int64 | 412.9 | 160.3 | 2.58× faster |
| shape | 1,024 elements | 299.0 | 116.0 | 2.58× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 966.0 | 374.5 | 2.58× faster |
| integer operator.positive | 3 elements, int64 | 411.5 | 159.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 37,605.5 | 14,515.2 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,450.0 | 2,100.0 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.5 | 1,500.0 | 2.60× faster |
| copy | 1,024 elements | 871.5 | 335.0 | 2.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,650.0 | 2.61× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,125.0 | 1,580.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,350.5 | 9,700.0 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,000.0 | 1,900.0 | 2.63× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,950.0 | 740.0 | 2.64× faster |
| flip | 3 elements | 545.0 | 206.5 | 2.64× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,085.0 | 790.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,850.0 | 700.0 | 2.64× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,221.5 | 462.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,500.0 | 1,700.0 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,900.0 | 1,850.0 | 2.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 39,005.6 | 14,670.2 | 2.66× faster |
| flip | 1,024 elements | 548.0 | 206.0 | 2.66× faster |
| searchsorted | 1,024 elements | 14,037.2 | 5,266.1 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place right shift | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| dot | 1,024 elements | 721.7 | 270.4 | 2.67× faster |
| result type | 3 elements | 283.9 | 105.9 | 2.68× faster |
| nonzero | 3 elements | 688.5 | 256.5 | 2.68× faster |
| transpose | 1 × 3 | 513.0 | 191.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,600.0 | 2.69× faster |
| prod | 1,024 elements | 3,089.0 | 1,147.5 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 650.0 | 2.69× faster |
| sort | 3 elements, non-monotonic | 1,034.5 | 384.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,750.5 | 2,500.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,600.0 | 1,700.0 | 2.71× faster |
| result type | 1,024 elements | 288.3 | 106.3 | 2.71× faster |
| count nonzero | 1,024 elements | 920.0 | 339.0 | 2.71× faster |
| arange | 1,024 elements | 773.2 | 284.3 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| amin | 1,024 elements | 1,892.3 | 693.6 | 2.73× faster |
| 2D vector negation | pre-existing rows | 464.1 | 170.0 | 2.73× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 710.0 | 260.0 | 2.73× faster |
| squeeze | 1 × 3 | 351.0 | 128.5 | 2.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 2,450.0 | 2.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,200.0 | 1,900.0 | 2.74× faster |
| vstack | 1,024 elements | 3,107.0 | 1,133.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.5 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,000.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,150.0 | 2,600.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: copysign | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,650.5 | 8,950.5 | 2.75× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,960.0 | 710.1 | 2.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,200.5 | 2,600.0 | 2.77× faster |
| Array method: max | 3 elements | 631.4 | 227.9 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,701.0 | 8,900.0 | 2.78× faster |
| diag | 32 elements | 1,645.0 | 592.5 | 2.78× faster |
| 3D vector negation | pre-existing rows | 468.3 | 168.3 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,400.0 | 2.79× faster |
| diff | 1,024 elements | 3,852.6 | 1,377.5 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 700.0 | 250.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.5 | 2,000.0 | 2.80× faster |
| random.randint | 1,024 elements | 15,270.7 | 5,448.1 | 2.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 4,515.1 | 1,610.0 | 2.80× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,154.1 | 15,026.2 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,701.0 | 3,800.0 | 2.82× faster |
| Output reuse: fmin | 8 × 3, float64 | 690.0 | 245.0 | 2.82× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,550.1 | 1,260.0 | 2.82× faster |
| diagonal | 1 × 3 | 882.0 | 312.5 | 2.82× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 452.5 | 160.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: fmax | 8 × 3, float64 | 695.0 | 245.0 | 2.84× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,383.0 | 487.5 | 2.84× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,335.0 | 470.0 | 2.84× faster |
| Array method: prod | 3 elements | 790.5 | 278.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| integer true divide | 3 elements, int64 | 897.3 | 315.1 | 2.85× faster |
| integer divide | 3 elements, int64 | 892.7 | 313.1 | 2.85× faster |
| integer positive | 1,024 elements, int64 | 676.8 | 237.2 | 2.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 350.0 | 2.86× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 350.0 | 2.86× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 810.0 | 2.86× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,785.1 | 970.0 | 2.87× faster |
| round.decimals | 3 elements | 2,955.5 | 1,028.5 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 1,300.0 | 2.88× faster |
| diagonal | 32 × 32 | 897.0 | 310.5 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,700.0 | 3,700.0 | 2.89× faster |
| bool | scalar 1,024 | 347.5 | 120.0 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| around.decimals | 3 elements | 3,017.0 | 1,039.0 | 2.90× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| where(condition): 2d | 512 × 2 | 5,670.1 | 1,940.0 | 2.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,300.0 | 2.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,560.1 | 1,560.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.5 | 2.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,400.0 | 2.93× faster |
| diag | 3 elements | 1,265.0 | 431.5 | 2.93× faster |
| reshape | 3 elements | 919.0 | 311.5 | 2.95× faster |
| interp | 3 elements | 916.5 | 310.0 | 2.96× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,150.0 | 2.96× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 1,350.0 | 2.96× faster |
| interp | 1,024 elements | 6,491.1 | 2,183.5 | 2.97× faster |
| operator.matmul | 1,024 elements | 983.0 | 329.5 | 2.98× faster |
| vstack | 3 elements | 2,315.5 | 773.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: equal | 8 × 3, float64 | 660.0 | 220.0 | 3.00× faster |
| Output reuse: less | 8 × 3, float64 | 660.0 | 220.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,150.5 | 4,700.0 | 3.01× faster |
| interp.unordered | 3 elements | 959.0 | 318.5 | 3.01× faster |
| Output reuse: clip | 8 × 3, float64 | 2,410.0 | 800.0 | 3.01× faster |
| integer operator.true divide | 3 elements, int64 | 961.5 | 318.7 | 3.02× faster |
| eye | 2 × 2 | 1,274.0 | 421.0 | 3.03× faster |
| Array method: min | 3 elements | 863.7 | 284.8 | 3.03× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.0 | 1,400.0 | 3.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,350.0 | 3.04× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 968.0 | 318.5 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,300.0 | 4,700.0 | 3.04× faster |
| fliplr | 3 elements | 453.5 | 149.0 | 3.04× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 220.0 | 3.05× faster |
| intp | scalar 1,024 | 366.0 | 120.0 | 3.05× faster |
| eye | 32 × 32 | 1,755.0 | 573.0 | 3.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.0 | 4,700.0 | 3.06× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,410.0 | 460.0 | 3.07× faster |
| squared length | 1,024 elements | 804.5 | 262.4 | 3.07× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| fliplr | 1,024 elements | 454.5 | 148.0 | 3.07× faster |
| integer operator.positive | 1,024 elements, int64 | 694.6 | 226.1 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| outer | 1,024 elements | 12,194.2 | 3,955.6 | 3.08× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| array equiv | 1,024 elements | 2,557.0 | 828.5 | 3.09× faster |
| intp | scalar 3 | 370.5 | 120.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,300.0 | 4,300.0 | 3.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,950.5 | 1,600.0 | 3.09× faster |
| Array method: any | 3 elements | 1,363.0 | 440.0 | 3.10× faster |
| int64 | scalar 1,024 | 373.5 | 120.5 | 3.10× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 788.0 | 254.0 | 3.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,100.0 | 2,600.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,100.5 | 4,200.0 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,700.5 | 4,700.0 | 3.13× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 3,450.1 | 1,100.1 | 3.14× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,860.0 | 590.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,900.5 | 4,400.0 | 3.16× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 884.0 | 279.5 | 3.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,250.5 | 4,800.0 | 3.18× faster |
| inner | 1,024 elements | 1,005.0 | 316.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,400.0 | 4,200.5 | 3.19× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,780.1 | 870.0 | 3.20× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,500.0 | 4,200.0 | 3.21× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,545.0 | 480.0 | 3.22× faster |
| frombuffer.offset | 3 elements | 655.5 | 203.5 | 3.22× faster |
| array equiv | 3 elements | 2,042.5 | 634.0 | 3.22× faster |
| Array method: sum | 1,024 elements | 1,017.6 | 315.4 | 3.23× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 3,520.0 | 1,090.0 | 3.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,400.0 | 2,600.0 | 3.23× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,400.5 | 2,600.0 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,201.0 | 4,700.0 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,700.5 | 3.23× faster |
| amax | 1,024 elements | 2,244.1 | 693.7 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| Output reuse: less equal | 8 × 3, float64 | 680.0 | 210.0 | 3.24× faster |
| random.rand | 3 elements | 739.5 | 228.0 | 3.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,995.1 | 2,150.0 | 3.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,565.0 | 1,095.1 | 3.26× faster |
| Arguments: index range | 512 × 3, float64 | 27,740.4 | 8,515.1 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,350.5 | 4,700.0 | 3.27× faster |
| array equal | 1,024 elements | 2,107.5 | 644.5 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 680.5 | 208.0 | 3.27× faster |
| Arguments: diff order axis | 512 × 3, float64 | 10,405.1 | 3,180.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,400.0 | 4,700.0 | 3.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,770.0 | 540.0 | 3.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,250.5 | 1,600.0 | 3.28× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,970.0 | 600.0 | 3.28× faster |
| Output reuse: greater equal | 8 × 3, float64 | 690.1 | 210.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 660.0 | 200.0 | 3.30× faster |
| int64 | scalar 3 | 378.0 | 114.5 | 3.30× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,150.5 | 1,250.0 | 3.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,200.0 | 3.33× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 3,000.5 | 900.0 | 3.33× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 827.0 | 248.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,350.5 | 1,600.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,050.0 | 3,900.0 | 3.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.0 | 1,300.0 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,850.0 | 3,800.0 | 3.38× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,725.0 | 510.0 | 3.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.5 | 1,300.0 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,880.0 | 850.0 | 3.39× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,950.5 | 4,100.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,700.0 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,700.0 | 3.41× faster |
| Output reuse: positive | 512 × 3, float64 | 1,090.0 | 320.0 | 3.41× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 45,261.6 | 13,269.2 | 3.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,300.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,350.5 | 3,900.0 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,600.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,750.0 | 4,000.0 | 3.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 3,100.0 | 900.0 | 3.44× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 750.0 | 217.5 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,600.0 | 2,200.0 | 3.45× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,100.0 | 3.45× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,350.0 | 680.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,800.0 | 3,700.0 | 3.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,300.5 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.5 | 4,000.0 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,600.0 | 3,900.5 | 3.49× faster |
| trace | 1 × 3 | 1,503.5 | 431.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,750.0 | 500.0 | 3.50× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 865.0 | 246.0 | 3.52× faster |
| stack | 1,024 elements | 3,498.8 | 995.0 | 3.52× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,250.0 | 3.52× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 24,711.3 | 6,950.1 | 3.56× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,660.1 | 1,870.0 | 3.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,100.0 | 2,550.5 | 3.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,600.5 | 3,800.0 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,380.0 | 385.0 | 3.58× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 10,540.2 | 2,935.0 | 3.59× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,950.0 | 4,150.5 | 3.60× faster |
| Output reuse: stack | 8 × 3, float64 | 2,990.0 | 830.0 | 3.60× faster |
| variable-count repeat | 512 elements, float64, reversed | 14,100.0 | 3,900.0 | 3.62× faster |
| ravel multi index | 3 elements | 1,027.0 | 284.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,200.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.5 | 800.0 | 3.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,450.5 | 400.0 | 3.63× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,378.5 | 379.0 | 3.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,550.5 | 4,000.0 | 3.64× faster |
| Array protocol: iter | 3 int64 elements | 734.1 | 201.6 | 3.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,400.0 | 3.64× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,350.0 | 370.0 | 3.65× faster |
| broadcast arrays | 1,024 elements | 1,650.5 | 452.0 | 3.65× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,315.1 | 360.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,800.0 | 3,500.0 | 3.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,500.5 | 3,400.0 | 3.68× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,254.1 | 1,696.0 | 3.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,950.0 | 4,050.5 | 3.69× faster |
| Arguments: fromiter count | 512 Python integers | 10,630.2 | 2,880.0 | 3.69× faster |
| Arguments: take clip | 8 × 3, float64 | 1,330.0 | 360.0 | 3.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,014.7 | 271.9 | 3.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,960.1 | 1,060.0 | 3.74× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,130.1 | 1,370.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 4,000.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| variable-count repeat | 512 elements, int64, contiguous | 13,500.5 | 3,600.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.5 | 800.0 | 3.75× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,540.0 | 410.0 | 3.76× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,300.0 | 3.77× faster |
| linspace: dtype=int64 | 512 samples | 9,440.1 | 2,500.1 | 3.78× faster |
| broadcast arrays | 3 elements | 1,703.0 | 451.0 | 3.78× faster |
| degrees | 1,024 elements | 1,810.8 | 479.5 | 3.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.5 | 1,600.0 | 3.78× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,090.0 | 287.9 | 3.79× faster |
| variable-count repeat | 512 elements, float64, contiguous | 13,650.5 | 3,600.0 | 3.79× faster |
| ix  | 1,024 elements | 3,070.1 | 808.9 | 3.80× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,072.4 | 282.0 | 3.80× faster |
| trace | 32 × 32 | 1,508.5 | 396.0 | 3.81× faster |
| rad2deg | 1,024 elements | 1,831.4 | 480.6 | 3.81× faster |
| isneginf | 1,024 elements | 2,072.0 | 543.5 | 3.81× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,600.0 | 3.81× faster |
| fromiter | 1,024 elements | 21,669.3 | 5,677.1 | 3.82× faster |
| matmul | 3 elements | 802.8 | 210.1 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,350.0 | 1,400.0 | 3.82× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,150.0 | 300.0 | 3.83× faster |
| variable-count repeat | 512 elements, int64, reversed | 14,600.0 | 3,800.0 | 3.84× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 5,000.1 | 1,300.1 | 3.85× faster |
| Arguments: searchsorted right | 512 elements | 1,270.0 | 330.0 | 3.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.5 | 1,350.0 | 3.85× faster |
| nanmax | 1,024 elements, finite/NaN | 3,808.1 | 987.5 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,620.1 | 420.0 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| distance | 1,024 elements | 3,085.9 | 796.3 | 3.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.5 | 800.0 | 3.88× faster |
| full | 1,024 elements | 1,106.5 | 285.5 | 3.88× faster |
| positive | 1,024 elements | 910.2 | 234.0 | 3.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,450.5 | 1,400.0 | 3.89× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 799.2 | 204.8 | 3.90× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 5,080.0 | 1,300.0 | 3.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,150.0 | 3.91× faster |
| array equal | 3 elements | 1,831.5 | 468.0 | 3.91× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 4,115.0 | 1,050.0 | 3.92× faster |
| identity | 32 × 32 | 2,309.0 | 587.5 | 3.93× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.5 | 1,500.0 | 3.93× faster |
| stack | 3 elements | 2,527.5 | 642.2 | 3.94× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.5 | 800.0 | 3.94× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.5 | 800.0 | 3.94× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,150.5 | 800.0 | 3.94× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 50,282.7 | 12,740.2 | 3.95× faster |
| flatnonzero | 3 elements | 1,465.5 | 370.0 | 3.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,086.5 | 273.7 | 3.97× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,091.4 | 274.8 | 3.97× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,089.3 | 274.1 | 3.97× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,077.7 | 270.3 | 3.99× faster |
| where | 3 elements | 980.5 | 245.8 | 3.99× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 816.9 | 204.3 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 3,200.0 | 800.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 3,200.0 | 800.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 3,200.0 | 800.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| ix  | 3 elements | 3,116.2 | 778.9 | 4.00× faster |
| broadcast shapes | 3 elements | 1,466.0 | 366.0 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,083.8 | 269.6 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,068.7 | 265.7 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,100.5 | 273.1 | 4.03× faster |
| moveaxis | 1 × 3 | 3,582.1 | 885.5 | 4.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 840.9 | 207.8 | 4.05× faster |
| rollaxis | 1 × 3 | 852.5 | 210.5 | 4.05× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,260.0 | 310.0 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,110.9 | 273.2 | 4.07× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,700.5 | 1,400.0 | 4.07× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.5 | 700.0 | 4.07× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,850.5 | 700.0 | 4.07× faster |
| nonzero | 1,024 elements | 3,254.5 | 799.0 | 4.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,200.0 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,125.8 | 275.4 | 4.09× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,540.1 | 1,110.0 | 4.09× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 842.8 | 205.8 | 4.10× faster |
| rollaxis | 16 × 64 | 863.0 | 210.0 | 4.11× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,101.9 | 268.0 | 4.11× faster |
| full like | 1,024 elements | 1,332.5 | 324.0 | 4.11× faster |
| cumsum | 1,024 elements | 4,550.6 | 1,106.0 | 4.11× faster |
| Array method: any | 1,024 elements | 1,743.0 | 423.5 | 4.12× faster |
| 2D vector subtraction | existing row, tuple as left operand | 833.9 | 202.4 | 4.12× faster |
| unique: return counts | 512 elements | 16,580.2 | 4,020.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Output reuse: radians | 512 × 3, float64 | 2,310.1 | 560.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 750.5 | 4.13× faster |
| Array method: sum | 3 elements | 712.7 | 172.5 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,115.2 | 269.3 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.5 | 700.0 | 4.14× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,550.1 | 1,820.0 | 4.15× faster |
| 2D vector addition | existing row, tuple as right operand | 834.7 | 200.8 | 4.16× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,250.0 | 300.0 | 4.17× faster |
| identity | 2 × 2 | 1,944.0 | 466.5 | 4.17× faster |
| diff | 3 elements | 2,565.0 | 615.0 | 4.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 5,260.1 | 1,260.0 | 4.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,420.0 | 340.0 | 4.18× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,144.0 | 273.9 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,250.5 | 1,250.0 | 4.20× faster |
| moveaxis | 16 × 64 | 3,670.1 | 873.0 | 4.20× faster |
| ones | 1,024 elements | 1,322.4 | 314.4 | 4.21× faster |
| 3D vector addition | existing row, tuple as right operand | 848.5 | 201.6 | 4.21× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,138.1 | 270.2 | 4.21× faster |
| 2D vector subtraction | existing row, tuple as right operand | 809.5 | 192.1 | 4.21× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 8,000.6 | 1,898.5 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,900.0 | 450.0 | 4.22× faster |
| 3D vector subtraction | existing row, tuple as left operand | 867.4 | 205.3 | 4.23× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,270.1 | 300.0 | 4.23× faster |
| integer operator.matmul | 3 elements, int64 | 786.6 | 185.7 | 4.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 811.3 | 191.5 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D vector addition | existing row, tuple as left operand | 849.3 | 199.8 | 4.25× faster |
| broadcast shapes | 1,024 elements | 1,520.5 | 357.5 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.5 | 1,250.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,300.5 | 5,900.0 | 4.29× faster |
| nanmin | 1,024 elements, finite/NaN | 3,763.6 | 875.5 | 4.30× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,789.5 | 7,831.7 | 4.31× faster |
| full | 3 elements | 755.5 | 175.0 | 4.32× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,501.0 | 6,600.5 | 4.32× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,681.0 | 389.0 | 4.32× faster |
| zeros like: dtype=bool | 8 elements | 1,340.1 | 310.0 | 4.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.5 | 750.0 | 4.33× faster |
| Arguments: index tuple | 8 × 3, float64 | 2,040.0 | 470.0 | 4.34× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 4,215.1 | 970.0 | 4.35× faster |
| 3D vector addition | existing row, tuple as left operand | 879.9 | 202.4 | 4.35× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,090.1 | 480.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| hstack | 1,024 elements | 2,430.0 | 557.3 | 4.36× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.5 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.5 | 800.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,900.0 | 1,800.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,300.0 | 2,800.0 | 4.39× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 883.0 | 200.5 | 4.40× faster |
| flatnonzero | 1,024 elements | 3,923.1 | 889.5 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.5 | 700.0 | 4.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,190.1 | 720.0 | 4.43× faster |
| Array protocol: iter | 1,024 int64 elements | 34,011.5 | 7,669.5 | 4.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.5 | 1,200.0 | 4.46× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 3D vector subtraction | existing row, tuple as right operand | 863.5 | 193.4 | 4.46× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,586.1 | 803.0 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,500.0 | 4.47× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 859.8 | 192.3 | 4.47× faster |
| repeat | 1,024 elements | 2,752.0 | 615.5 | 4.47× faster |
| Arguments: index range | 8 × 3, float64 | 3,050.0 | 680.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 8,100.0 | 1,800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| zeros like: dtype=int | 8 elements | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,250.5 | 500.0 | 4.50× faster |
| deg2rad | 1,024 elements | 1,815.6 | 402.0 | 4.52× faster |
| Arguments: searchsorted right | 8 elements | 1,220.0 | 270.0 | 4.52× faster |
| radians | 1,024 elements | 1,840.8 | 407.3 | 4.52× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 34,872.0 | 7,676.1 | 4.54× faster |
| fabs | 1,024 elements | 1,907.0 | 418.5 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,850.0 | 1,500.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 8,000.0 | 1,750.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.5 | 700.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.5 | 700.0 | 4.57× faster |
| Array protocol: repr | 1,024 int64 elements | 51,834.1 | 11,308.2 | 4.58× faster |
| zeros like: dtype=float | 8 elements | 1,330.0 | 290.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,800.0 | 1,700.0 | 4.59× faster |
| cross | 1,024 × 3 | 34,044.0 | 7,404.9 | 4.60× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,730.1 | 810.0 | 4.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,000.0 | 1,300.0 | 4.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,945.1 | 1,070.0 | 4.62× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,100.0 | 670.0 | 4.63× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.5 | 700.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,900.0 | 1,700.0 | 4.65× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 833.5 | 179.0 | 4.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,750.1 | 1,020.0 | 4.66× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,500.0 | 6,100.0 | 4.67× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,545.0 | 330.5 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,500.0 | 4.73× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 861.0 | 181.8 | 4.74× faster |
| vecdot | 3 elements | 802.0 | 169.0 | 4.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| zeros like: dtype=bool | 512 elements | 1,475.1 | 310.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 8,100.0 | 1,700.0 | 4.76× faster |
| Output reuse: stack | 512 × 3, float64 | 7,735.1 | 1,620.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 8,150.0 | 1,700.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,700.0 | 1,600.0 | 4.81× faster |
| repeat | 3 elements | 1,136.0 | 236.0 | 4.81× faster |
| expand dims | 3 elements | 2,118.0 | 440.0 | 4.81× faster |
| 2D vector cross product | pre-existing rows | 561.5 | 116.6 | 4.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,955.1 | 820.0 | 4.82× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,450.5 | 300.0 | 4.83× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,725.2 | 3,045.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 4,080.0 | 840.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.5 | 1,500.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,800.0 | 1,600.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,800.0 | 1,600.0 | 4.88× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,030.0 | 210.0 | 4.90× faster |
| Output reuse: sum | 512 × 3, float64 | 8,780.2 | 1,790.0 | 4.91× faster |
| unique: return index | 512 elements | 16,075.3 | 3,270.1 | 4.92× faster |
| broadcast to | 1,024 elements | 3,025.0 | 615.0 | 4.92× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,870.1 | 990.0 | 4.92× faster |
| Arguments: unique equal nan | 512 elements | 13,885.2 | 2,820.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| all | 1,024 elements | 3,111.6 | 630.3 | 4.94× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,900.0 | 1,600.0 | 4.94× faster |
| broadcast to | 3 elements | 2,967.0 | 599.0 | 4.95× faster |
| linspace: dtype=float64 | 512 samples | 7,705.1 | 1,550.0 | 4.97× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,700.0 | 4,950.0 | 4.99× faster |
| isposinf | 1,024 elements | 2,695.5 | 540.0 | 4.99× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,500.0 | 300.0 | 5.00× faster |
| meshgrid | two 32-element vectors | 17,514.7 | 3,499.1 | 5.01× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,565.1 | 1,110.1 | 5.01× faster |
| zeros like: dtype=float | 512 elements | 1,660.0 | 330.0 | 5.03× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,270.1 | 450.0 | 5.04× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,470.1 | 1,480.1 | 5.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,750.1 | 940.0 | 5.05× faster |
| full like | 3 elements | 1,069.5 | 211.5 | 5.06× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,460.0 | 680.0 | 5.09× faster |
| expand dims | 1,024 elements | 2,300.0 | 452.0 | 5.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,890.1 | 960.0 | 5.09× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 2,068.5 | 403.5 | 5.13× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,650.5 | 900.0 | 5.17× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,380.0 | 460.0 | 5.17× faster |
| interp.unordered | 1,024 elements | 55,245.3 | 10,665.7 | 5.18× faster |
| Array method: all | 3 elements | 1,225.4 | 235.1 | 5.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,300.0 | 1,400.0 | 5.21× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,460.1 | 280.0 | 5.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,700.0 | 900.0 | 5.22× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,590.1 | 680.0 | 5.28× faster |
| take | 3 elements | 1,244.0 | 234.5 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: std | 512 × 3, float64 | 30,195.4 | 5,625.1 | 5.37× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,050.0 | 1,300.0 | 5.42× faster |
| zeros like: dtype=int | 512 elements | 1,690.0 | 310.0 | 5.45× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,895.6 | 714.5 | 5.45× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,920.1 | 1,450.0 | 5.46× faster |
| ravel multi index | 1,024 elements | 5,495.1 | 1,005.5 | 5.47× faster |
| ones like | 1,024 elements | 1,711.0 | 312.0 | 5.48× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,200.0 | 400.0 | 5.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,200.0 | 400.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,960.4 | 5,400.1 | 5.55× faster |
| array split | 1,024 elements | 10,119.1 | 1,822.5 | 5.55× faster |
| Arguments: std correction | 512 × 3, float64 | 30,310.4 | 5,455.1 | 5.56× faster |
| 3D vector dot product | pre-existing rows | 663.3 | 119.0 | 5.57× faster |
| outer | 3 elements | 2,095.5 | 374.5 | 5.60× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,745.1 | 480.0 | 5.72× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 43,117.1 | 7,526.6 | 5.73× faster |
| Arguments: array split axis | 512 × 3, float64 | 8,150.1 | 1,420.0 | 5.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 800.0 | 5.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,300.5 | 400.0 | 5.75× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,320.1 | 1,610.1 | 5.79× faster |
| inner | 3 elements | 909.5 | 157.0 | 5.79× faster |
| Arguments: std ddof | 512 × 3, float64 | 31,285.5 | 5,375.1 | 5.82× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,410.1 | 1,100.0 | 5.83× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,174.0 | 543.5 | 5.84× faster |
| 2D vector dot product | pre-existing rows | 689.2 | 117.7 | 5.86× faster |
| indices | 32 × 32 | 3,999.6 | 682.0 | 5.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 800.0 | 5.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 800.0 | 5.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 800.0 | 5.88× faster |
| operator.matmul | 3 elements | 845.5 | 143.5 | 5.89× faster |
| ptp | 3 elements | 2,377.5 | 402.5 | 5.91× faster |
| meshgrid | two 3-element vectors | 15,402.7 | 2,601.0 | 5.92× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 10,740.2 | 1,800.0 | 5.97× faster |
| array | 1,024 elements | 27,364.9 | 4,578.4 | 5.98× faster |
| dot | 3 elements | 638.2 | 106.5 | 5.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,400.0 | 400.0 | 6.00× faster |
| linspace: dtype=bool | 512 samples | 8,485.1 | 1,410.1 | 6.02× faster |
| Output reuse: round | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| split | 1,024 elements | 10,574.2 | 1,737.5 | 6.09× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.5 | 500.0 | 6.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 800.0 | 6.13× faster |
| Array method: mean | 1,024 elements | 3,298.6 | 536.0 | 6.15× faster |
| Arguments: interp period | 8 elements | 10,840.2 | 1,750.0 | 6.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,240.1 | 360.0 | 6.22× faster |
| argwhere | 1,024 elements | 6,814.4 | 1,093.7 | 6.23× faster |
| Output reuse: var | 512 × 3, float64 | 29,000.4 | 4,640.0 | 6.25× faster |
| Output reuse: prod | 8 × 3, float64 | 2,215.1 | 350.0 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| linspace | 1,024 elements | 6,505.3 | 1,025.0 | 6.35× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,320.0 | 365.0 | 6.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,325.0 | 520.0 | 6.39× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,390.1 | 530.0 | 6.40× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 66,891.0 | 10,455.1 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,640.1 | 255.0 | 6.43× faster |
| ones | 3 elements | 967.4 | 150.2 | 6.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,960.1 | 770.0 | 6.44× faster |
| Array method: mean | 3 elements | 2,720.0 | 421.5 | 6.45× faster |
| array split | 3 elements | 8,442.1 | 1,308.0 | 6.45× faster |
| hstack | 3 elements | 1,686.9 | 261.1 | 6.46× faster |
| 2D vector squared length | pre-existing rows | 725.7 | 112.2 | 6.47× faster |
| 3D vector squared length | pre-existing rows | 723.2 | 111.8 | 6.47× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 35,215.5 | 5,430.1 | 6.49× faster |
| split | 3 elements | 9,324.6 | 1,436.5 | 6.49× faster |
| determinant | 32 × 32 | 10,363.1 | 1,593.2 | 6.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,370.0 | 210.0 | 6.52× faster |
| ones like | 3 elements | 1,306.5 | 200.0 | 6.53× faster |
| Output reuse: take | 512 × 3, float64 | 4,095.1 | 625.0 | 6.55× faster |
| linspace: retstep=True | 512 samples | 7,045.1 | 1,075.0 | 6.55× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,640.0 | 250.0 | 6.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,600.0 | 700.0 | 6.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 700.0 | 6.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 67,286.0 | 10,235.2 | 6.57× faster |
| linalg.det | 32 × 32 | 10,316.7 | 1,560.5 | 6.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 800.0 | 6.62× faster |
| Output reuse: prod | 512 × 3, float64 | 8,380.1 | 1,260.0 | 6.65× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,440.9 | 9,800.2 | 6.68× faster |
| linspace: endpoint=False | 512 samples | 6,280.1 | 940.1 | 6.68× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,968.3 | 3,132.5 | 6.69× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,343.1 | 648.0 | 6.70× faster |
| squared length | 3 elements | 677.9 | 101.1 | 6.71× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,890.1 | 430.0 | 6.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,070.4 | 4,445.0 | 6.76× faster |
| around | 3 elements | 1,344.5 | 198.5 | 6.77× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,220.1 | 770.1 | 6.78× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,375.4 | 4,300.1 | 6.83× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,130.1 | 750.1 | 6.84× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| Arguments: var correction | 512 × 3, float64 | 29,315.4 | 4,250.1 | 6.90× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,320.2 | 1,640.0 | 6.90× faster |
| zeros like | 1,024 elements | 1,558.2 | 225.6 | 6.91× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,520.0 | 940.0 | 6.94× faster |
| sum | 1,024 elements | 2,084.9 | 298.7 | 6.98× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,810.3 | 2,835.0 | 6.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 800.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 800.0 | 7.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,620.0 | 230.0 | 7.04× faster |
| searchsorted | 3 elements | 1,229.5 | 174.5 | 7.05× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,359.3 | 2,885.5 | 7.06× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,370.1 | 1,040.0 | 7.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,701.0 | 800.0 | 7.13× faster |
| Output reuse: mean | 512 × 3, float64 | 12,430.2 | 1,740.0 | 7.14× faster |
| argmax | 3 elements | 1,442.0 | 201.0 | 7.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,750.0 | 800.0 | 7.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 500.0 | 7.20× faster |
| Output reuse: amin | 512 × 3, float64 | 18,525.3 | 2,570.0 | 7.21× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,355.1 | 740.0 | 7.24× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,283.6 | 591.0 | 7.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 800.0 | 7.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| argmin | 3 elements | 1,456.5 | 200.5 | 7.26× faster |
| interp.periodic | 3 elements | 10,596.1 | 1,458.5 | 7.27× faster |
| zeros like | 3 elements | 1,150.2 | 158.3 | 7.27× faster |
| isneginf | 3 elements | 1,580.0 | 217.0 | 7.28× faster |
| argsort | 3 elements, non-monotonic | 1,671.5 | 229.5 | 7.28× faster |
| Output reuse: amax | 8 × 3, float64 | 2,405.0 | 330.0 | 7.29× faster |
| Output reuse: amax | 512 × 3, float64 | 18,075.3 | 2,460.1 | 7.35× faster |
| Array protocol: contains | 1,024 int64 elements | 2,484.2 | 336.9 | 7.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 400.0 | 7.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.5 | 800.0 | 7.38× faster |
| Output reuse: sum | 8 × 3, float64 | 2,300.0 | 310.0 | 7.42× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 64,255.9 | 8,600.1 | 7.47× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,280.0 | 305.0 | 7.48× faster |
| random.uniform | 3 elements | 1,997.5 | 267.0 | 7.48× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 2,230.0 | 295.0 | 7.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,790.0 | 360.0 | 7.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,700.0 | 1,500.0 | 7.80× faster |
| Output reuse: amin | 8 × 3, float64 | 2,500.0 | 320.0 | 7.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 600.0 | 7.83× faster |
| indices | 2 × 2 | 2,834.0 | 361.5 | 7.84× faster |
| Output reuse: all | 8 × 3, float64 | 2,365.0 | 300.0 | 7.88× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 13,278.7 | 1,668.0 | 7.96× faster |
| diagflat | 32 elements | 5,110.1 | 641.0 | 7.97× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,825.1 | 730.0 | 7.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,000.0 | 500.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,600.0 | 450.0 | 8.00× faster |
| cumprod | 3 elements | 1,979.9 | 247.2 | 8.01× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,650.0 | 455.0 | 8.02× faster |
| Output reuse: take | 8 × 3, float64 | 1,990.0 | 245.0 | 8.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,790.1 | 705.1 | 8.21× faster |
| unique: return index | 8 elements | 6,260.1 | 760.0 | 8.24× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,560.0 | 310.0 | 8.26× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,150.5 | 500.0 | 8.30× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,585.8 | 7,155.1 | 8.33× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,500.5 | 3,300.0 | 8.33× faster |
| cumsum | 3 elements | 2,005.5 | 240.5 | 8.34× faster |
| Output reuse: any | 8 × 3, float64 | 2,420.1 | 290.0 | 8.35× faster |
| Output reuse: all | 512 × 3, float64 | 8,430.2 | 1,010.0 | 8.35× faster |
| round | 3 elements | 1,436.1 | 171.5 | 8.37× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,030.9 | 7,130.1 | 8.42× faster |
| prod | 3 elements | 1,758.5 | 208.5 | 8.43× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,115.1 | 720.0 | 8.49× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,725.8 | 7,135.1 | 8.51× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,710.0 | 200.0 | 8.55× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,565.1 | 300.0 | 8.55× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,973.0 | 230.0 | 8.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,600.0 | 1,700.0 | 8.59× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,430.2 | 2,260.0 | 8.60× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,592.0 | 300.5 | 8.63× faster |
| diagflat | 3 elements | 4,546.1 | 523.5 | 8.68× faster |
| Output reuse: nansum | 512 × 3, float64 | 14,550.2 | 1,670.0 | 8.71× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,800.8 | 6,970.1 | 8.72× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,945.1 | 680.0 | 8.74× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 400.0 | 8.75× faster |
| linspace: dtype=int64 | 8 samples | 7,745.1 | 880.0 | 8.80× faster |
| nansum | 1,024 elements, finite/NaN | 8,338.1 | 938.0 | 8.89× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,350.5 | 3,300.0 | 8.89× faster |
| clip | 3 elements | 2,349.3 | 263.4 | 8.92× faster |
| Arguments: unique options | 512 elements | 34,720.5 | 3,890.0 | 8.93× faster |
| isposinf | 3 elements | 1,931.5 | 216.0 | 8.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 2,270.0 | 250.0 | 9.08× faster |
| amax | 3 elements | 1,635.1 | 178.6 | 9.16× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 31,610.5 | 3,440.1 | 9.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,700.0 | 400.0 | 9.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,900.0 | 1,500.0 | 9.27× faster |
| unique: return index, return counts, return inverse | 512 elements | 38,895.5 | 4,180.1 | 9.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,000.0 | 1,500.0 | 9.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,000.0 | 1,500.0 | 9.33× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,070.1 | 220.0 | 9.41× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,975.1 | 950.0 | 9.45× faster |
| tile | 1,024 elements | 4,557.1 | 481.5 | 9.46× faster |
| linspace: dtype=bool | 8 samples | 7,230.1 | 760.0 | 9.51× faster |
| 3D vector squared distance | pre-existing rows | 1,216.8 | 126.1 | 9.65× faster |
| linspace: endpoint=False | 8 samples | 5,325.0 | 550.0 | 9.68× faster |
| linspace: dtype=float64 | 8 samples | 6,840.1 | 700.0 | 9.77× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,990.1 | 915.0 | 9.83× faster |
| squared distance | 3 elements | 1,110.1 | 112.5 | 9.87× faster |
| linspace: retstep=True | 8 samples | 6,190.1 | 620.0 | 9.98× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,145.1 | 910.1 | 10.05× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,200.0 | 1,400.0 | 10.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,300.0 | 1,400.0 | 10.21× faster |
| var | 1,024 elements | 13,221.7 | 1,289.5 | 10.25× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,175.8 | 5,360.1 | 10.29× faster |
| 2D vector squared distance | pre-existing rows | 1,210.8 | 117.2 | 10.33× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,430.0 | 235.0 | 10.34× faster |
| sum | 3 elements | 1,720.2 | 165.8 | 10.38× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,425.8 | 5,630.1 | 10.38× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,588.0 | 248.5 | 10.41× faster |
| std | 1,024 elements | 14,012.2 | 1,339.5 | 10.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,600.5 | 1,300.0 | 10.46× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,935.1 | 280.0 | 10.48× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,020.2 | 860.0 | 10.49× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,390.8 | 5,750.1 | 10.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,680.8 | 5,480.1 | 10.53× faster |
| any | 3 elements | 2,554.0 | 239.5 | 10.66× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,425.0 | 320.0 | 10.70× faster |
| mean | 1,024 elements | 3,812.0 | 353.5 | 10.78× faster |
| determinant | 3 × 3 | 3,121.3 | 287.2 | 10.87× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,840.0 | 260.0 | 10.92× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,500.1 | 320.0 | 10.94× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 2,594.5 | 236.5 | 10.97× faster |
| linalg.det | 3 × 3 | 3,128.9 | 284.5 | 11.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,295.8 | 4,910.0 | 11.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,400.0 | 1,300.0 | 11.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,555.8 | 5,010.1 | 11.09× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 72,806.1 | 6,550.1 | 11.12× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 59,475.9 | 5,340.1 | 11.14× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,661.5 | 238.0 | 11.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,550.5 | 1,300.0 | 11.19× faster |
| isclose | 1,024 elements | 21,911.3 | 1,928.5 | 11.36× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 31,499.0 | 2,771.5 | 11.37× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,540.1 | 310.0 | 11.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,150.5 | 1,300.0 | 11.65× faster |
| amin | 3 elements | 1,833.6 | 156.6 | 11.71× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,985.0 | 254.5 | 11.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,350.5 | 1,300.0 | 11.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,200.0 | 1,200.0 | 11.83× faster |
| Output reuse: any | 512 × 3, float64 | 7,720.1 | 650.0 | 11.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,450.0 | 1,300.0 | 11.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,500.0 | 1,300.0 | 11.92× faster |
| 2D vector length (norm) | pre-existing rows | 1,640.2 | 135.9 | 12.07× faster |
| any | 1,024 elements | 2,907.0 | 239.5 | 12.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 31,610.5 | 2,600.1 | 12.16× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 4,099.6 | 336.5 | 12.18× faster |
| linalg.norm | 3 elements | 1,487.6 | 121.6 | 12.23× faster |
| vector norm: ord=3, axis=0 | 8 elements | 5,405.1 | 440.0 | 12.28× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 4,496.1 | 365.5 | 12.30× faster |
| 3D vector length (norm) | pre-existing rows | 1,671.6 | 135.7 | 12.32× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 5,310.0 | 430.0 | 12.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 31,825.5 | 2,565.1 | 12.41× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,501.0 | 2,200.0 | 12.50× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 61,235.9 | 4,870.1 | 12.57× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,030.1 | 240.0 | 12.63× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,845.5 | 223.5 | 12.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,035.9 | 4,770.1 | 12.80× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 62,815.9 | 4,850.1 | 12.95× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,900.0 | 300.0 | 13.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,880.9 | 4,800.0 | 13.10× faster |
| distance | 3 elements | 2,028.0 | 154.2 | 13.15× faster |
| 3D vector distance | pre-existing rows | 2,348.4 | 177.1 | 13.26× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 11,649.7 | 878.5 | 13.26× faster |
| mean | 3 elements | 3,319.1 | 250.0 | 13.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 33,565.5 | 2,500.1 | 13.43× faster |
| argwhere | 3 elements | 2,896.0 | 214.9 | 13.48× faster |
| all | 3 elements | 2,303.6 | 169.6 | 13.58× faster |
| 2D vector distance | pre-existing rows | 2,322.6 | 169.8 | 13.68× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,000.0 | 2,100.0 | 13.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,950.0 | 500.0 | 13.90× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 3,151.5 | 218.5 | 14.42× faster |
| normalize | 3 elements | 2,311.9 | 157.5 | 14.68× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,680.0 | 250.0 | 14.72× faster |
| 3D vector normalization | pre-existing rows | 2,644.1 | 179.1 | 14.76× faster |
| unravel index | 1,024 elements | 16,257.2 | 1,098.5 | 14.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,450.5 | 900.0 | 14.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 24,235.3 | 1,620.0 | 14.96× faster |
| allclose | 1,024 elements | 24,908.4 | 1,645.5 | 15.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,650.5 | 900.0 | 15.17× faster |
| 2D vector normalization | pre-existing rows | 2,699.1 | 177.2 | 15.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.5 | 400.0 | 15.50× faster |
| roll | 1,024 elements | 9,964.6 | 636.5 | 15.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,150.0 | 900.0 | 15.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,350.5 | 900.0 | 15.94× faster |
| linspace | 3 elements | 5,221.2 | 327.0 | 15.97× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,360.0 | 270.0 | 16.15× faster |
| Output reuse: mean | 8 × 3, float64 | 5,015.1 | 310.0 | 16.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,650.5 | 900.0 | 16.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,650.5 | 900.0 | 16.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,700.5 | 900.0 | 16.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,800.0 | 900.0 | 16.44× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 16,700.2 | 1,000.0 | 16.70× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,919.6 | 234.5 | 16.71× faster |
| tile | 3 elements | 3,887.1 | 232.0 | 16.75× faster |
| linspace: array endpoints, axis=1 | 512 samples | 31,835.5 | 1,890.0 | 16.84× faster |
| nanmax | 3 elements, finite/NaN | 3,376.5 | 199.5 | 16.92× faster |
| Output reuse: ptp | 512 × 3, float64 | 35,555.5 | 2,080.0 | 17.09× faster |
| Output reuse: std | 8 × 3, float64 | 11,700.2 | 680.0 | 17.21× faster |
| Output reuse: var | 8 × 3, float64 | 11,570.2 | 670.0 | 17.27× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,561.1 | 317.0 | 17.54× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,654.6 | 320.5 | 17.64× faster |
| roll | 3 elements | 9,044.6 | 486.0 | 18.61× faster |
| unique: axis=0, return counts | 512 × 2 | 254,823.6 | 13,450.1 | 18.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,300.0 | 700.0 | 19.00× faster |
| Arguments: unique equal nan | 8 elements | 11,030.1 | 580.0 | 19.02× faster |
| nanmin | 3 elements, finite/NaN | 3,304.1 | 171.0 | 19.32× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 343,984.9 | 17,700.3 | 19.43× faster |
| Array protocol: contains | 3 int64 elements | 2,014.1 | 103.2 | 19.52× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,230.1 | 310.0 | 20.10× faster |
| unique: return counts | 8 elements | 13,185.2 | 655.1 | 20.13× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,510.1 | 570.0 | 20.19× faster |
| unique: axis=0, return index | 512 × 2 | 268,188.8 | 13,220.1 | 20.29× faster |
| random.randint | 3 elements | 7,416.1 | 361.5 | 20.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,600.0 | 600.0 | 21.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 22,280.3 | 1,060.0 | 21.02× faster |
| Arguments: var correction | 8 × 3, float64 | 11,270.2 | 530.0 | 21.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 600.0 | 21.50× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 296,639.2 | 13,795.2 | 21.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,000.0 | 600.0 | 21.67× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,125.2 | 530.0 | 22.88× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,260.1 | 490.0 | 22.98× faster |
| unique: return index, return counts, return inverse | 8 elements | 24,885.4 | 1,020.0 | 24.40× faster |
| Arguments: std correction | 8 × 3, float64 | 11,880.2 | 485.0 | 24.50× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,775.2 | 480.0 | 24.53× faster |
| Arguments: unique options | 8 elements | 21,950.3 | 890.0 | 24.66× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 15,100.0 | 600.0 | 25.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 15,500.0 | 600.0 | 25.83× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,609.1 | 253.0 | 26.12× faster |
| unique with inverse indices | 8 elements, float64, reversed | 16,900.5 | 600.0 | 28.17× faster |
| nansum | 3 elements, finite/NaN | 4,998.1 | 174.5 | 28.64× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 17,250.5 | 600.0 | 28.75× faster |
| isclose | 3 elements | 17,677.2 | 572.0 | 30.90× faster |
| unique | 3 elements | 18,800.0 | 405.4 | 46.37× faster |
| std | 3 elements | 12,051.2 | 237.5 | 50.74× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 54,600.8 | 1,040.0 | 52.50× faster |
| allclose | 3 elements | 20,318.3 | 360.0 | 56.44× faster |
| unique: axis=0, return index | 8 × 2 | 51,695.8 | 870.0 | 59.42× faster |
| var | 3 elements | 11,176.7 | 187.5 | 59.61× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 75,886.0 | 1,130.0 | 67.16× faster |
| unique: axis=0, return counts | 8 × 2 | 61,365.9 | 890.0 | 68.95× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 29,693.4 | 274.0 | 108.37× faster |
| cross | 3 elements | 24,766.3 | 177.5 | 139.53× faster |
| 3D vector cross product | pre-existing rows | 25,239.4 | 179.6 | 140.53× faster |
| Array protocol: repr | 3 int64 elements | 36,178.0 | 196.7 | 183.92× faster |
| coplanar | 4 points | 32,278.5 | 79.5 | 406.02× faster |
| coplanar | 1,024 points | 1,328,473.9 | 1,784.5 | 744.45× faster |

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

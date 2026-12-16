# nvarray full benchmark (aarch64, linux)

**2026-12-16 04:22 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1982/1997**
Median nvarray vs NumPy: **2.31× faster** · Average nvarray vs NumPy: **3.85× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: bitwise and **NumPy wins** | 8 × 3, int64 | 462.2 | 1,547.3 | 3.35× slower |
| Output reuse: bitwise or **NumPy wins** | 8 × 3, int64 | 452.2 | 1,507.1 | 3.33× slower |
| Output reuse: bitwise xor **NumPy wins** | 8 × 3, int64 | 462.2 | 1,527.2 | 3.30× slower |
| Output reuse: concatenate **NumPy wins** | 8 × 3, float64 | 592.8 | 1,758.3 | 2.97× slower |
| Output reuse: invert **NumPy wins** | 8 × 3, int64 | 331.6 | 844.0 | 2.55× slower |
| 2D equal with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 3,722.0 | 7,343.0 | 1.97× slower |
| Output reuse: right shift **NumPy wins** | 8 × 3, int64 | 522.4 | 884.2 | 1.69× slower |
| Output reuse: left shift **NumPy wins** | 8 × 3, int64 | 542.6 | 894.2 | 1.65× slower |
| Array method: transpose **NumPy wins** | 1,024 elements | 157.8 | 167.3 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.8 | 60.8 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.8 | 60.3 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 57.8 | 58.8 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 58.3 | 58.8 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.0 | 52.1 | 1.00× slower |
| Arguments: array copy | 512 × 3, float64 | 170.8 | 170.8 | same speed |
| in-place power | 3 elements | 704.0 | 703.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 52.7 | 52.1 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 70,214.1 | 67,326.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 83,756.1 | 79,934.5 | 1.05× faster |
| Array method: tolist | 3 elements | 123.7 | 117.6 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 204.7 | 194.2 | 1.05× faster |
| Array method: tolist | 1,024 elements | 15,677.0 | 14,744.5 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.7 | 140.7 | 1.07× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,409.0 | 1,307.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 91.9 | 84.1 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,106.0 | 1,006.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 258.5 | 235.0 | 1.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,107.0 | 1,006.0 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,107.0 | 1,005.5 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,149.2 | 62,268.7 | 1.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,006.0 | 905.0 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 905.0 | 1.11× faster |
| Output reuse: isposinf | 8 × 3, float64 | 944.5 | 844.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 905.0 | 804.5 | 1.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 906.0 | 805.0 | 1.13× faster |
| Array method: reshape | 1,024 elements | 156.9 | 139.4 | 1.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 905.0 | 804.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,043.1 | 919.1 | 1.13× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 804.0 | 704.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.8 | 140.7 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,621.4 | 49,444.1 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 198.1 | 172.3 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.9 | 124.5 | 1.16× faster |
| Array method: transpose | 3 elements | 187.2 | 160.3 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,228.5 | 1,051.1 | 1.17× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,210.7 | 1,024.9 | 1.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,308.0 | 1,106.0 | 1.18× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,207.0 | 1,006.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,207.0 | 1,006.0 | 1.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 905.0 | 754.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,207.5 | 1,006.0 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 1,005.5 | 1.20× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 855.0 | 705.0 | 1.21× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 855.0 | 704.5 | 1.21× faster |
| Arguments: asarray copy | 512 × 3, float64 | 170.8 | 140.7 | 1.21× faster |
| Arguments: array copy | 8 × 3, float64 | 170.9 | 140.7 | 1.21× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 905.0 | 1.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 905.0 | 1.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 905.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,106.5 | 905.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.5 | 905.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,107.0 | 905.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,107.0 | 905.0 | 1.22× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,107.0 | 905.0 | 1.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,112.0 | 1,710.0 | 1.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,112.0 | 1,710.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,112.0 | 1,710.0 | 1.24× faster |
| atleast 1d | 3 elements | 180.5 | 145.8 | 1.24× faster |
| Arguments: astype dtype | 512 × 3, float64 | 512.4 | 411.9 | 1.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,006.0 | 805.0 | 1.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,006.0 | 805.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 805.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 805.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 805.0 | 1.25× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,006.0 | 805.0 | 1.25× faster |
| Output reuse: radians | 8 × 3, float64 | 301.4 | 241.1 | 1.25× faster |
| Output reuse: degrees | 8 × 3, float64 | 301.4 | 241.1 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 804.0 | 1.25× faster |
| Arguments: transpose axes | 8 × 3, float64 | 391.9 | 311.5 | 1.26× faster |
| atleast 1d | 1,024 elements | 185.0 | 146.8 | 1.26× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 331.6 | 261.2 | 1.27× faster |
| Array method: ravel | 1,024 elements | 105.0 | 82.7 | 1.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,219.0 | 2,514.0 | 1.28× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 905.0 | 705.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 905.0 | 704.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 905.5 | 704.0 | 1.29× faster |
| in-place bitwise and | 3 elements | 905.0 | 703.0 | 1.29× faster |
| zeros | 1,024 elements | 184.4 | 143.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,118.0 | 2,414.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,118.0 | 2,414.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 855.0 | 1.29× faster |
| Array method: reshape | 3 elements | 156.7 | 120.7 | 1.30× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,307.0 | 1,006.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,308.0 | 1,006.0 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 3,018.0 | 2,313.5 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 6,186.0 | 4,727.5 | 1.31× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 633.0 | 482.3 | 1.31× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,056.0 | 804.0 | 1.31× faster |
| nvarray | 3 elements | 121.1 | 91.4 | 1.32× faster |
| Output reuse: arcsin | 8 × 3, float64 | 346.6 | 261.2 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,207.0 | 906.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,207.0 | 906.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,207.0 | 906.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 805.0 | 604.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 804.0 | 603.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 905.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 905.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.0 | 905.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 905.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 905.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 905.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 905.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,207.0 | 905.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,207.0 | 905.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,207.0 | 905.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,207.0 | 905.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,207.0 | 905.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,207.0 | 905.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.1 | 905.0 | 1.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,219.0 | 2,413.0 | 1.33× faster |
| in-place bitwise xor | 1,024 elements | 1,206.0 | 904.0 | 1.33× faster |
| bincount | 3 elements | 214.4 | 160.7 | 1.33× faster |
| square | 1,024 elements | 335.3 | 249.3 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,167.6 | 866.9 | 1.35× faster |
| empty | 1,024 elements | 140.4 | 104.0 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,177.7 | 9,757.5 | 1.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,425.0 | 3,269.0 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 190.9 | 140.7 | 1.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 955.5 | 704.0 | 1.36× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 955.5 | 704.0 | 1.36× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 622.9 | 457.2 | 1.36× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,763.0 | 7,897.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,509.0 | 1,107.0 | 1.36× faster |
| maximum | 1,024 elements | 420.8 | 308.4 | 1.36× faster |
| true divide | 1,024 elements | 443.6 | 324.2 | 1.37× faster |
| integer not equal | 1,024 elements, int64 | 413.0 | 301.3 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 805.0 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 805.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 805.0 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 805.0 | 1.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 805.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 805.0 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,106.0 | 805.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.5 | 805.0 | 1.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,320.0 | 2,414.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,106.0 | 804.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,107.0 | 804.5 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,107.0 | 804.0 | 1.38× faster |
| Output reuse: square | 512 × 3, float64 | 502.4 | 361.7 | 1.39× faster |
| divide | 1,024 elements | 446.9 | 320.5 | 1.39× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.0 | 1,006.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,408.0 | 1,006.0 | 1.40× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 351.6 | 251.2 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,336.8 | 8,097.7 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,408.5 | 1,006.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,408.5 | 1,006.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,409.0 | 1,006.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,409.0 | 1,005.5 | 1.40× faster |
| zeros | 3 elements | 121.6 | 86.6 | 1.40× faster |
| minimum | 1,024 elements | 432.0 | 307.6 | 1.40× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,348.0 | 5,934.5 | 1.41× faster |
| flip | 3 elements | 353.4 | 250.4 | 1.41× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 855.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,207.0 | 855.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,806.5 | 6,940.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,399.0 | 5,935.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,006.0 | 705.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 705.0 | 1.43× faster |
| empty | 3 elements | 118.2 | 82.8 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,006.0 | 704.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,005.5 | 704.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,006.0 | 704.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,006.0 | 704.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,006.0 | 704.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,006.0 | 704.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,006.0 | 704.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,006.0 | 704.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 704.0 | 1.43× faster |
| Array method: ravel | 3 elements | 112.5 | 78.5 | 1.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,313.0 | 1,609.0 | 1.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,157.0 | 804.0 | 1.44× faster |
| isinf | 1,024 elements | 364.0 | 252.4 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,307.0 | 905.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,307.5 | 905.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,307.5 | 905.0 | 1.44× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,308.0 | 905.0 | 1.45× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.0 | 905.0 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,308.0 | 905.0 | 1.45× faster |
| random.seed | seed value | 1,171.5 | 810.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,112.5 | 1,459.0 | 1.45× faster |
| float64 | scalar 1,024 | 119.0 | 82.1 | 1.45× faster |
| where(condition): 1d | 8 elements | 291.7 | 201.2 | 1.45× faster |
| nvarray | 1,024 elements | 185.7 | 128.0 | 1.45× faster |
| Output reuse: expm1 | 8 × 3, float64 | 351.6 | 241.1 | 1.46× faster |
| Arguments: bincount weights | 8 elements | 366.7 | 251.2 | 1.46× faster |
| var | 3 elements | 4,429.0 | 3,028.0 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 808.8 | 552.6 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,062.5 | 1,409.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,621.2 | 1,790.1 | 1.46× faster |
| add | 1,024 elements | 435.6 | 297.2 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.5 | 754.5 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,213.5 | 1,509.0 | 1.47× faster |
| fmax | 3 elements | 231.0 | 157.3 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,514.5 | 1,710.0 | 1.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 251.2 | 170.8 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,816.0 | 1,911.0 | 1.47× faster |
| iterable | 3 elements | 106.1 | 71.9 | 1.48× faster |
| Output reuse: exp | 8 × 3, float64 | 341.6 | 231.1 | 1.48× faster |
| Output reuse: arctan | 8 × 3, float64 | 341.7 | 231.1 | 1.48× faster |
| isnan | 1,024 elements | 372.5 | 251.9 | 1.48× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 432.0 | 291.4 | 1.48× faster |
| sqrt out | 512 elements | 432.5 | 291.7 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,219.0 | 2,163.0 | 1.49× faster |
| Output reuse: sqrt | 512 × 3, float64 | 823.9 | 552.6 | 1.49× faster |
| frombuffer.writable | 3 elements | 170.8 | 114.5 | 1.49× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,154.0 | 6,136.0 | 1.49× faster |
| Array method: copy | 3 elements | 151.3 | 101.4 | 1.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 905.0 | 604.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 905.0 | 604.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 905.0 | 604.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 905.0 | 604.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 905.5 | 604.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 805.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 805.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 805.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 805.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 805.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 805.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,207.0 | 805.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,207.0 | 805.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,207.0 | 805.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,207.0 | 805.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,207.0 | 805.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,207.0 | 805.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,207.0 | 805.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,207.0 | 805.0 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 361.7 | 241.2 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,207.5 | 805.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,112.0 | 1,408.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,716.0 | 1,810.5 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,207.0 | 804.5 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,508.0 | 1,005.0 | 1.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,716.0 | 1,810.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 905.0 | 603.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 905.0 | 603.0 | 1.50× faster |
| in-place mod | 3 elements | 905.0 | 603.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,207.0 | 804.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,207.0 | 804.0 | 1.50× faster |
| var | 1,024 elements | 5,268.9 | 3,506.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,717.5 | 2,471.7 | 1.50× faster |
| greater equal | 1,024 elements | 391.8 | 259.0 | 1.51× faster |
| float64 | scalar 3 | 123.5 | 81.6 | 1.51× faster |
| array | 3 elements | 204.0 | 134.7 | 1.51× faster |
| sqrt | 1,024 elements | 531.5 | 348.4 | 1.53× faster |
| multiply | 1,024 elements | 434.0 | 284.2 | 1.53× faster |
| Output reuse: rint | 8 × 3, float64 | 276.3 | 180.8 | 1.53× faster |
| integer floor divide | 1,024 elements, int64 | 1,122.2 | 733.3 | 1.53× faster |
| rad2deg | 3 elements | 214.7 | 140.1 | 1.53× faster |
| deg2rad | 3 elements | 207.9 | 135.6 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,314.0 | 1,509.0 | 1.53× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,157.0 | 754.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,319.0 | 2,162.5 | 1.53× faster |
| radians | 3 elements | 216.4 | 140.9 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,710.0 | 1,107.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,710.0 | 1,106.5 | 1.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,549.5 | 5,532.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,710.0 | 1,106.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,710.0 | 1,106.0 | 1.55× faster |
| remainder | 3 elements | 240.3 | 155.1 | 1.55× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 6,236.0 | 4,023.0 | 1.55× faster |
| power | 3 elements | 249.8 | 160.9 | 1.55× faster |
| degrees | 3 elements | 210.7 | 135.7 | 1.55× faster |
| pow | 3 elements | 250.5 | 161.3 | 1.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,408.0 | 906.0 | 1.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,408.0 | 906.0 | 1.55× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,408.0 | 906.0 | 1.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.0 | 905.5 | 1.55× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,408.0 | 905.5 | 1.55× faster |
| Output reuse: sqrt | 8 × 3, float64 | 281.3 | 180.9 | 1.56× faster |
| Output reuse: ceil | 8 × 3, float64 | 281.3 | 180.9 | 1.56× faster |
| operator.floordiv | 1,024 elements | 1,127.5 | 724.8 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,408.0 | 905.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,408.0 | 905.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,408.0 | 905.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,408.0 | 905.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,408.0 | 905.0 | 1.56× faster |
| Output reuse: abs | 8 × 3, float64 | 281.3 | 180.8 | 1.56× faster |
| Output reuse: floor | 8 × 3, float64 | 281.3 | 180.8 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 281.4 | 180.8 | 1.56× faster |
| in-place bitwise and | 1,024 elements | 1,407.0 | 904.0 | 1.56× faster |
| integer operator.greater | 1,024 elements, int64 | 404.0 | 259.4 | 1.56× faster |
| operator.divmod | 1,024 elements | 1,815.9 | 1,164.7 | 1.56× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,257.0 | 805.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,257.0 | 805.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,257.5 | 805.0 | 1.56× faster |
| integer greater | 1,024 elements, int64 | 381.9 | 244.4 | 1.56× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,257.0 | 804.0 | 1.56× faster |
| mod | 3 elements | 242.1 | 154.8 | 1.56× faster |
| Arguments: bincount weights | 512 elements | 974.6 | 623.0 | 1.56× faster |
| less | 1,024 elements | 389.2 | 248.7 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 582.7 | 371.8 | 1.57× faster |
| integer divmod | 1,024 elements, int64 | 1,690.4 | 1,078.5 | 1.57× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,107.0 | 705.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,107.0 | 705.0 | 1.57× faster |
| integer less | 1,024 elements, int64 | 374.6 | 238.5 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 704.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 704.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 704.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 704.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 704.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,107.0 | 704.5 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,107.0 | 704.5 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,107.0 | 704.5 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 704.5 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.5 | 704.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,106.5 | 704.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,106.5 | 704.0 | 1.57× faster |
| in-place floor divide | 3 elements | 1,105.0 | 703.0 | 1.57× faster |
| in-place bitwise xor | 3 elements | 1,105.0 | 703.0 | 1.57× faster |
| in-place left shift | 3 elements | 1,105.0 | 703.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,107.0 | 704.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,107.0 | 704.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,107.0 | 704.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,107.0 | 704.0 | 1.57× faster |
| in-place right shift | 3 elements | 1,105.5 | 703.0 | 1.57× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,107.1 | 704.0 | 1.57× faster |
| floor divide | 1,024 elements | 4,450.9 | 2,823.1 | 1.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,745.1 | 8,082.6 | 1.58× faster |
| Output reuse: isinf | 512 × 3, float64 | 411.9 | 261.2 | 1.58× faster |
| Array method: flatten | 3 elements | 166.7 | 105.7 | 1.58× faster |
| random.rand | 1,024 elements | 3,783.3 | 2,397.2 | 1.58× faster |
| sin out | 8 elements | 301.7 | 191.1 | 1.58× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 956.0 | 604.0 | 1.58× faster |
| add | 3 elements | 239.9 | 151.5 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 377.6 | 238.2 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 382.8 | 241.2 | 1.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 3,520.0 | 2,213.0 | 1.59× faster |
| Output reuse: log | 8 × 3, float64 | 351.7 | 221.1 | 1.59× faster |
| Output reuse: cos | 8 × 3, float64 | 351.7 | 221.0 | 1.59× faster |
| Output reuse: tan | 8 × 3, float64 | 351.7 | 221.0 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,588.0 | 3,505.6 | 1.59× faster |
| integer multiply | 1,024 elements, int64 | 581.2 | 364.5 | 1.59× faster |
| integer subtract | 1,024 elements, int64 | 449.7 | 281.9 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,609.0 | 1,006.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,609.0 | 1,006.0 | 1.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,207.0 | 754.5 | 1.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,414.0 | 1,509.0 | 1.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,414.5 | 1,509.0 | 1.60× faster |
| Output reuse: negative | 8 × 3, float64 | 281.3 | 175.8 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,207.5 | 754.5 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,415.0 | 1,509.0 | 1.60× faster |
| iterable | 1,024 elements | 115.1 | 71.9 | 1.60× faster |
| equal | 1,024 elements | 387.6 | 241.2 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,165.5 | 6,941.0 | 1.61× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,458.5 | 906.0 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,917.0 | 1,811.0 | 1.61× faster |
| Output reuse: divmod | 8 × 3, float64 | 833.9 | 517.4 | 1.61× faster |
| integer less equal | 1,024 elements, int64 | 390.2 | 241.9 | 1.61× faster |
| take | 1,024 elements | 1,305.4 | 808.0 | 1.62× faster |
| multiply | 3 elements | 245.7 | 151.9 | 1.62× faster |
| greater | 1,024 elements | 388.3 | 239.8 | 1.62× faster |
| less equal | 1,024 elements | 393.4 | 242.8 | 1.62× faster |
| count nonzero | 1,024 elements | 499.1 | 307.5 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,307.0 | 805.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,307.0 | 805.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.0 | 805.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.5 | 805.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,308.0 | 805.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,308.0 | 805.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,922.5 | 2,414.0 | 1.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.5 | 804.5 | 1.63× faster |
| in-place right shift | 1,024 elements | 1,307.0 | 804.0 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,319.8 | 1,425.1 | 1.63× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,121.5 | 7,444.0 | 1.63× faster |
| where(condition): 2d | 8 × 2 | 442.6 | 271.6 | 1.63× faster |
| subtract | 3 elements | 236.3 | 144.9 | 1.63× faster |
| atleast 2d | 3 elements | 348.9 | 213.7 | 1.63× faster |
| round.decimals | 1,024 elements | 2,040.3 | 1,248.1 | 1.63× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 361.7 | 221.1 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,247.5 | 5,029.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,248.0 | 5,029.0 | 1.64× faster |
| arctan | 1,024 elements | 3,290.3 | 2,003.9 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,379.0 | 8,148.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,314.0 | 1,408.0 | 1.64× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,914.5 | 6,639.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,756.5 | 5,934.0 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,565.0 | 1,559.0 | 1.65× faster |
| log2 | 3 elements | 206.1 | 125.2 | 1.65× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.0 | 855.0 | 1.65× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,408.0 | 855.0 | 1.65× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,408.0 | 855.0 | 1.65× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,408.5 | 855.0 | 1.65× faster |
| fmax | 1,024 elements | 460.5 | 279.3 | 1.65× faster |
| log | 3 elements | 208.1 | 126.2 | 1.65× faster |
| logical xor | 1,024 elements | 845.4 | 512.6 | 1.65× faster |
| Array method: flatten | 1,024 elements | 316.2 | 191.7 | 1.65× faster |
| flip | 1,024 elements | 352.9 | 213.7 | 1.65× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,911.0 | 1,157.0 | 1.65× faster |
| Output reuse: log10 | 8 × 3, float64 | 381.8 | 231.1 | 1.65× faster |
| Array method: copy | 1,024 elements | 310.3 | 187.6 | 1.65× faster |
| fabs | 3 elements | 199.6 | 120.6 | 1.66× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,665.5 | 1,609.5 | 1.66× faster |
| bitwise xor | 1,024 elements | 438.9 | 264.9 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,348.0 | 5,029.0 | 1.66× faster |
| arcsin | 1,024 elements | 4,064.0 | 2,446.8 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 473.1 | 284.5 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,958.0 | 5,985.0 | 1.66× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,023.2 | 4,220.0 | 1.66× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,006.0 | 604.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,006.0 | 604.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,006.0 | 604.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,006.0 | 604.0 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 403.7 | 242.3 | 1.67× faster |
| in-place bitwise or | 3 elements | 1,005.0 | 603.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 452.2 | 271.3 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,508.5 | 905.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 753.6 | 452.1 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,520.5 | 2,112.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,018.0 | 1,810.5 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 404.0 | 242.3 | 1.67× faster |
| arctan | 3 elements | 214.7 | 128.7 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,006.0 | 603.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,006.0 | 603.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,656.0 | 5,783.0 | 1.67× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,520.5 | 4,501.3 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 405.6 | 242.2 | 1.67× faster |
| isfinite | 1,024 elements | 360.0 | 214.2 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,722.0 | 2,213.0 | 1.68× faster |
| Arguments: empty like shape | 8 × 3, float64 | 371.7 | 221.0 | 1.68× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,358.0 | 805.0 | 1.69× faster |
| sqrt out | 8 elements | 271.6 | 161.0 | 1.69× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,358.0 | 805.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,716.0 | 1,610.0 | 1.69× faster |
| power | 1,024 elements | 6,683.2 | 3,960.6 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,716.0 | 1,609.0 | 1.69× faster |
| trunc | 3 elements | 245.3 | 145.3 | 1.69× faster |
| around.decimals | 1,024 elements | 2,039.8 | 1,204.8 | 1.69× faster |
| Output reuse: log2 | 8 × 3, float64 | 391.8 | 231.1 | 1.70× faster |
| fmin | 3 elements | 266.4 | 156.8 | 1.70× faster |
| floor divide | 3 elements | 239.7 | 140.7 | 1.70× faster |
| Output reuse: isfinite | 512 × 3, float64 | 462.2 | 271.3 | 1.70× faster |
| pow | 1,024 elements | 6,658.5 | 3,906.9 | 1.70× faster |
| signbit | 1,024 elements | 342.9 | 201.1 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 466.8 | 273.3 | 1.71× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,157.7 | 2,430.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 705.0 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,206.0 | 704.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,207.0 | 704.5 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,621.0 | 2,113.0 | 1.71× faster |
| fromiter | 3 elements | 419.7 | 244.9 | 1.71× faster |
| Output reuse: sin | 8 × 3, float64 | 361.7 | 211.0 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,690.0 | 985.8 | 1.71× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,657.0 | 5,633.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,207.0 | 704.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 704.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 704.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,207.0 | 704.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 704.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,414.0 | 1,408.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 704.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,207.0 | 704.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,207.0 | 704.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,206.0 | 703.0 | 1.72× faster |
| operator.xor | 1,024 elements | 460.0 | 267.9 | 1.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,532.0 | 3,219.0 | 1.72× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,118.0 | 1,811.0 | 1.72× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,559.0 | 905.0 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 418.5 | 242.9 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,147.0 | 4,727.5 | 1.72× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.6 | 1,296.2 | 1.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,085.0 | 3,520.0 | 1.73× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 833.9 | 482.3 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 473.0 | 273.2 | 1.73× faster |
| bitwise or | 1,024 elements | 473.4 | 273.3 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,615.0 | 1,509.0 | 1.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,615.0 | 1,509.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,615.0 | 1,509.0 | 1.73× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,308.0 | 754.5 | 1.73× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.0 | 754.5 | 1.73× faster |
| not equal | 1,024 elements | 419.4 | 241.7 | 1.74× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,988.5 | 2,873.5 | 1.74× faster |
| fmin | 1,024 elements | 468.0 | 269.3 | 1.74× faster |
| fmin.different | 1,024 elements | 425.7 | 244.0 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 823.9 | 472.2 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.0 | 805.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,408.0 | 805.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,408.0 | 805.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,408.0 | 805.0 | 1.75× faster |
| Output reuse: square | 8 × 3, float64 | 281.3 | 160.8 | 1.75× faster |
| Output reuse: logical not | 8 × 3, float64 | 281.3 | 160.8 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,817.0 | 1,610.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,408.5 | 805.0 | 1.75× faster |
| Output reuse: isnan | 512 × 3, float64 | 457.2 | 261.3 | 1.75× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 597.8 | 341.6 | 1.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,506.0 | 5,432.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,408.0 | 804.5 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,408.0 | 804.5 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,409.0 | 805.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,409.0 | 805.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,409.0 | 805.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,409.0 | 805.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,409.0 | 805.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,113.0 | 1,207.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.0 | 804.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,408.5 | 804.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,409.0 | 804.0 | 1.75× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 828.9 | 472.3 | 1.76× faster |
| integer operator.multiply | 1,024 elements, int64 | 627.7 | 356.6 | 1.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 214.9 | 122.0 | 1.76× faster |
| atleast 2d | 1,024 elements | 384.1 | 217.7 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,666.0 | 1,509.0 | 1.77× faster |
| 3D vector addition | pre-existing rows | 253.7 | 143.5 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,313.0 | 1,308.0 | 1.77× faster |
| bitwise and | 1,024 elements | 482.6 | 272.9 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,314.0 | 1,308.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,314.0 | 1,307.5 | 1.77× faster |
| indices | 32 × 32 | 2,207.0 | 1,244.7 | 1.77× faster |
| Arguments: fromiter count | 8 Python integers | 552.6 | 311.5 | 1.77× faster |
| divide | 3 elements | 212.1 | 119.5 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 251.8 | 141.6 | 1.78× faster |
| concatenate | 1,024 elements | 704.3 | 395.6 | 1.78× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,811.0 | 10,562.0 | 1.78× faster |
| exp | 3 elements | 225.2 | 126.2 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,257.0 | 704.0 | 1.79× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,257.0 | 704.0 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 435.9 | 244.1 | 1.79× faster |
| 2D vector addition | pre-existing rows | 254.2 | 142.2 | 1.79× faster |
| integer add | 3 elements, int64 | 229.7 | 128.4 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,907.0 | 5,532.0 | 1.79× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,199.0 | 4,014.0 | 1.79× faster |
| arcsinh | 3 elements | 253.9 | 141.3 | 1.80× faster |
| ndim | 3 elements | 160.9 | 89.5 | 1.80× faster |
| integer add | 1,024 elements, int64 | 453.9 | 252.3 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,716.0 | 1,509.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,716.0 | 1,509.0 | 1.80× faster |
| Output reuse: greater | 512 × 3, float64 | 542.5 | 301.4 | 1.80× faster |
| Output reuse: signbit | 8 × 3, float64 | 271.3 | 150.7 | 1.80× faster |
| logical xor | 3 elements | 230.3 | 127.8 | 1.80× faster |
| rint | 1,024 elements | 381.4 | 211.6 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,712.0 | 5,934.0 | 1.81× faster |
| Output reuse: isinf | 8 × 3, float64 | 281.3 | 155.7 | 1.81× faster |
| 2D vector subtraction | pre-existing rows | 253.4 | 140.2 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,550.0 | 4,727.0 | 1.81× faster |
| ndim | 1,024 elements | 162.9 | 90.0 | 1.81× faster |
| integer divmod | 3 elements, int64 | 519.5 | 287.0 | 1.81× faster |
| diagonal | 32 × 32 | 502.5 | 277.6 | 1.81× faster |
| Output reuse: add | 512 × 3, float64 | 673.2 | 371.8 | 1.81× faster |
| Output reuse: subtract | 512 × 3, float64 | 673.2 | 371.8 | 1.81× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,202.1 | 663.9 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,917.0 | 1,609.0 | 1.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,458.5 | 804.5 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,304.0 | 5,129.0 | 1.81× faster |
| arcsinh | 1,024 elements | 6,367.0 | 3,505.0 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,060.0 | 5,533.0 | 1.82× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,894.7 | 3,239.1 | 1.82× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,259.6 | 3,436.2 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,130.0 | 2,816.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,118.0 | 1,710.0 | 1.82× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,088.5 | 8,249.0 | 1.83× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,185.6 | 648.1 | 1.83× faster |
| arctan2 | 3 elements | 254.5 | 138.9 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,532.0 | 3,018.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,532.0 | 3,017.0 | 1.83× faster |
| Output reuse: positive | 8 × 3, float64 | 331.6 | 180.8 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,107.0 | 603.5 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,712.0 | 5,833.5 | 1.84× faster |
| concatenate | 3 elements | 384.1 | 209.1 | 1.84× faster |
| subtract | 1,024 elements | 422.0 | 229.7 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,253.5 | 5,029.0 | 1.84× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,013.6 | 2,722.8 | 1.84× faster |
| sinh | 3 elements | 255.4 | 138.7 | 1.84× faster |
| true divide | 3 elements | 229.5 | 124.6 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,520.0 | 1,911.0 | 1.84× faster |
| Array method: min | 1,024 elements | 425.7 | 230.8 | 1.84× faster |
| integer minimum | 1,024 elements, int64 | 418.6 | 226.9 | 1.84× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,207.0 | 654.0 | 1.85× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,207.0 | 654.0 | 1.85× faster |
| diagonal | 1 × 3 | 510.5 | 276.6 | 1.85× faster |
| frombuffer.writable | 1,024 elements | 186.7 | 101.1 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,414.0 | 1,307.0 | 1.85× faster |
| empty like | 3 elements | 180.5 | 97.5 | 1.85× faster |
| Output reuse: abs | 512 × 3, float64 | 502.4 | 271.2 | 1.85× faster |
| in-place power | 1,024 elements | 1,306.0 | 704.0 | 1.86× faster |
| Array method: astype | 3 elements | 209.4 | 112.8 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,307.0 | 704.0 | 1.86× faster |
| Array method: all | 1,024 elements | 765.9 | 412.5 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,308.0 | 704.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,308.0 | 704.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.0 | 704.0 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,308.0 | 704.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,308.0 | 704.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,308.0 | 704.0 | 1.86× faster |
| logical and | 1,024 elements | 692.7 | 372.8 | 1.86× faster |
| log10 | 3 elements | 246.8 | 132.7 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.0 | 754.5 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.0 | 754.5 | 1.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 281.3 | 150.7 | 1.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,816.0 | 1,508.5 | 1.87× faster |
| Output reuse: sign | 8 × 3, float64 | 291.3 | 155.8 | 1.87× faster |
| Output reuse: arccos | 8 × 3, float64 | 432.0 | 231.0 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,508.0 | 805.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,017.5 | 1,610.0 | 1.87× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,509.0 | 805.0 | 1.87× faster |
| Output reuse: round | 512 × 3, float64 | 979.6 | 522.5 | 1.87× faster |
| Output reuse: signbit | 512 × 3, float64 | 452.1 | 241.1 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,972.7 | 4,250.1 | 1.88× faster |
| Output reuse: sinh | 8 × 3, float64 | 472.2 | 251.2 | 1.88× faster |
| integer multiply | 3 elements, int64 | 231.5 | 123.1 | 1.88× faster |
| square | 3 elements | 200.6 | 106.6 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 889.2 | 472.2 | 1.88× faster |
| operator.divmod | 3 elements | 546.3 | 290.0 | 1.88× faster |
| integer maximum | 1,024 elements, int64 | 428.1 | 227.2 | 1.88× faster |
| expm1 | 3 elements | 242.8 | 128.7 | 1.89× faster |
| arcsin | 3 elements | 244.8 | 129.7 | 1.89× faster |
| Output reuse: sign | 512 × 3, float64 | 854.0 | 452.2 | 1.89× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,710.0 | 905.0 | 1.89× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,710.0 | 905.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,461.0 | 5,532.0 | 1.89× faster |
| rint | 3 elements | 236.5 | 125.0 | 1.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,666.0 | 1,408.0 | 1.89× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,911.0 | 1,006.0 | 1.90× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,911.0 | 1,006.0 | 1.90× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 381.8 | 200.9 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,911.0 | 1,005.0 | 1.90× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,758.0 | 5,130.0 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 401.9 | 211.0 | 1.90× faster |
| log1p | 3 elements | 247.3 | 129.7 | 1.91× faster |
| abs | 1,024 elements | 365.7 | 191.7 | 1.91× faster |
| logical or | 3 elements | 234.8 | 123.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 422.0 | 221.0 | 1.91× faster |
| unique: return counts | 512 elements | 6,342.4 | 3,319.5 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,952.0 | 4,677.0 | 1.91× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,157.0 | 604.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,313.5 | 1,207.0 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,081.4 | 563.4 | 1.92× faster |
| isinf | 3 elements | 242.3 | 126.2 | 1.92× faster |
| Output reuse: ceil | 512 × 3, float64 | 482.3 | 251.2 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,757.0 | 5,079.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,514.0 | 1,308.0 | 1.92× faster |
| Output reuse: maximum | 512 × 3, float64 | 869.1 | 452.1 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,515.0 | 1,308.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,515.0 | 1,308.0 | 1.92× faster |
| signbit | 3 elements | 239.8 | 124.7 | 1.92× faster |
| Output reuse: trunc | 512 × 3, float64 | 502.3 | 261.2 | 1.92× faster |
| integer negative | 1,024 elements, int64 | 380.4 | 197.8 | 1.92× faster |
| Output reuse: rint | 512 × 3, float64 | 502.4 | 261.2 | 1.92× faster |
| isnan | 3 elements | 241.8 | 125.7 | 1.92× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,715.0 | 1,408.0 | 1.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,716.0 | 1,408.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,716.0 | 1,408.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,716.0 | 1,408.0 | 1.93× faster |
| copy | 3 elements | 297.1 | 153.8 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,108.5 | 5,230.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,917.0 | 1,509.0 | 1.93× faster |
| Output reuse: divide | 512 × 3, float64 | 738.5 | 381.8 | 1.93× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 310.2 | 160.3 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,118.0 | 1,610.0 | 1.94× faster |
| logical and | 3 elements | 236.9 | 122.3 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,118.0 | 1,609.0 | 1.94× faster |
| Array method: max | 1,024 elements | 430.2 | 221.9 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,320.0 | 1,710.0 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,721.0 | 1,911.0 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,721.5 | 1,911.0 | 1.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 371.8 | 190.9 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,923.0 | 2,012.0 | 1.95× faster |
| copy | 1,024 elements | 461.0 | 236.3 | 1.95× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,508.3 | 7,942.5 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 235.8 | 120.6 | 1.96× faster |
| integer subtract | 3 elements, int64 | 235.3 | 120.1 | 1.96× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,950.0 | 8,651.0 | 1.96× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,027.4 | 5,114.1 | 1.96× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,766.0 | 1,408.0 | 1.96× faster |
| frombuffer | 3 elements | 194.7 | 99.1 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,967.0 | 1,509.0 | 1.97× faster |
| absolute | 1,024 elements | 366.9 | 186.6 | 1.97× faster |
| negative | 1,024 elements | 374.0 | 190.1 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 612.9 | 311.5 | 1.97× faster |
| integer operator.add | 1,024 elements, int64 | 480.7 | 244.3 | 1.97× faster |
| fmin.different | 3 elements | 240.5 | 122.0 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,751.0 | 4,426.0 | 1.98× faster |
| isfinite | 3 elements | 246.8 | 124.7 | 1.98× faster |
| right shift | 3 elements | 235.0 | 118.7 | 1.98× faster |
| logical or | 1,024 elements | 732.0 | 369.4 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 282.3 | 141.9 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 231.9 | 116.5 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,688.5 | 1,852.6 | 1.99× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,207.0 | 604.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.0 | 704.5 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,409.0 | 705.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,011.0 | 1,006.0 | 2.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,615.0 | 1,308.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,615.0 | 1,308.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,615.0 | 1,308.0 | 2.00× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,065.0 | 5,533.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,911.0 | 955.5 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,811.0 | 905.5 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,212.0 | 1,106.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.0 | 704.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,408.0 | 704.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,408.0 | 704.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,408.0 | 704.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.0 | 704.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,610.0 | 805.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,408.0 | 704.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,816.0 | 1,408.0 | 2.00× faster |
| Output reuse: floor | 512 × 3, float64 | 502.4 | 251.2 | 2.00× faster |
| Output reuse: negative | 512 × 3, float64 | 522.5 | 261.2 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,817.0 | 1,408.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,615.0 | 1,307.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,515.0 | 1,257.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,415.0 | 1,207.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,213.0 | 1,106.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,811.0 | 905.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,409.0 | 704.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,207.0 | 603.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,207.0 | 603.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,207.0 | 603.0 | 2.00× faster |
| column stack | 1,024 elements | 1,700.2 | 848.6 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 284.1 | 141.6 | 2.01× faster |
| hypot | 3 elements | 245.7 | 122.3 | 2.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,505.0 | 4,727.5 | 2.01× faster |
| size | 3 elements | 189.0 | 94.0 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,901.5 | 4,426.0 | 2.01× faster |
| frombuffer | 1,024 elements | 200.6 | 99.6 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,074.8 | 1,029.9 | 2.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 935.5 | 462.7 | 2.02× faster |
| log1p | 1,024 elements | 4,656.2 | 2,302.5 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,872.0 | 1,911.0 | 2.03× faster |
| integer less | 3 elements, int64 | 229.7 | 113.2 | 2.03× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,269.5 | 1,609.5 | 2.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,068.0 | 1,509.0 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,068.0 | 1,509.0 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,068.0 | 1,509.0 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 592.8 | 291.4 | 2.03× faster |
| exp | 1,024 elements | 3,172.2 | 1,557.9 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,665.0 | 1,307.0 | 2.04× faster |
| sin | 3 elements | 214.3 | 105.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,857.0 | 4,828.0 | 2.04× faster |
| integer operator.power | 3 elements, int64 | 251.2 | 122.8 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,449.0 | 4,124.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,449.0 | 4,124.0 | 2.05× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 8,248.5 | 2.05× faster |
| integer operator.add | 3 elements, int64 | 255.5 | 124.7 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,932.0 | 6,790.0 | 2.05× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,961.5 | 955.5 | 2.05× faster |
| arccos | 3 elements | 209.9 | 102.2 | 2.05× faster |
| integer true divide | 1,024 elements, int64 | 1,147.4 | 557.6 | 2.06× faster |
| integer divide | 1,024 elements, int64 | 1,148.9 | 557.8 | 2.06× faster |
| expm1 | 1,024 elements | 3,615.6 | 1,754.5 | 2.06× faster |
| empty like | 1,024 elements | 205.1 | 99.5 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,320.0 | 1,610.0 | 2.06× faster |
| Arguments: tobytes order | 8 × 3, float64 | 331.5 | 160.7 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,437.0 | 3,118.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,437.0 | 3,118.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,219.0 | 1,559.0 | 2.06× faster |
| tan | 3 elements | 219.6 | 106.3 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,118.0 | 1,509.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,118.0 | 1,509.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,118.0 | 1,509.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,118.0 | 1,508.5 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,118.0 | 1,508.5 | 2.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,814.0 | 5,231.0 | 2.07× faster |
| logical not | 1,024 elements | 661.1 | 319.7 | 2.07× faster |
| bitwise or | 3 elements | 233.9 | 113.1 | 2.07× faster |
| copysign | 3 elements | 238.0 | 115.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,817.0 | 1,358.0 | 2.07× faster |
| integer less equal | 3 elements, int64 | 233.0 | 112.3 | 2.07× faster |
| random.uniform | 1,024 elements | 5,026.0 | 2,421.6 | 2.08× faster |
| integer remainder | 3 elements, int64 | 231.3 | 111.4 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,716.0 | 1,308.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,716.0 | 1,308.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,716.0 | 1,308.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,716.0 | 1,308.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,716.0 | 1,308.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,715.0 | 1,307.5 | 2.08× faster |
| integer operator.negative | 1,024 elements, int64 | 380.5 | 183.2 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,716.0 | 1,307.5 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,716.0 | 1,307.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,716.0 | 1,307.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,716.0 | 1,307.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,716.0 | 1,307.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,716.0 | 1,307.0 | 2.08× faster |
| ceil | 1,024 elements | 371.8 | 178.7 | 2.08× faster |
| right shift | 1,024 elements | 526.3 | 252.9 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,616.0 | 1,257.0 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 249.8 | 120.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,514.0 | 1,207.0 | 2.08× faster |
| sign | 1,024 elements | 698.4 | 335.2 | 2.08× faster |
| floor | 1,024 elements | 373.8 | 179.3 | 2.08× faster |
| integer equal | 3 elements, int64 | 226.2 | 108.5 | 2.08× faster |
| bitwise and | 3 elements | 243.8 | 116.8 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,313.0 | 1,106.0 | 2.09× faster |
| 3D vector component-wise division | pre-existing rows | 249.1 | 119.1 | 2.09× faster |
| left shift | 3 elements | 244.0 | 116.6 | 2.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,907.5 | 4,727.0 | 2.10× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,112.0 | 1,006.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,112.0 | 1,006.0 | 2.10× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 633.0 | 301.5 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,225.0 | 2,012.0 | 2.10× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,112.5 | 1,006.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,112.5 | 1,006.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,337.0 | 3,017.0 | 2.10× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,112.0 | 1,005.5 | 2.10× faster |
| size | 1,024 elements | 198.6 | 94.5 | 2.10× faster |
| integer operator.subtract | 3 elements, int64 | 256.2 | 121.8 | 2.10× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,409.0 | 8,751.5 | 2.10× faster |
| integer positive | 3 elements, int64 | 205.4 | 97.6 | 2.10× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,011.5 | 955.5 | 2.11× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,012.0 | 955.5 | 2.11× faster |
| where(condition): 1d | 512 elements | 1,081.4 | 513.1 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,911.0 | 906.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,911.0 | 905.5 | 2.11× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 955.6 | 452.7 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,911.0 | 905.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,911.0 | 905.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,911.0 | 905.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,911.0 | 905.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,911.5 | 905.0 | 2.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,766.0 | 1,308.0 | 2.11× faster |
| Arguments: take clip | 512 × 3, float64 | 1,893.9 | 894.3 | 2.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,811.0 | 855.0 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,420.0 | 1,610.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,710.0 | 805.0 | 2.12× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,420.0 | 1,609.5 | 2.12× faster |
| integer greater | 3 elements, int64 | 234.6 | 110.4 | 2.12× faster |
| integer not equal | 3 elements, int64 | 232.5 | 109.4 | 2.13× faster |
| integer greater equal | 3 elements, int64 | 235.1 | 110.6 | 2.13× faster |
| cos | 3 elements | 220.8 | 103.7 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,219.0 | 1,509.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,219.0 | 1,509.0 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,219.0 | 1,509.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,364.0 | 1,107.0 | 2.14× faster |
| Output reuse: equal | 512 × 3, float64 | 633.0 | 296.4 | 2.14× faster |
| operator.floordiv | 3 elements | 244.7 | 114.5 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,561.0 | 4,929.0 | 2.14× faster |
| Output reuse: vecdot | 8 × 3, float64 | 602.9 | 281.3 | 2.14× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 668.2 | 311.5 | 2.15× faster |
| greater | 3 elements | 236.9 | 110.3 | 2.15× faster |
| copysign | 1,024 elements | 686.1 | 319.1 | 2.15× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,579.2 | 734.3 | 2.15× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,426.8 | 663.2 | 2.15× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 929.4 | 432.0 | 2.15× faster |
| positive | 3 elements | 215.9 | 100.3 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,816.0 | 1,308.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,816.0 | 1,307.5 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,816.0 | 1,307.0 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,470.5 | 1,610.0 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,124.0 | 1,911.0 | 2.16× faster |
| not equal | 3 elements | 237.6 | 110.1 | 2.16× faster |
| equal | 3 elements | 237.2 | 109.9 | 2.16× faster |
| less equal | 3 elements | 239.5 | 110.9 | 2.16× faster |
| left shift | 1,024 elements | 504.2 | 233.1 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,969.0 | 5,532.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,615.5 | 1,208.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,308.0 | 604.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,308.0 | 604.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,308.0 | 604.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,615.0 | 1,207.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,615.0 | 1,207.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,615.0 | 1,207.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,461.0 | 4,828.0 | 2.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,961.5 | 905.0 | 2.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,961.5 | 905.0 | 2.17× faster |
| greater equal | 3 elements | 238.5 | 110.0 | 2.17× faster |
| invert | 3 elements | 211.7 | 97.6 | 2.17× faster |
| integer power | 3 elements, int64 | 240.2 | 110.7 | 2.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,261.0 | 4,728.0 | 2.17× faster |
| Output reuse: greater equal | 512 × 3, float64 | 632.9 | 291.4 | 2.17× faster |
| Output reuse: less | 512 × 3, float64 | 633.0 | 291.4 | 2.17× faster |
| Output reuse: less equal | 512 × 3, float64 | 633.0 | 291.4 | 2.17× faster |
| shape | 3 elements | 157.3 | 72.4 | 2.17× faster |
| sign | 3 elements | 220.9 | 101.6 | 2.17× faster |
| Output reuse: fmax | 512 × 3, float64 | 874.1 | 401.9 | 2.17× faster |
| Output reuse: tan | 512 × 3, float64 | 5,867.7 | 2,697.7 | 2.18× faster |
| less | 3 elements | 239.5 | 110.1 | 2.18× faster |
| operator.right shift | 1,024 elements | 536.8 | 246.7 | 2.18× faster |
| Output reuse: clip | 512 × 3, float64 | 1,858.8 | 854.1 | 2.18× faster |
| minimum | 3 elements | 236.6 | 108.6 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,068.0 | 1,408.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,068.0 | 1,408.0 | 2.18× faster |
| integer mod | 3 elements, int64 | 239.8 | 110.0 | 2.18× faster |
| operator.left shift | 1,024 elements | 504.7 | 231.3 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,763.0 | 4,928.5 | 2.18× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 417.0 | 190.9 | 2.18× faster |
| tan | 1,024 elements | 4,389.8 | 2,008.8 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,520.0 | 1,609.0 | 2.19× faster |
| operator.left shift | 3 elements | 253.5 | 115.8 | 2.19× faster |
| bitwise invert | 3 elements | 208.7 | 95.3 | 2.19× faster |
| bitwise not | 3 elements | 208.8 | 95.3 | 2.19× faster |
| integer pow | 3 elements, int64 | 239.2 | 109.1 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,420.0 | 1,559.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,053.0 | 4,124.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,319.0 | 1,509.0 | 2.20× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,319.0 | 1,509.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,319.0 | 1,509.0 | 2.20× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 884.1 | 401.9 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,213.0 | 1,006.0 | 2.20× faster |
| Output reuse: fmin | 512 × 3, float64 | 884.2 | 401.9 | 2.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,213.0 | 1,005.5 | 2.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,213.0 | 1,005.5 | 2.20× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,213.0 | 1,005.0 | 2.20× faster |
| isscalar | 1,024 elements | 534.7 | 242.5 | 2.20× faster |
| integer minimum | 3 elements, int64 | 235.9 | 106.8 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,224.5 | 1,911.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,118.0 | 1,409.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,118.0 | 1,408.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,118.0 | 1,408.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 21,807.6 | 9,824.9 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,011.0 | 906.0 | 2.22× faster |
| integer negative | 3 elements, int64 | 212.9 | 95.9 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,011.5 | 906.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,012.0 | 906.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,012.0 | 906.0 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 401.9 | 180.9 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,011.0 | 905.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,011.0 | 905.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,011.5 | 905.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,011.9 | 905.0 | 2.22× faster |
| integer maximum | 3 elements, int64 | 237.2 | 106.6 | 2.23× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,241.1 | 557.7 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,756.5 | 4,375.5 | 2.23× faster |
| logical not | 3 elements | 224.1 | 100.5 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,308.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,917.0 | 1,308.0 | 2.23× faster |
| integer absolute | 3 elements, int64 | 208.3 | 93.3 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,369.5 | 1,509.0 | 2.23× faster |
| operator.xor | 3 elements | 251.5 | 112.6 | 2.23× faster |
| Output reuse: power | 8 × 3, float64 | 527.5 | 236.1 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 259.4 | 116.1 | 2.23× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,911.0 | 855.0 | 2.24× faster |
| integer abs | 3 elements, int64 | 208.8 | 93.3 | 2.24× faster |
| Output reuse: floor divide | 8 × 3, float64 | 562.6 | 251.2 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 427.3 | 190.6 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,165.0 | 4,979.0 | 2.24× faster |
| unravel index | 3 elements | 479.0 | 213.1 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,715.0 | 1,207.0 | 2.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,715.0 | 1,207.0 | 2.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,337.0 | 2,817.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,811.0 | 805.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,863.0 | 4,828.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,716.0 | 1,207.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,716.0 | 1,207.0 | 2.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,168.5 | 1,408.0 | 2.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,263.0 | 1,005.5 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,811.0 | 804.0 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,661.5 | 4,727.0 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 253.4 | 112.3 | 2.26× faster |
| integer operator.bitwise or | 3 elements, int64 | 259.8 | 115.1 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,420.0 | 1,509.0 | 2.27× faster |
| Output reuse: isfinite | 8 × 3, float64 | 341.6 | 150.7 | 2.27× faster |
| Output reuse: fabs | 8 × 3, float64 | 341.6 | 150.7 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,515.0 | 1,106.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,515.0 | 1,106.0 | 2.27× faster |
| Output reuse: fmin | 8 × 3, float64 | 412.0 | 180.9 | 2.28× faster |
| integer abs | 1,024 elements, int64 | 422.8 | 185.5 | 2.28× faster |
| result type | 1,024 elements | 157.1 | 68.9 | 2.28× faster |
| sqrt | 3 elements | 210.4 | 92.2 | 2.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,219.0 | 1,408.5 | 2.29× faster |
| Output reuse: exp | 512 × 3, float64 | 4,662.0 | 2,039.7 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 401.9 | 175.8 | 2.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,219.0 | 1,408.0 | 2.29× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,269.4 | 3,175.1 | 2.29× faster |
| operator.right shift | 3 elements | 254.4 | 111.0 | 2.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,118.0 | 1,358.0 | 2.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,118.0 | 1,358.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,313.0 | 1,006.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,313.0 | 1,006.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,313.0 | 1,006.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,313.0 | 1,006.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,313.0 | 1,006.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,314.0 | 1,006.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,314.0 | 1,006.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,314.0 | 1,006.0 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 430.7 | 187.2 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,313.0 | 1,005.0 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 249.1 | 108.1 | 2.30× faster |
| Output reuse: copysign | 8 × 3, float64 | 417.0 | 180.9 | 2.31× faster |
| Arguments: take clip | 8 × 3, float64 | 718.5 | 311.4 | 2.31× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,018.0 | 1,308.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,018.0 | 1,308.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,018.0 | 1,308.0 | 2.31× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,112.5 | 915.4 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,018.0 | 1,307.5 | 2.31× faster |
| integer operator.equal | 3 elements, int64 | 256.3 | 111.0 | 2.31× faster |
| integer operator.less | 3 elements, int64 | 255.2 | 110.5 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,721.0 | 1,610.0 | 2.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,722.0 | 1,609.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,722.0 | 1,609.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,213.0 | 955.5 | 2.32× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,213.0 | 955.0 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,565.0 | 1,106.0 | 2.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,834.0 | 2,515.0 | 2.32× faster |
| vstack | 1,024 elements | 1,645.9 | 708.8 | 2.32× faster |
| integer operator.not equal | 3 elements, int64 | 257.2 | 110.6 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 258.2 | 110.9 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,408.0 | 604.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,521.0 | 1,509.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,520.0 | 1,508.5 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,112.0 | 905.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,817.0 | 1,207.0 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,817.0 | 1,207.0 | 2.33× faster |
| result type | 3 elements | 157.2 | 67.3 | 2.34× faster |
| column stack | 3 elements | 1,174.4 | 502.7 | 2.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,669.9 | 714.2 | 2.34× faster |
| maximum | 3 elements | 248.2 | 106.1 | 2.34× faster |
| 2D vector absolute value | pre-existing rows | 209.4 | 89.4 | 2.34× faster |
| absolute | 3 elements | 207.6 | 88.6 | 2.34× faster |
| integer operator.less equal | 3 elements, int64 | 258.7 | 110.4 | 2.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,135.0 | 2,616.0 | 2.35× faster |
| negative | 3 elements | 218.2 | 93.0 | 2.35× faster |
| abs | 3 elements | 212.2 | 90.4 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,068.0 | 1,307.0 | 2.35× faster |
| integer operator.positive | 3 elements, int64 | 229.2 | 97.6 | 2.35× faster |
| 2D vector unary plus | pre-existing rows | 226.5 | 96.4 | 2.35× faster |
| arange | 3 elements | 252.9 | 107.6 | 2.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 401.9 | 170.8 | 2.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,023.0 | 1,709.5 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,662.0 | 4,526.0 | 2.36× faster |
| arccos | 1,024 elements | 4,161.8 | 1,763.0 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 213.3 | 90.3 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,615.0 | 1,107.0 | 2.36× faster |
| divmod | 1,024 elements | 4,818.2 | 2,038.9 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,615.0 | 1,106.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,801.0 | 3,722.0 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,616.0 | 1,106.0 | 2.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,616.0 | 1,106.0 | 2.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,616.0 | 1,106.0 | 2.37× faster |
| log | 1,024 elements | 3,377.3 | 1,427.2 | 2.37× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 452.2 | 190.9 | 2.37× faster |
| Output reuse: remainder | 8 × 3, float64 | 547.6 | 231.1 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,437.0 | 2,716.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,911.0 | 805.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,911.0 | 805.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,911.0 | 805.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,911.0 | 805.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,911.0 | 805.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,911.0 | 805.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,911.0 | 805.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,911.0 | 805.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,911.0 | 805.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,911.5 | 805.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,600.0 | 3,621.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,911.0 | 804.5 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,911.0 | 804.5 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,911.5 | 804.5 | 2.38× faster |
| 3D vector unary plus | pre-existing rows | 229.1 | 96.4 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,911.0 | 804.0 | 2.38× faster |
| Output reuse: multiply | 8 × 3, float64 | 406.9 | 170.8 | 2.38× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,531.1 | 2,321.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,118.0 | 1,308.0 | 2.38× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,355.0 | 3,923.0 | 2.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,118.0 | 1,307.5 | 2.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,236.0 | 2,615.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,118.0 | 1,307.5 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,118.0 | 1,307.0 | 2.39× faster |
| bitwise invert | 1,024 elements | 424.5 | 177.8 | 2.39× faster |
| integer operator.invert | 3 elements, int64 | 227.3 | 95.2 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,325.5 | 1,810.5 | 2.39× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,163.0 | 905.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,326.0 | 1,810.0 | 2.39× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 985.8 | 412.4 | 2.39× faster |
| bitwise not | 1,024 elements | 426.4 | 177.9 | 2.40× faster |
| integer operator.negative | 3 elements, int64 | 229.0 | 95.5 | 2.40× faster |
| Output reuse: invert | 512 × 3, int64 | 602.8 | 251.2 | 2.40× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,864.0 | 4,527.0 | 2.40× faster |
| integer operator.multiply | 3 elements, int64 | 281.5 | 117.3 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,259.0 | 4,274.5 | 2.40× faster |
| floor | 3 elements | 212.7 | 88.6 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,414.0 | 1,005.5 | 2.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,018.0 | 1,257.0 | 2.40× faster |
| invert | 1,024 elements | 435.8 | 181.5 | 2.40× faster |
| ceil | 3 elements | 213.1 | 88.6 | 2.41× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 259.9 | 108.0 | 2.41× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,487.0 | 617.9 | 2.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,538.0 | 2,716.0 | 2.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,935.0 | 2,464.0 | 2.41× faster |
| integer operator.positive | 1,024 elements, int64 | 439.4 | 182.4 | 2.41× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,313.0 | 956.0 | 2.42× faster |
| integer operator.absolute | 1,024 elements, int64 | 438.7 | 181.3 | 2.42× faster |
| nonzero | 3 elements | 406.0 | 167.7 | 2.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,314.0 | 955.5 | 2.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,314.0 | 955.5 | 2.42× faster |
| Array method: max | 3 elements | 339.8 | 140.3 | 2.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,313.0 | 955.0 | 2.42× faster |
| reshape | 1,024 elements | 532.9 | 219.7 | 2.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,419.0 | 1,408.0 | 2.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,565.0 | 1,056.0 | 2.43× faster |
| Output reuse: power | 512 × 3, float64 | 9,982.3 | 4,109.4 | 2.43× faster |
| transpose | 1 × 3 | 288.6 | 118.6 | 2.43× faster |
| Array method: min | 3 elements | 335.9 | 138.0 | 2.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,961.0 | 805.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,961.5 | 805.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,961.5 | 805.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,961.5 | 805.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,213.0 | 905.5 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,213.0 | 905.5 | 2.44× faster |
| integer operator.absolute | 3 elements, int64 | 228.6 | 93.5 | 2.44× faster |
| hypot | 1,024 elements | 3,914.1 | 1,600.9 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,213.0 | 905.0 | 2.45× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,213.0 | 905.0 | 2.45× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,213.0 | 905.0 | 2.45× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,213.0 | 905.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,606.0 | 3,923.0 | 2.45× faster |
| isscalar | 3 elements | 532.2 | 217.1 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,716.0 | 1,107.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,716.0 | 1,106.5 | 2.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,715.5 | 1,106.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,716.0 | 1,106.0 | 2.46× faster |
| integer operator.invert | 1,024 elements, int64 | 437.5 | 178.1 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,967.0 | 1,207.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,218.0 | 1,308.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,219.0 | 1,308.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,219.0 | 1,308.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,218.0 | 1,307.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,219.0 | 1,307.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,219.0 | 1,307.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,219.0 | 1,307.0 | 2.46× faster |
| log2 | 1,024 elements | 3,445.2 | 1,398.6 | 2.46× faster |
| round.decimals | 3 elements | 1,531.4 | 621.3 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,470.5 | 1,408.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,722.0 | 1,509.0 | 2.47× faster |
| bool | scalar 1,024 | 183.2 | 74.2 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,224.0 | 1,710.0 | 2.47× faster |
| Output reuse: subtract | 8 × 3, float64 | 422.0 | 170.8 | 2.47× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,096.4 | 442.6 | 2.48× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,634.6 | 658.8 | 2.48× faster |
| Arguments: reshape copy | 8 × 3, float64 | 723.4 | 291.4 | 2.48× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,628.0 | 1,861.0 | 2.49× faster |
| diag | 32 elements | 939.9 | 377.6 | 2.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,263.0 | 906.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,263.0 | 906.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,011.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,011.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,011.0 | 805.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,766.0 | 1,107.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,011.5 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,011.5 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,011.5 | 805.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,011.5 | 805.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,514.0 | 1,006.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,263.0 | 905.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,012.0 | 805.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,514.5 | 1,006.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,520.0 | 1,408.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,515.0 | 1,006.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,515.0 | 1,006.0 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,018.0 | 1,207.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,012.0 | 804.5 | 2.50× faster |
| around.decimals | 3 elements | 1,508.5 | 601.4 | 2.51× faster |
| Array method: prod | 3 elements | 432.6 | 172.3 | 2.51× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,413.5 | 955.5 | 2.53× faster |
| Output reuse: fmax | 8 × 3, float64 | 482.3 | 190.9 | 2.53× faster |
| squeeze | 1 × 3 | 199.6 | 78.9 | 2.53× faster |
| Output reuse: equal | 8 × 3, float64 | 406.9 | 160.8 | 2.53× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,861.0 | 734.4 | 2.53× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,963.5 | 4,325.0 | 2.53× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,781.0 | 5,432.0 | 2.54× faster |
| Arguments: tobytes order | 512 × 3, float64 | 854.0 | 336.6 | 2.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,958.0 | 3,923.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,319.0 | 1,307.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,114.0 | 4,375.0 | 2.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,271.0 | 4,828.0 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,068.0 | 1,207.0 | 2.54× faster |
| reshape | 3 elements | 508.2 | 199.6 | 2.55× faster |
| 3D vector negation | pre-existing rows | 228.9 | 89.9 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,816.5 | 1,106.0 | 2.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,695.0 | 3,018.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,313.0 | 906.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,314.0 | 906.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,313.0 | 905.5 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,313.0 | 905.5 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,313.0 | 905.5 | 2.55× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,314.0 | 905.5 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,314.0 | 905.5 | 2.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,313.0 | 905.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,313.0 | 905.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,313.0 | 905.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,313.0 | 905.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,313.5 | 905.0 | 2.56× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,953.9 | 1,155.5 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,314.0 | 905.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,314.0 | 905.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,377.5 | 5,231.0 | 2.56× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,056.2 | 412.4 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,062.0 | 805.0 | 2.56× faster |
| Output reuse: not equal | 8 × 3, float64 | 411.9 | 160.8 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 411.9 | 160.8 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 411.9 | 160.7 | 2.56× faster |
| Output reuse: greater | 8 × 3, float64 | 412.0 | 160.7 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,868.5 | 4,627.0 | 2.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,621.0 | 1,408.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,621.0 | 1,408.0 | 2.57× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,611.5 | 4,123.0 | 2.57× faster |
| 2D vector negation | pre-existing rows | 230.3 | 89.4 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,118.0 | 1,207.0 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,118.0 | 1,207.0 | 2.58× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,118.0 | 1,207.0 | 2.58× faster |
| vstack | 3 elements | 1,284.5 | 497.2 | 2.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,237.0 | 2,414.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,119.0 | 1,207.0 | 2.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,118.0 | 1,206.5 | 2.58× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,662.0 | 4,124.0 | 2.59× faster |
| unravel index | 1,024 elements | 1,779.4 | 687.6 | 2.59× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,650.4 | 4,109.4 | 2.59× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,964.0 | 4,224.5 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,964.0 | 4,224.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,327.0 | 5,129.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,923.0 | 1,509.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,076.0 | 5,029.0 | 2.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,961.6 | 754.4 | 2.60× faster |
| diag | 3 elements | 744.4 | 286.1 | 2.60× faster |
| intp | scalar 3 | 185.7 | 71.2 | 2.61× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,364.0 | 906.0 | 2.61× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,155.5 | 442.1 | 2.61× faster |
| cos | 1,024 elements | 4,071.4 | 1,557.2 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,420.0 | 1,307.5 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,420.0 | 1,307.5 | 2.62× faster |
| Arguments: take wrap | 8 × 3, float64 | 788.7 | 301.4 | 2.62× faster |
| stack | 1,024 elements | 1,592.4 | 608.5 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,112.0 | 805.0 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,112.0 | 805.0 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,112.5 | 805.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,112.5 | 805.0 | 2.62× faster |
| in-place floor divide | 1,024 elements | 2,110.0 | 804.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,113.0 | 805.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,571.0 | 1,358.0 | 2.63× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,085.1 | 412.0 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,833.0 | 2,213.0 | 2.64× faster |
| int64 | scalar 3 | 190.7 | 72.2 | 2.64× faster |
| eye | 2 × 2 | 715.9 | 271.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,721.0 | 1,408.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,913.0 | 4,124.0 | 2.65× faster |
| eye | 32 × 32 | 966.2 | 364.0 | 2.65× faster |
| sin out | 512 elements | 1,951.4 | 734.3 | 2.66× faster |
| array equiv | 1,024 elements | 1,167.8 | 439.4 | 2.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,884.0 | 2,213.0 | 2.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,414.0 | 906.0 | 2.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,632.0 | 2,112.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,219.0 | 1,207.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,219.0 | 1,207.0 | 2.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,414.0 | 905.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,414.0 | 905.0 | 2.67× faster |
| transpose | 16 × 64 | 315.2 | 118.1 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,762.5 | 4,024.0 | 2.67× faster |
| trunc | 1,024 elements | 496.2 | 185.5 | 2.67× faster |
| repeat | 1,024 elements | 1,796.7 | 671.1 | 2.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,772.0 | 1,408.0 | 2.68× faster |
| Output reuse: hypot | 8 × 3, float64 | 552.6 | 206.0 | 2.68× faster |
| Output reuse: cos | 512 × 3, float64 | 5,566.3 | 2,074.8 | 2.68× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,401.4 | 894.2 | 2.69× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,162.5 | 805.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,221.4 | 6,410.3 | 2.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,325.0 | 1,609.0 | 2.69× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,567.4 | 582.8 | 2.69× faster |
| Output reuse: round | 8 × 3, float64 | 783.7 | 291.4 | 2.69× faster |
| arctan2 | 1,024 elements | 7,973.5 | 2,964.4 | 2.69× faster |
| array equal | 1,024 elements | 942.6 | 350.4 | 2.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,520.5 | 1,308.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,236.0 | 2,313.5 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,236.0 | 2,313.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,716.0 | 1,006.0 | 2.70× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,547.3 | 572.7 | 2.70× faster |
| Output reuse: minimum | 8 × 3, float64 | 462.2 | 170.8 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,911.0 | 704.5 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,911.5 | 704.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,911.0 | 704.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,822.0 | 1,408.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,822.0 | 1,408.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,911.0 | 704.0 | 2.71× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 874.1 | 321.5 | 2.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,464.0 | 905.5 | 2.72× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,698.0 | 6,136.0 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,017.0 | 1,107.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,018.0 | 1,106.5 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,017.0 | 1,106.0 | 2.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,588.0 | 2,414.5 | 2.73× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,646.1 | 2,798.2 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,031.5 | 5,130.0 | 2.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,212.0 | 805.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,212.0 | 805.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,213.0 | 805.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,213.0 | 805.0 | 2.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,213.0 | 805.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,213.0 | 805.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,766.0 | 1,006.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,766.0 | 1,006.0 | 2.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,957.0 | 3,621.0 | 2.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,213.0 | 804.5 | 2.75× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,800.6 | 653.8 | 2.75× faster |
| sin | 1,024 elements | 3,986.2 | 1,445.6 | 2.76× faster |
| divmod | 3 elements | 520.0 | 188.3 | 2.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,728.0 | 1,710.0 | 2.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,538.0 | 2,364.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,620.5 | 1,308.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,621.0 | 1,308.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,621.0 | 1,308.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,621.0 | 1,308.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,621.0 | 1,308.0 | 2.77× faster |
| Output reuse: positive | 512 × 3, float64 | 723.4 | 261.3 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,621.0 | 1,307.5 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,621.0 | 1,307.1 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,621.0 | 1,307.0 | 2.77× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,490.7 | 2,341.1 | 2.77× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,667.4 | 1,321.2 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,029.0 | 1,810.5 | 2.78× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,145.5 | 412.0 | 2.78× faster |
| integer operator.power | 1,024 elements, int64 | 1,283.7 | 461.2 | 2.78× faster |
| full | 1,024 elements | 673.1 | 241.8 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,922.5 | 1,408.0 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,923.0 | 1,408.0 | 2.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,923.0 | 1,408.0 | 2.79× faster |
| Arguments: unique equal nan | 512 elements | 6,495.8 | 2,331.0 | 2.79× faster |
| searchsorted | 1,024 elements | 8,769.5 | 3,143.1 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,816.0 | 1,006.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,816.0 | 1,006.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,816.0 | 1,006.0 | 2.80× faster |
| sinh | 1,024 elements | 6,110.6 | 2,179.8 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,488.0 | 2,313.0 | 2.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,935.0 | 2,112.0 | 2.81× faster |
| normalize | 1,024 elements | 1,658.9 | 590.2 | 2.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,263.0 | 805.0 | 2.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,263.0 | 805.0 | 2.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,263.0 | 805.0 | 2.81× faster |
| Array method: astype | 1,024 elements | 696.8 | 247.4 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,118.0 | 1,107.0 | 2.82× faster |
| arange | 1,024 elements | 536.8 | 190.2 | 2.82× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,710.0 | 604.0 | 2.83× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,732.9 | 964.6 | 2.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,283.5 | 804.8 | 2.84× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,142.7 | 754.4 | 2.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 542.6 | 190.9 | 2.84× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,432.0 | 1,911.0 | 2.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,721.0 | 1,308.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,722.0 | 1,308.0 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,722.0 | 1,308.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,722.0 | 1,307.0 | 2.85× faster |
| shape | 1,024 elements | 183.5 | 64.3 | 2.85× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,023.0 | 1,408.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,012.0 | 704.0 | 2.86× faster |
| integer pow | 1,024 elements, int64 | 1,271.6 | 444.6 | 2.86× faster |
| trace | 32 × 32 | 724.9 | 252.8 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,313.0 | 805.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,313.0 | 805.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,313.0 | 805.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,313.0 | 805.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,313.0 | 805.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,313.5 | 805.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,314.0 | 805.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,314.0 | 805.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,314.0 | 805.0 | 2.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,940.0 | 2,414.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,314.0 | 804.5 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,313.5 | 804.0 | 2.88× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,085.1 | 376.8 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,929.0 | 1,710.0 | 2.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 783.7 | 271.3 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,532.0 | 1,911.0 | 2.89× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,607.1 | 1,245.9 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,834.0 | 2,011.5 | 2.90× faster |
| full like | 1,024 elements | 770.7 | 265.4 | 2.90× faster |
| Output reuse: log | 512 × 3, float64 | 5,295.0 | 1,818.6 | 2.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,520.5 | 1,207.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,521.0 | 1,207.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,521.0 | 1,207.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,521.0 | 1,207.0 | 2.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,342.0 | 2,514.0 | 2.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,342.0 | 2,514.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,822.0 | 1,307.0 | 2.92× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,335.2 | 1,818.6 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,364.0 | 805.0 | 2.94× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,599.4 | 543.2 | 2.94× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.1 | 723.4 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,632.0 | 1,911.0 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,567.0 | 3,923.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,377.0 | 4,526.1 | 2.96× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,571.0 | 1,207.0 | 2.96× faster |
| where(condition): 2d | 512 × 2 | 4,144.4 | 1,398.3 | 2.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 13,731.0 | 4,627.5 | 2.97× faster |
| frombuffer.offset | 1,024 elements | 383.4 | 128.9 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,716.0 | 906.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,319.0 | 1,107.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,414.0 | 805.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,414.0 | 805.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,414.0 | 805.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,017.0 | 1,006.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,035.0 | 2,012.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,828.0 | 1,609.5 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,224.0 | 1,408.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,733.0 | 1,911.0 | 3.00× faster |
| ones | 1,024 elements | 717.0 | 239.0 | 3.00× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,145.4 | 381.8 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,579.0 | 4,526.1 | 3.00× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,145.5 | 381.8 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,923.0 | 1,307.5 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,277.0 | 4,425.0 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 482.2 | 160.7 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,225.0 | 1,408.0 | 3.00× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,116.6 | 372.1 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,113.0 | 704.0 | 3.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 375.9 | 125.2 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,414.0 | 804.0 | 3.00× faster |
| count nonzero | 3 elements | 224.4 | 74.6 | 3.01× faster |
| random.randint | 1,024 elements | 8,350.7 | 2,764.7 | 3.02× faster |
| intp | scalar 1,024 | 216.6 | 71.7 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,773.5 | 4,224.5 | 3.02× faster |
| Array protocol: iter | 3 int64 elements | 426.0 | 140.8 | 3.03× faster |
| isneginf | 1,024 elements | 1,101.0 | 363.0 | 3.03× faster |
| Array method: sum | 1,024 elements | 498.5 | 164.3 | 3.03× faster |
| int64 | scalar 1,024 | 214.6 | 70.7 | 3.04× faster |
| Output reuse: right shift | 512 × 3, int64 | 823.8 | 271.3 | 3.04× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 7,041.5 | 2,314.0 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,369.0 | 1,107.0 | 3.04× faster |
| Output reuse: stack | 8 × 3, float64 | 1,652.8 | 542.6 | 3.05× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,369.3 | 3,074.5 | 3.05× faster |
| trace | 1 × 3 | 730.4 | 239.3 | 3.05× faster |
| positive | 1,024 elements | 585.2 | 191.3 | 3.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,627.0 | 1,509.0 | 3.07× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.6 | 583.4 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,325.0 | 1,408.0 | 3.07× faster |
| bool | scalar 3 | 189.7 | 61.7 | 3.07× faster |
| matmul | 3 elements | 421.5 | 136.9 | 3.08× faster |
| sort | 3 elements, non-monotonic | 529.2 | 171.8 | 3.08× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,735.2 | 563.3 | 3.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,721.5 | 1,207.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,722.0 | 1,207.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,722.0 | 1,207.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,420.0 | 1,107.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,420.0 | 1,107.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,420.0 | 1,106.0 | 3.09× faster |
| Output reuse: clip | 8 × 3, float64 | 1,336.3 | 432.1 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,269.0 | 1,056.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,538.0 | 2,112.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,118.0 | 1,006.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,118.0 | 1,006.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,118.0 | 1,006.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,118.0 | 1,006.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,119.0 | 1,006.0 | 3.10× faster |
| flatnonzero | 3 elements | 714.5 | 230.4 | 3.10× faster |
| array equiv | 3 elements | 1,011.0 | 324.8 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,817.0 | 905.0 | 3.11× faster |
| vecdot | 3 elements | 344.0 | 110.5 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,405.5 | 3,018.0 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,437.0 | 2,062.0 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,515.0 | 805.0 | 3.12× faster |
| Output reuse: logical not | 512 × 3, float64 | 974.6 | 311.5 | 3.13× faster |
| where | 3 elements | 402.8 | 128.7 | 3.13× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,470.0 | 1,106.0 | 3.14× faster |
| in-place mod | 1,024 elements | 2,210.0 | 704.0 | 3.14× faster |
| Array method: any | 3 elements | 721.4 | 229.5 | 3.14× faster |
| array equal | 3 elements | 736.5 | 234.3 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,213.0 | 704.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,213.0 | 704.0 | 3.14× faster |
| fliplr | 1,024 elements | 281.5 | 89.5 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,123.0 | 1,308.0 | 3.15× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,095.2 | 346.6 | 3.16× faster |
| outer | 1,024 elements | 6,192.0 | 1,959.1 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,822.0 | 1,207.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,822.0 | 1,207.0 | 3.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 763.6 | 241.1 | 3.17× faster |
| fliplr | 3 elements | 282.0 | 89.0 | 3.17× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,983.8 | 1,256.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,520.5 | 1,106.5 | 3.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,520.0 | 1,106.0 | 3.18× faster |
| Output reuse: argmax | 8 × 3, float64 | 703.4 | 221.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,520.5 | 1,106.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,218.0 | 1,006.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,218.0 | 1,006.0 | 3.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,657.0 | 3,018.0 | 3.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,871.0 | 583.5 | 3.21× faster |
| Output reuse: sin | 512 × 3, float64 | 5,918.0 | 1,843.7 | 3.21× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,597.5 | 497.3 | 3.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,263.0 | 704.0 | 3.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,721.5 | 1,157.0 | 3.22× faster |
| Output reuse: sum | 512 × 3, float64 | 4,787.6 | 1,487.0 | 3.22× faster |
| nanmin | 1,024 elements, finite/NaN | 1,677.3 | 520.3 | 3.22× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 485.9 | 150.7 | 3.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,225.0 | 1,308.0 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,224.5 | 1,307.0 | 3.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,533.0 | 1,710.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,840.0 | 2,112.0 | 3.24× faster |
| 2D vector addition | indexed row, tuple as right operand | 466.6 | 144.0 | 3.24× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,890.3 | 4,591.8 | 3.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,615.0 | 805.0 | 3.25× faster |
| Output reuse: left shift | 512 × 3, int64 | 849.0 | 261.3 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,922.0 | 1,207.0 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,923.0 | 1,207.0 | 3.25× faster |
| all | 1,024 elements | 1,218.8 | 374.7 | 3.25× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,080.2 | 331.5 | 3.26× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 473.9 | 145.4 | 3.26× faster |
| nanmax | 1,024 elements, finite/NaN | 1,698.7 | 520.8 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 16,696.9 | 5,116.5 | 3.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,621.0 | 1,107.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,621.0 | 1,107.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,621.0 | 1,106.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,621.0 | 1,106.0 | 3.27× faster |
| diff | 3 elements | 1,277.2 | 390.1 | 3.27× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,313.0 | 704.0 | 3.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,313.0 | 704.0 | 3.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,313.5 | 704.0 | 3.29× faster |
| identity | 32 × 32 | 1,277.4 | 388.6 | 3.29× faster |
| broadcast arrays | 1,024 elements | 913.9 | 278.0 | 3.29× faster |
| integer remainder | 1,024 elements, int64 | 1,579.2 | 480.3 | 3.29× faster |
| 2D vector addition | indexed row, tuple as left operand | 486.7 | 147.8 | 3.29× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,943.5 | 4,828.0 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,822.0 | 1,157.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,643.5 | 2,313.0 | 3.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,651.0 | 2,615.0 | 3.31× faster |
| ix  | 1,024 elements | 1,567.8 | 472.1 | 3.32× faster |
| Output reuse: argmin | 8 × 3, float64 | 703.4 | 211.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,017.0 | 905.0 | 3.33× faster |
| random.rand | 3 elements | 375.9 | 112.5 | 3.34× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 486.6 | 145.6 | 3.34× faster |
| cumprod | 1,024 elements | 3,684.0 | 1,101.1 | 3.35× faster |
| Arguments: searchsorted right | 512 elements | 808.8 | 241.1 | 3.35× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 505.4 | 150.6 | 3.36× faster |
| broadcast arrays | 3 elements | 917.0 | 272.5 | 3.37× faster |
| Array method: prod | 1,024 elements | 1,409.5 | 418.7 | 3.37× faster |
| Array method: any | 1,024 elements | 861.8 | 255.4 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,426.0 | 1,308.0 | 3.38× faster |
| Arguments: interp period | 512 elements | 9,329.1 | 2,753.1 | 3.39× faster |
| 3D vector addition | indexed row, tuple as left operand | 510.8 | 150.6 | 3.39× faster |
| argmax | 1,024 elements | 1,016.5 | 299.5 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,419.5 | 1,006.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,420.0 | 1,006.0 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,420.0 | 1,006.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,829.0 | 1,408.0 | 3.43× faster |
| integer mod | 1,024 elements, int64 | 1,532.8 | 446.6 | 3.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,871.1 | 543.2 | 3.44× faster |
| Output reuse: std | 512 × 3, float64 | 14,498.5 | 4,204.9 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,644.0 | 2,213.0 | 3.45× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 489.4 | 141.6 | 3.46× faster |
| 3D vector addition | indexed row, tuple as right operand | 499.8 | 144.5 | 3.46× faster |
| Array method: sum | 3 elements | 347.3 | 100.3 | 3.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,230.0 | 1,509.0 | 3.47× faster |
| ix  | 3 elements | 1,550.1 | 446.5 | 3.47× faster |
| squared distance | 1,024 elements | 1,116.0 | 321.4 | 3.47× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,553.2 | 447.3 | 3.47× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 505.7 | 145.5 | 3.48× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,085.2 | 311.5 | 3.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,684.9 | 482.9 | 3.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 509.3 | 145.9 | 3.49× faster |
| Arguments: fromiter count | 512 Python integers | 7,023.2 | 2,009.5 | 3.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,817.0 | 805.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,520.5 | 1,006.0 | 3.50× faster |
| moveaxis | 16 × 64 | 1,966.7 | 560.5 | 3.51× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,554.2 | 442.6 | 3.51× faster |
| Arguments: index range | 8 × 3, float64 | 1,482.0 | 422.0 | 3.51× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 501.0 | 142.6 | 3.51× faster |
| meshgrid | two 32-element vectors | 7,508.7 | 2,136.3 | 3.51× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,838.7 | 522.5 | 3.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,705.0 | 482.8 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,331.0 | 1,509.0 | 3.53× faster |
| moveaxis | 1 × 3 | 1,982.2 | 560.5 | 3.54× faster |
| ones like | 1,024 elements | 873.7 | 246.8 | 3.54× faster |
| identity | 2 × 2 | 1,043.1 | 294.6 | 3.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,923.0 | 1,106.0 | 3.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,571.0 | 1,006.0 | 3.55× faster |
| matmul | 1,024 elements | 759.3 | 213.9 | 3.55× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 521.7 | 146.6 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 520.1 | 146.0 | 3.56× faster |
| linspace: dtype=int64 | 512 samples | 3,440.3 | 965.7 | 3.56× faster |
| integer operator.matmul | 3 elements, int64 | 437.8 | 122.8 | 3.57× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,185.3 | 612.9 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.7 | 143.1 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,029.0 | 1,409.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,515.0 | 704.0 | 3.57× faster |
| ravel multi index | 3 elements | 602.4 | 168.3 | 3.58× faster |
| linalg.norm | 1,024 elements | 1,040.6 | 290.7 | 3.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,137.5 | 4,225.0 | 3.58× faster |
| mod | 1,024 elements | 4,383.5 | 1,222.6 | 3.59× faster |
| deg2rad | 1,024 elements | 1,045.2 | 291.5 | 3.59× faster |
| diff | 1,024 elements | 1,587.7 | 442.3 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,567.0 | 3,218.0 | 3.59× faster |
| linspace: dtype=float64 | 512 samples | 3,259.2 | 905.3 | 3.60× faster |
| remainder | 1,024 elements | 4,433.7 | 1,225.4 | 3.62× faster |
| full like | 3 elements | 531.4 | 146.8 | 3.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.7 | 145.7 | 3.62× faster |
| radians | 1,024 elements | 1,077.1 | 297.3 | 3.62× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,896.2 | 523.1 | 3.62× faster |
| fromiter | 1,024 elements | 13,228.3 | 3,644.9 | 3.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,470.0 | 955.5 | 3.63× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,794.9 | 4,069.2 | 3.64× faster |
| Arguments: std correction | 512 × 3, float64 | 14,910.4 | 4,089.4 | 3.65× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,450.0 | 2,314.0 | 3.65× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,210.7 | 331.5 | 3.65× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,617.1 | 989.7 | 3.65× faster |
| integer power | 1,024 elements, int64 | 1,485.6 | 406.2 | 3.66× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 416.2 | 113.7 | 3.66× faster |
| where | 1,024 elements | 1,025.5 | 280.1 | 3.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,319.5 | 906.0 | 3.66× faster |
| Arguments: full like shape | 8 × 3, float64 | 884.2 | 241.2 | 3.67× faster |
| stack | 3 elements | 1,248.9 | 340.3 | 3.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,074.0 | 1,107.0 | 3.68× faster |
| 2D vector subtraction | existing row, tuple as left operand | 406.9 | 110.4 | 3.69× faster |
| Arguments: ones like shape | 8 × 3, float64 | 889.2 | 241.2 | 3.69× faster |
| linspace: retstep=True | 512 samples | 2,670.8 | 724.3 | 3.69× faster |
| rollaxis | 1 × 3 | 505.7 | 136.7 | 3.70× faster |
| log10 | 1,024 elements | 4,688.4 | 1,265.9 | 3.70× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 388.5 | 104.4 | 3.72× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,009.8 | 271.3 | 3.72× faster |
| 2D vector subtraction | existing row, tuple as right operand | 406.3 | 109.1 | 3.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,195.4 | 587.8 | 3.73× faster |
| zeros like: dtype=int | 512 elements | 865.1 | 231.4 | 3.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,526.0 | 1,207.0 | 3.75× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,549.2 | 412.5 | 3.76× faster |
| operator.matmul | 3 elements | 372.2 | 99.0 | 3.76× faster |
| 2D vector addition | existing row, tuple as right operand | 406.6 | 108.0 | 3.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,676.8 | 1,507.1 | 3.77× faster |
| nonzero | 1,024 elements | 2,092.2 | 554.8 | 3.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,420.0 | 906.0 | 3.77× faster |
| take | 3 elements | 680.1 | 179.7 | 3.78× faster |
| 2D vector addition | existing row, tuple as left operand | 420.4 | 110.5 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,360.0 | 2,716.0 | 3.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,225.0 | 1,106.5 | 3.82× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 412.0 | 107.6 | 3.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,470.0 | 906.0 | 3.83× faster |
| 3D vector addition | existing row, tuple as left operand | 421.7 | 109.7 | 3.84× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 407.9 | 105.4 | 3.87× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,245.9 | 321.5 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,120.0 | 3,118.0 | 3.89× faster |
| zeros like: dtype=int | 8 elements | 704.1 | 181.1 | 3.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,520.0 | 905.0 | 3.89× faster |
| 3D vector addition | existing row, tuple as right operand | 420.2 | 108.0 | 3.89× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,118.6 | 1,828.6 | 3.89× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,636.0 | 1,949.2 | 3.92× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,011.8 | 513.0 | 3.92× faster |
| unique: return index | 512 elements | 7,423.7 | 1,891.1 | 3.93× faster |
| integer divide | 3 elements, int64 | 504.6 | 128.5 | 3.93× faster |
| 3D vector subtraction | existing row, tuple as right operand | 427.3 | 108.8 | 3.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,532.0 | 1,408.0 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,271.0 | 3,118.0 | 3.94× faster |
| zeros like: dtype=float | 8 elements | 714.2 | 181.0 | 3.95× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,973.0 | 1,006.0 | 3.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,973.0 | 1,006.0 | 3.95× faster |
| Array method: all | 3 elements | 569.5 | 144.1 | 3.95× faster |
| Output reuse: mean | 512 × 3, float64 | 5,928.0 | 1,497.1 | 3.96× faster |
| Output reuse: radians | 512 × 3, float64 | 1,592.5 | 401.9 | 3.96× faster |
| integer true divide | 3 elements, int64 | 507.1 | 127.7 | 3.97× faster |
| flatnonzero | 1,024 elements | 2,403.2 | 604.0 | 3.98× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 422.5 | 106.0 | 3.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 437.5 | 109.5 | 4.00× faster |
| full | 3 elements | 456.0 | 114.1 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,621.0 | 905.5 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,633.0 | 1,408.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,621.0 | 905.0 | 4.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,499.7 | 623.6 | 4.01× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,100.0 | 522.5 | 4.02× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.1 | 110.3 | 4.04× faster |
| Arguments: searchsorted right | 8 elements | 773.7 | 190.9 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 452.8 | 111.6 | 4.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 447.3 | 109.6 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,104.2 | 1,245.9 | 4.10× faster |
| broadcast shapes | 3 elements | 912.4 | 222.7 | 4.10× faster |
| linspace: dtype=bool | 512 samples | 3,505.7 | 855.1 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,124.0 | 1,005.5 | 4.10× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,109.2 | 1,235.9 | 4.13× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,944.8 | 5,047.8 | 4.15× faster |
| zeros like: dtype=bool | 512 elements | 754.4 | 181.1 | 4.17× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 839.0 | 201.0 | 4.17× faster |
| hstack | 1,024 elements | 1,278.9 | 306.3 | 4.18× faster |
| broadcast shapes | 1,024 elements | 878.3 | 209.1 | 4.20× faster |
| broadcast to | 1,024 elements | 1,578.5 | 375.0 | 4.21× faster |
| ptp | 1,024 elements | 1,587.6 | 376.5 | 4.22× faster |
| rad2deg | 1,024 elements | 1,074.6 | 254.7 | 4.22× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 3,420.0 | 805.0 | 4.25× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,697.2 | 1,105.2 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,130.0 | 1,207.0 | 4.25× faster |
| array split | 1,024 elements | 4,261.6 | 1,002.6 | 4.25× faster |
| Array protocol: iter | 1,024 int64 elements | 21,180.2 | 4,978.0 | 4.25× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,608.5 | 6,709.5 | 4.26× faster |
| bitwise xor | 3 elements | 501.0 | 117.4 | 4.27× faster |
| degrees | 1,024 elements | 1,065.3 | 249.3 | 4.27× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,291.1 | 301.4 | 4.28× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,508.9 | 352.1 | 4.29× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,639.7 | 382.3 | 4.29× faster |
| rollaxis | 16 × 64 | 502.2 | 116.6 | 4.31× faster |
| split | 1,024 elements | 4,684.4 | 1,086.4 | 4.31× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,170.5 | 271.3 | 4.31× faster |
| zeros like: dtype=bool | 8 elements | 824.9 | 191.1 | 4.32× faster |
| array split | 3 elements | 3,661.8 | 844.6 | 4.34× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,792.6 | 1,105.2 | 4.34× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,802.7 | 1,105.2 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,375.5 | 1,006.0 | 4.35× faster |
| repeat | 3 elements | 621.9 | 142.8 | 4.36× faster |
| cumsum | 1,024 elements | 4,452.6 | 1,018.5 | 4.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,520.0 | 805.0 | 4.37× faster |
| interp | 1,024 elements | 3,046.9 | 696.0 | 4.38× faster |
| expand dims | 1,024 elements | 1,151.2 | 262.9 | 4.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,318.6 | 528.0 | 4.39× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,786.6 | 1,999.5 | 4.39× faster |
| distance | 1,024 elements | 1,568.5 | 356.8 | 4.40× faster |
| round | 1,024 elements | 840.0 | 190.5 | 4.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,878.0 | 1,106.0 | 4.41× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,132.5 | 482.8 | 4.42× faster |
| dot | 1,024 elements | 664.2 | 150.2 | 4.42× faster |
| broadcast to | 3 elements | 1,592.1 | 360.0 | 4.42× faster |
| zeros like: dtype=float | 512 elements | 1,000.9 | 226.3 | 4.42× faster |
| Arguments: var correction | 512 × 3, float64 | 14,408.0 | 3,255.4 | 4.43× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,477.0 | 331.6 | 4.45× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,855.1 | 6,468.1 | 4.46× faster |
| clip | 1,024 elements | 1,544.7 | 345.1 | 4.48× faster |
| expand dims | 3 elements | 1,163.8 | 259.9 | 4.48× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,360.0 | 2,313.0 | 4.48× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,690.0 | 377.2 | 4.48× faster |
| isposinf | 1,024 elements | 1,397.6 | 309.7 | 4.51× faster |
| bincount | 1,024 elements | 1,188.7 | 263.2 | 4.52× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,073.7 | 5,753.9 | 4.53× faster |
| around | 1,024 elements | 885.7 | 193.2 | 4.58× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 925.4 | 201.2 | 4.60× faster |
| Output reuse: var | 512 × 3, float64 | 13,835.4 | 3,004.2 | 4.61× faster |
| vecdot | 1,024 elements | 722.9 | 156.8 | 4.61× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,137.6 | 462.7 | 4.62× faster |
| meshgrid | two 3-element vectors | 6,855.4 | 1,477.3 | 4.64× faster |
| interp.unordered | 3 elements | 478.5 | 103.1 | 4.64× faster |
| split | 3 elements | 4,147.0 | 893.3 | 4.64× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,908.6 | 5,789.1 | 4.65× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,063.4 | 1,507.1 | 4.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,136.0 | 1,307.0 | 4.69× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,014.0 | 854.0 | 4.70× faster |
| 3D vector dot product | pre-existing rows | 331.1 | 70.4 | 4.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,638.0 | 1,408.0 | 4.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,946.5 | 412.4 | 4.72× faster |
| interp | 3 elements | 475.0 | 100.6 | 4.72× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,047.0 | 432.6 | 4.73× faster |
| dot | 3 elements | 329.8 | 69.6 | 4.74× faster |
| 2D vector cross product | pre-existing rows | 332.9 | 70.2 | 4.74× faster |
| squared length | 1,024 elements | 700.4 | 147.3 | 4.75× faster |
| 2D vector dot product | pre-existing rows | 332.9 | 69.8 | 4.77× faster |
| Array method: mean | 1,024 elements | 1,508.0 | 315.1 | 4.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,828.0 | 1,006.0 | 4.80× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,425.9 | 919.4 | 4.81× faster |
| inner | 1,024 elements | 806.0 | 167.3 | 4.82× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,502.1 | 311.5 | 4.82× faster |
| array | 1,024 elements | 17,435.0 | 3,610.3 | 4.83× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,367.9 | 2,969.0 | 4.84× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,876.9 | 593.5 | 4.85× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,587.5 | 326.6 | 4.86× faster |
| frombuffer.offset | 3 elements | 539.7 | 111.0 | 4.86× faster |
| operator.matmul | 1,024 elements | 739.9 | 151.8 | 4.87× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,342.8 | 2,938.9 | 4.88× faster |
| Output reuse: amax | 512 × 3, float64 | 8,535.3 | 1,748.2 | 4.88× faster |
| prod | 1,024 elements | 2,215.5 | 450.4 | 4.92× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,286.0 | 261.2 | 4.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,470.0 | 704.0 | 4.93× faster |
| Output reuse: stack | 512 × 3, float64 | 4,807.7 | 974.7 | 4.93× faster |
| linspace: endpoint=False | 512 samples | 2,866.8 | 578.4 | 4.96× faster |
| argwhere | 1,024 elements | 3,146.2 | 633.4 | 4.97× faster |
| Output reuse: logical and | 8 × 3, float64 | 904.3 | 180.8 | 5.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,111.5 | 221.3 | 5.02× faster |
| integer operator.true divide | 3 elements, int64 | 539.9 | 107.3 | 5.03× faster |
| Output reuse: prod | 512 × 3, float64 | 4,330.5 | 854.0 | 5.07× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,602.4 | 502.4 | 5.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,718.2 | 331.6 | 5.18× faster |
| amin | 1,024 elements | 956.4 | 182.3 | 5.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,798.2 | 532.5 | 5.25× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,059.0 | 1,911.0 | 5.26× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,662.0 | 874.1 | 5.33× faster |
| Output reuse: take | 512 × 3, float64 | 2,099.9 | 391.9 | 5.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,934.0 | 1,106.0 | 5.37× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,295.0 | 984.7 | 5.38× faster |
| diagflat | 32 elements | 2,409.7 | 446.8 | 5.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,984.5 | 1,107.0 | 5.41× faster |
| Arguments: index memoryview | 8 × 3, float64 | 924.3 | 170.9 | 5.41× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,743.2 | 321.5 | 5.42× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,146.8 | 211.3 | 5.43× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 12,070.0 | 2,213.0 | 5.45× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,863.8 | 341.6 | 5.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,141.5 | 1,308.0 | 5.46× faster |
| Output reuse: take | 8 × 3, float64 | 989.7 | 180.8 | 5.47× faster |
| 2D vector squared length | pre-existing rows | 365.0 | 66.5 | 5.49× faster |
| 3D vector squared length | pre-existing rows | 365.6 | 66.5 | 5.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,532.0 | 1,005.0 | 5.50× faster |
| squared length | 3 elements | 361.1 | 65.6 | 5.50× faster |
| Output reuse: all | 8 × 3, float64 | 1,165.5 | 211.0 | 5.52× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,562.0 | 1,911.5 | 5.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,292.0 | 1,307.0 | 5.58× faster |
| std | 1,024 elements | 5,698.1 | 1,018.6 | 5.59× faster |
| Output reuse: amax | 8 × 3, float64 | 1,296.2 | 231.1 | 5.61× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,484.6 | 442.6 | 5.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,236.0 | 1,107.0 | 5.63× faster |
| hstack | 3 elements | 873.7 | 154.8 | 5.64× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,929.1 | 341.6 | 5.65× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,333.8 | 412.4 | 5.66× faster |
| amax | 1,024 elements | 997.8 | 175.9 | 5.67× faster |
| determinant | 32 × 32 | 5,694.7 | 1,003.1 | 5.68× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,159.4 | 2,665.7 | 5.69× faster |
| Array protocol: contains | 1,024 int64 elements | 1,110.2 | 194.4 | 5.71× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,034.9 | 180.8 | 5.72× faster |
| linalg.det | 32 × 32 | 5,787.4 | 1,010.0 | 5.73× faster |
| inner | 3 elements | 450.6 | 78.2 | 5.76× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,738.2 | 301.4 | 5.77× faster |
| Output reuse: isneginf | 8 × 3, float64 | 874.2 | 150.7 | 5.80× faster |
| around | 3 elements | 705.0 | 121.5 | 5.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,438.0 | 1,107.0 | 5.82× faster |
| Output reuse: sum | 8 × 3, float64 | 1,346.3 | 231.1 | 5.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,721.2 | 1,497.0 | 5.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,040.5 | 1,207.0 | 5.83× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,534.9 | 432.6 | 5.86× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,235.4 | 1,740.2 | 5.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,250.4 | 1,740.2 | 5.89× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,883.1 | 828.9 | 5.89× faster |
| Array method: mean | 3 elements | 1,356.2 | 230.0 | 5.90× faster |
| ones | 3 elements | 515.7 | 87.1 | 5.92× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,384.1 | 402.4 | 5.92× faster |
| ravel multi index | 1,024 elements | 3,672.8 | 611.4 | 6.01× faster |
| argsort | 3 elements, non-monotonic | 818.5 | 135.4 | 6.05× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,587.5 | 261.3 | 6.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,103.5 | 1,165.5 | 6.09× faster |
| unique: return index | 8 elements | 2,454.5 | 402.4 | 6.10× faster |
| random.uniform | 3 elements | 1,037.6 | 168.3 | 6.17× faster |
| Output reuse: prod | 8 × 3, float64 | 1,306.1 | 211.0 | 6.19× faster |
| argmin | 1,024 elements | 1,033.9 | 166.7 | 6.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,236.5 | 1,005.0 | 6.21× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 170.8 | 6.21× faster |
| Arguments: unique options | 512 elements | 15,327.4 | 2,451.6 | 6.25× faster |
| searchsorted | 3 elements | 617.0 | 98.5 | 6.26× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,932.8 | 1,105.2 | 6.27× faster |
| argmax | 3 elements | 772.2 | 122.9 | 6.28× faster |
| linspace: dtype=int64 | 8 samples | 2,871.9 | 452.7 | 6.34× faster |
| diagflat | 3 elements | 2,164.4 | 340.8 | 6.35× faster |
| argmin | 3 elements | 729.4 | 114.4 | 6.38× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,155.5 | 180.9 | 6.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,784.0 | 905.0 | 6.39× faster |
| zeros like | 1,024 elements | 845.4 | 132.1 | 6.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,752.4 | 1,519.0 | 6.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,884.0 | 906.0 | 6.49× faster |
| Output reuse: any | 8 × 3, float64 | 1,371.5 | 211.0 | 6.50× faster |
| Output reuse: amin | 8 × 3, float64 | 1,436.8 | 221.0 | 6.50× faster |
| tile | 1,024 elements | 2,151.1 | 330.8 | 6.50× faster |
| isclose | 1,024 elements | 9,743.7 | 1,496.7 | 6.51× faster |
| sum | 1,024 elements | 1,062.3 | 163.0 | 6.52× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,164.5 | 1,710.0 | 6.53× faster |
| ones like | 3 elements | 671.1 | 102.6 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,242.0 | 1,106.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,934.0 | 905.5 | 6.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,855.7 | 1,961.5 | 6.55× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,573.0 | 1,911.0 | 6.58× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,587.5 | 241.1 | 6.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,728.2 | 261.2 | 6.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,745.0 | 1,157.0 | 6.69× faster |
| linspace: dtype=float64 | 8 samples | 2,731.1 | 407.4 | 6.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,443.0 | 1,107.0 | 6.72× faster |
| isneginf | 3 elements | 843.1 | 124.7 | 6.76× faster |
| linspace: retstep=True | 8 samples | 2,313.6 | 342.0 | 6.76× faster |
| Output reuse: amin | 512 × 3, float64 | 8,460.0 | 1,245.9 | 6.79× faster |
| ptp | 3 elements | 1,373.9 | 201.1 | 6.83× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,307.8 | 191.1 | 6.84× faster |
| round | 3 elements | 668.4 | 97.4 | 6.86× faster |
| linspace: endpoint=False | 8 samples | 2,142.6 | 311.8 | 6.87× faster |
| linspace | 1,024 elements | 2,869.5 | 413.9 | 6.93× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,577.4 | 226.1 | 6.98× faster |
| linspace: dtype=bool | 8 samples | 2,887.0 | 412.4 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,437.5 | 906.0 | 7.11× faster |
| zeros like | 3 elements | 644.3 | 90.6 | 7.11× faster |
| any | 3 elements | 1,215.1 | 169.4 | 7.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,834.0 | 805.0 | 7.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,833.5 | 804.0 | 7.26× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,960.5 | 1,614.5 | 7.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,739.0 | 906.0 | 7.44× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,351.4 | 180.8 | 7.47× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,543.5 | 1,006.0 | 7.50× faster |
| cumsum | 3 elements | 1,033.6 | 137.7 | 7.51× faster |
| indices | 2 × 2 | 1,571.3 | 209.1 | 7.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,242.0 | 955.5 | 7.58× faster |
| outer | 3 elements | 1,132.1 | 147.8 | 7.66× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,940.5 | 906.0 | 7.66× faster |
| prod | 3 elements | 959.2 | 125.2 | 7.66× faster |
| Arguments: interp period | 8 elements | 5,425.7 | 703.3 | 7.71× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,305.9 | 3,480.5 | 7.85× faster |
| allclose | 1,024 elements | 10,964.8 | 1,394.7 | 7.86× faster |
| nansum | 1,024 elements, finite/NaN | 4,445.1 | 562.5 | 7.90× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,279.3 | 412.5 | 7.95× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,437.0 | 805.0 | 8.00× faster |
| cumprod | 3 elements | 892.8 | 111.6 | 8.00× faster |
| squared distance | 3 elements | 555.2 | 68.9 | 8.06× faster |
| interp.unordered | 1,024 elements | 35,571.6 | 4,402.1 | 8.08× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,708.1 | 211.0 | 8.10× faster |
| 3D vector squared distance | pre-existing rows | 575.7 | 70.5 | 8.17× faster |
| 2D vector squared distance | pre-existing rows | 576.6 | 70.6 | 8.17× faster |
| interp.periodic | 3 elements | 5,049.4 | 614.4 | 8.22× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,488.8 | 181.0 | 8.23× faster |
| mean | 1,024 elements | 1,865.6 | 225.7 | 8.27× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,828.7 | 221.0 | 8.27× faster |
| isposinf | 3 elements | 1,033.1 | 124.7 | 8.28× faster |
| any | 1,024 elements | 1,383.5 | 166.4 | 8.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,791.0 | 2,957.4 | 8.38× faster |
| amax | 3 elements | 854.5 | 101.8 | 8.39× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,775.5 | 211.3 | 8.40× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,598.4 | 1,970.6 | 8.42× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,394.6 | 2,997.7 | 8.47× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,047.1 | 241.5 | 8.48× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,052.0 | 241.5 | 8.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,404.6 | 2,987.6 | 8.50× faster |
| amin | 3 elements | 850.0 | 99.9 | 8.51× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,892.5 | 2,977.6 | 8.70× faster |
| Output reuse: mean | 8 × 3, float64 | 2,074.8 | 236.1 | 8.79× faster |
| clip | 3 elements | 1,231.5 | 139.4 | 8.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,712.4 | 3,017.8 | 8.85× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,693.0 | 190.9 | 8.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,953.8 | 3,002.7 | 8.98× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,109.7 | 2,997.7 | 9.04× faster |
| fabs | 1,024 elements | 1,824.4 | 198.6 | 9.19× faster |
| linalg.norm | 3 elements | 697.8 | 74.5 | 9.37× faster |
| roll | 1,024 elements | 4,560.7 | 485.6 | 9.39× faster |
| 3D vector length (norm) | pre-existing rows | 715.3 | 75.9 | 9.42× faster |
| 2D vector length (norm) | pre-existing rows | 717.5 | 75.7 | 9.48× faster |
| cross | 1,024 × 3 | 15,284.5 | 1,598.0 | 9.56× faster |
| sum | 3 elements | 939.3 | 97.9 | 9.59× faster |
| 3D vector distance | pre-existing rows | 981.5 | 100.8 | 9.74× faster |
| 2D vector distance | pre-existing rows | 990.9 | 101.1 | 9.80× faster |
| distance | 3 elements | 974.3 | 99.0 | 9.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,489.1 | 759.5 | 9.86× faster |
| all | 3 elements | 1,047.9 | 106.1 | 9.88× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,652.6 | 261.2 | 10.16× faster |
| Output reuse: any | 512 × 3, float64 | 4,832.9 | 472.2 | 10.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,896.4 | 1,535.9 | 10.35× faster |
| mean | 3 elements | 1,690.2 | 162.4 | 10.41× faster |
| nansum | 3 elements, finite/NaN | 2,340.7 | 219.2 | 10.68× faster |
| random.randint | 3 elements | 2,605.3 | 224.5 | 11.60× faster |
| determinant | 3 × 3 | 1,406.5 | 120.9 | 11.63× faster |
| linalg.det | 3 × 3 | 1,434.9 | 121.2 | 11.84× faster |
| unique: return counts | 8 elements | 4,496.5 | 372.2 | 12.08× faster |
| linspace | 3 elements | 2,239.7 | 183.4 | 12.21× faster |
| normalize | 3 elements | 1,085.8 | 88.4 | 12.28× faster |
| Output reuse: var | 8 × 3, float64 | 4,883.1 | 391.8 | 12.46× faster |
| 3D vector normalization | pre-existing rows | 1,123.9 | 89.7 | 12.53× faster |
| Arguments: unique equal nan | 8 elements | 4,541.4 | 361.7 | 12.56× faster |
| Output reuse: std | 8 × 3, float64 | 5,315.1 | 422.0 | 12.60× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,010.1 | 2,213.1 | 12.66× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,808.3 | 221.1 | 12.70× faster |
| 2D vector normalization | pre-existing rows | 1,136.2 | 89.4 | 12.71× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,966.1 | 533.1 | 13.07× faster |
| roll | 3 elements | 4,249.0 | 321.7 | 13.21× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,875.1 | 2,182.9 | 13.23× faster |
| argwhere | 3 elements | 1,450.6 | 109.6 | 13.24× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,345.2 | 401.9 | 13.30× faster |
| Output reuse: all | 512 × 3, float64 | 5,832.6 | 432.1 | 13.50× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,444.4 | 2,182.8 | 13.95× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,740.6 | 553.2 | 13.99× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,746.2 | 2,182.9 | 14.09× faster |
| nanmax | 3 elements, finite/NaN | 1,589.7 | 109.0 | 14.58× faster |
| Array protocol: contains | 3 int64 elements | 938.0 | 62.8 | 14.94× faster |
| tile | 3 elements | 1,850.0 | 121.7 | 15.20× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,546.2 | 351.6 | 15.77× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,978.9 | 1,705.1 | 15.82× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,029.3 | 1,700.1 | 15.90× faster |
| Arguments: unique options | 8 elements | 8,676.0 | 532.5 | 16.29× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,507.1 | 1,679.9 | 16.37× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,264.9 | 321.5 | 16.38× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,527.2 | 1,669.8 | 16.49× faster |
| nanmin | 3 elements, finite/NaN | 1,593.2 | 93.6 | 17.02× faster |
| Arguments: std correction | 8 × 3, float64 | 5,581.4 | 326.6 | 17.09× faster |
| Arguments: var correction | 8 × 3, float64 | 5,355.3 | 311.5 | 17.19× faster |
| unique | 1,024 elements | 7,422.9 | 427.4 | 17.37× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,264.9 | 301.4 | 17.47× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,429.8 | 1,332.8 | 19.08× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,535.4 | 1,277.6 | 19.99× faster |
| unique | 3 elements | 4,189.5 | 206.7 | 20.27× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,129.0 | 1,252.4 | 20.86× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,968.0 | 1,237.3 | 20.99× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,674.1 | 723.4 | 21.67× faster |
| std | 3 elements | 4,846.2 | 207.6 | 23.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,867.1 | 714.2 | 27.82× faster |
| isclose | 3 elements | 7,899.8 | 265.7 | 29.73× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,733.6 | 612.9 | 30.57× faster |
| unique: axis=0, return index | 8 × 2 | 14,787.1 | 472.8 | 31.28× faster |
| unique: axis=0, return counts | 8 × 2 | 16,527.4 | 482.8 | 34.23× faster |
| unique: axis=0, return counts | 512 × 2 | 130,835.8 | 3,711.8 | 35.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,481.1 | 3,973.4 | 36.36× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 184,622.4 | 4,893.1 | 37.73× faster |
| unique: axis=0, return index | 512 × 2 | 137,273.8 | 3,390.0 | 40.49× faster |
| allclose | 3 elements | 9,077.5 | 149.8 | 60.60× faster |
| 3D vector cross product | pre-existing rows | 10,397.6 | 92.3 | 112.65× faster |
| cross | 3 elements | 10,309.0 | 90.2 | 114.29× faster |
| Array protocol: repr | 3 int64 elements | 12,285.5 | 102.2 | 120.21× faster |
| coplanar | 4 points | 12,591.5 | 53.3 | 236.24× faster |
| coplanar | 1,024 points | 657,609.1 | 879.2 | 747.96× faster |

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

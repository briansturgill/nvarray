# nvarray full benchmark (aarch64, linux)

**2026-12-16 04:49 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **2.33× faster** · Average nvarray vs NumPy: **3.88× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 730.9 | 2,138.0 | 2.93× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 865.1 | 904.9 | 1.05× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 69.3 | 72.1 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 57.3 | 59.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.8 | 59.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.3 | 60.8 | 1.03× slower |
| Array method: tolist.rows.int **NumPy wins** | 3 × 3 int64 | 126.7 | 128.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 73.6 | 74.3 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 57.8 | 58.3 | 1.01× slower |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 189.0 | 188.9 | 1.00× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 82,118.9 | 78,041.4 | 1.05× faster |
| Array method: tolist | 3 elements | 151.2 | 143.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,788.1 | 14,882.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 169.0 | 159.1 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 169.0 | 159.1 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 169.0 | 159.1 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,880.4 | 65,609.9 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 222.4 | 208.3 | 1.07× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,200.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,692.8 | 60,940.2 | 1.11× faster |
| Output reuse: sqrt | 512 × 3, float64 | 735.8 | 656.3 | 1.12× faster |
| Array method: reshape | 1,024 elements | 181.2 | 161.3 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 900.0 | 800.0 | 1.12× faster |
| Arguments: astype copy | 8 × 3, float64 | 179.0 | 159.1 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,891.1 | 48,334.6 | 1.14× faster |
| Array method: tobytes | 3 elements | 112.9 | 99.2 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,054.5 | 924.4 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 320.2 | 278.2 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 198.6 | 171.1 | 1.16× faster |
| Arguments: astype copy | 512 × 3, float64 | 208.8 | 179.0 | 1.17× faster |
| Output reuse: square | 512 × 3, float64 | 457.4 | 387.8 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 1,100.0 | 1.18× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,148.5 | 964.6 | 1.19× faster |
| Array method: ravel | 3 elements | 120.8 | 101.2 | 1.19× faster |
| atleast 1d | 3 elements | 175.0 | 146.6 | 1.19× faster |
| atleast 1d | 1,024 elements | 177.0 | 147.6 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,293.9 | 1,064.9 | 1.22× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,649.5 | 3,003.1 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 900.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 900.0 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 899.9 | 1.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,350.0 | 1,100.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 125.5 | 101.8 | 1.23× faster |
| Output reuse: divmod | 8 × 3, float64 | 735.8 | 596.6 | 1.23× faster |
| Output reuse: right shift | 512 × 3, int64 | 855.2 | 686.1 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,500.0 | 1,200.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 999.9 | 1.25× faster |
| Array method: transpose | 1,024 elements | 168.1 | 134.2 | 1.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,450.0 | 1,950.0 | 1.26× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 950.0 | 1.26× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 950.0 | 1.26× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 950.0 | 1.26× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 900.0 | 1.28× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 900.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 700.0 | 1.29× faster |
| float64 | scalar 1,024 | 105.3 | 81.8 | 1.29× faster |
| float64 | scalar 3 | 105.8 | 81.8 | 1.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 850.0 | 1.29× faster |
| bincount | 3 elements | 215.0 | 166.1 | 1.29× faster |
| Array method: reshape | 3 elements | 179.3 | 138.3 | 1.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 1,150.0 | 1.30× faster |
| Output reuse: left shift | 512 × 3, int64 | 870.1 | 666.3 | 1.31× faster |
| zeros | 1,024 elements | 203.9 | 155.9 | 1.31× faster |
| Array method: transpose | 3 elements | 184.1 | 139.7 | 1.32× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 1,100.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,500.0 | 1.32× faster |
| in-place power | 3 elements | 795.0 | 597.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 750.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 800.0 | 600.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,156.8 | 863.9 | 1.34× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 646.4 | 477.3 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,550.0 | 1.35× faster |
| empty | 1,024 elements | 161.2 | 118.8 | 1.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 700.0 | 1.36× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 950.0 | 699.9 | 1.36× faster |
| Output reuse: square | 8 × 3, float64 | 298.3 | 218.8 | 1.36× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 1,100.0 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 298.4 | 218.7 | 1.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 799.9 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 799.9 | 1.38× faster |
| flip | 3 elements | 352.0 | 255.8 | 1.38× faster |
| empty | 3 elements | 137.5 | 99.6 | 1.38× faster |
| Output reuse: abs | 512 × 3, float64 | 467.4 | 338.1 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 650.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 650.0 | 1.38× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,600.0 | 6,200.0 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,550.0 | 1.39× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,450.0 | 7,500.0 | 1.39× faster |
| count nonzero | 1,024 elements | 431.3 | 308.6 | 1.40× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,300.0 | 5,900.0 | 1.41× faster |
| divide | 1,024 elements | 492.3 | 348.7 | 1.41× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,148.0 | 1,516.4 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 1,200.0 | 1.42× faster |
| flip | 1,024 elements | 352.5 | 248.8 | 1.42× faster |
| nvarray | 3 elements | 137.2 | 96.6 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 467.3 | 328.2 | 1.42× faster |
| Output reuse: floor | 512 × 3, float64 | 467.3 | 328.2 | 1.42× faster |
| Output reuse: ceil | 512 × 3, float64 | 467.4 | 328.1 | 1.42× faster |
| maximum | 1,024 elements | 459.0 | 321.5 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 298.3 | 208.9 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 298.4 | 208.9 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,500.0 | 1.43× faster |
| zeros | 3 elements | 142.1 | 99.0 | 1.44× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,150.0 | 800.0 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,500.0 | 5,900.0 | 1.44× faster |
| minimum | 1,024 elements | 465.5 | 322.9 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| sqrt | 1,024 elements | 552.3 | 381.1 | 1.45× faster |
| nvarray | 1,024 elements | 200.8 | 138.5 | 1.45× faster |
| Output reuse: invert | 8 × 3, int64 | 288.4 | 198.9 | 1.45× faster |
| Output reuse: negative | 512 × 3, float64 | 477.3 | 328.2 | 1.45× faster |
| add | 1,024 elements | 466.4 | 320.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,905.0 | 1,991.2 | 1.46× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,900.0 | 1,300.0 | 1.46× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,250.0 | 7,000.0 | 1.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| isnan | 1,024 elements | 315.1 | 214.4 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,250.0 | 850.0 | 1.47× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 556.9 | 377.9 | 1.47× faster |
| Output reuse: sign | 8 × 3, float64 | 308.3 | 208.8 | 1.48× faster |
| var | 1,024 elements | 5,099.7 | 3,452.4 | 1.48× faster |
| where(condition): 1d | 8 elements | 325.0 | 220.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,500.0 | 1.48× faster |
| fabs | 3 elements | 205.9 | 139.1 | 1.48× faster |
| logical xor | 1,024 elements | 873.2 | 587.8 | 1.49× faster |
| Output reuse: concatenate | 8 × 3, float64 | 547.0 | 367.9 | 1.49× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,981.5 | 4,017.4 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 157.2 | 105.3 | 1.49× faster |
| frombuffer.writable | 3 elements | 157.6 | 105.3 | 1.50× faster |
| Output reuse: rint | 8 × 3, float64 | 298.3 | 198.9 | 1.50× faster |
| Output reuse: isfinite | 8 × 3, float64 | 298.3 | 198.9 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,050.0 | 700.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 800.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 800.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 900.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,350.0 | 900.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 900.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,650.0 | 1,100.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 537.0 | 358.0 | 1.50× faster |
| Output reuse: isfinite | 512 × 3, float64 | 432.6 | 288.4 | 1.50× faster |
| Output reuse: isnan | 8 × 3, float64 | 298.3 | 198.8 | 1.50× faster |
| Output reuse: isinf | 8 × 3, float64 | 298.3 | 198.8 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,194.0 | 795.5 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 1,194.0 | 795.0 | 1.50× faster |
| var | 3 elements | 4,433.7 | 2,948.5 | 1.50× faster |
| true divide | 1,024 elements | 494.8 | 329.0 | 1.50× faster |
| random.seed | seed value | 1,260.2 | 832.7 | 1.51× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,059.1 | 5,966.5 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 348.1 | 228.8 | 1.52× faster |
| Output reuse: signbit | 8 × 3, float64 | 288.4 | 189.0 | 1.53× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 950.0 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,758.9 | 2,461.1 | 1.53× faster |
| take | 1,024 elements | 1,246.2 | 815.7 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 850.0 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 850.0 | 1.53× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 850.0 | 1.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 850.0 | 1.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 850.0 | 1.53× faster |
| fmax | 1,024 elements | 405.6 | 264.9 | 1.53× faster |
| sqrt out | 512 elements | 460.0 | 300.0 | 1.53× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 656.3 | 427.6 | 1.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 840.3 | 546.9 | 1.54× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,150.0 | 7,900.0 | 1.54× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 650.0 | 1.54× faster |
| atleast 2d | 3 elements | 346.5 | 224.9 | 1.54× faster |
| operator.divmod | 1,024 elements | 1,774.7 | 1,147.7 | 1.55× faster |
| Array method: copy | 3 elements | 182.6 | 118.0 | 1.55× faster |
| multiply | 1,024 elements | 454.3 | 293.5 | 1.55× faster |
| Output reuse: fabs | 8 × 3, float64 | 308.2 | 198.9 | 1.55× faster |
| sin out | 8 elements | 310.0 | 200.0 | 1.55× faster |
| square | 1,024 elements | 386.4 | 248.8 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| integer floor divide | 1,024 elements, int64 | 1,137.2 | 729.6 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,250.0 | 800.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 606.6 | 387.8 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 606.6 | 387.8 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 358.0 | 228.7 | 1.57× faster |
| Array method: flatten | 3 elements | 186.6 | 119.1 | 1.57× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,200.0 | 6,500.0 | 1.57× faster |
| Output reuse: isinf | 512 × 3, float64 | 437.6 | 278.5 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| deg2rad | 3 elements | 229.5 | 146.0 | 1.57× faster |
| floor divide | 1,024 elements | 4,470.0 | 2,841.2 | 1.57× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 367.9 | 233.7 | 1.57× faster |
| Output reuse: signbit | 512 × 3, float64 | 407.7 | 258.5 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 9,500.0 | 1.58× faster |
| arcsinh | 3 elements | 224.4 | 142.1 | 1.58× faster |
| isfinite | 1,024 elements | 339.5 | 214.9 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,011.9 | 3,172.2 | 1.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 950.0 | 600.0 | 1.58× faster |
| iterable | 3 elements | 113.7 | 71.8 | 1.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 442.5 | 278.5 | 1.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,950.0 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,350.0 | 2,100.0 | 1.60× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,035.0 | 3,780.0 | 1.60× faster |
| add | 3 elements | 254.3 | 159.1 | 1.60× faster |
| isinf | 1,024 elements | 342.0 | 213.9 | 1.60× faster |
| array | 3 elements | 238.6 | 149.2 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,200.0 | 750.0 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,500.0 | 1.60× faster |
| Output reuse: add | 512 × 3, float64 | 636.4 | 397.7 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 2,650.0 | 1,655.9 | 1.60× faster |
| operator.floordiv | 1,024 elements | 1,176.2 | 733.2 | 1.60× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,080.0 | 3,780.0 | 1.61× faster |
| iterable | 1,024 elements | 114.7 | 71.3 | 1.61× faster |
| sqrt out | 8 elements | 290.0 | 180.0 | 1.61× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 785.6 | 487.3 | 1.61× faster |
| radians | 3 elements | 226.9 | 140.6 | 1.61× faster |
| Arguments: bincount weights | 8 elements | 417.6 | 258.6 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,050.0 | 650.0 | 1.62× faster |
| random.rand | 1,024 elements | 3,742.2 | 2,316.4 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 885.1 | 546.9 | 1.62× faster |
| arctan | 3 elements | 204.9 | 126.6 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,100.0 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,235.0 | 8,170.0 | 1.62× faster |
| trunc | 3 elements | 237.8 | 146.6 | 1.62× faster |
| degrees | 3 elements | 237.1 | 146.0 | 1.62× faster |
| rad2deg | 3 elements | 230.3 | 141.8 | 1.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,230.0 | 8,145.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| in-place bitwise xor | 1,024 elements | 1,292.0 | 795.0 | 1.63× faster |
| Arguments: astype dtype | 8 × 3, float64 | 258.6 | 159.1 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,299.9 | 5,100.0 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,100.0 | 1.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 439.7 | 269.3 | 1.63× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 795.6 | 487.2 | 1.63× faster |
| Output reuse: floor divide | 8 × 3, float64 | 487.2 | 298.3 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 358.0 | 218.8 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,100.0 | 1.64× faster |
| greater | 1,024 elements | 429.1 | 261.4 | 1.64× faster |
| Output reuse: rint | 512 × 3, float64 | 457.5 | 278.5 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,300.0 | 5,050.0 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 368.0 | 223.8 | 1.64× faster |
| integer divmod | 1,024 elements, int64 | 1,826.6 | 1,108.4 | 1.65× faster |
| arctan | 1,024 elements | 3,200.9 | 1,941.5 | 1.65× faster |
| Array method: astype | 1,024 elements | 463.8 | 281.3 | 1.65× faster |
| Arguments: take clip | 512 × 3, float64 | 1,755.2 | 1,064.0 | 1.65× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 541.9 | 328.2 | 1.65× faster |
| log | 3 elements | 207.4 | 125.6 | 1.65× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,866.5 | 4,156.6 | 1.65× faster |
| isfinite | 3 elements | 210.9 | 127.6 | 1.65× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 855.2 | 517.1 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,150.0 | 1,300.0 | 1.65× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 427.6 | 258.5 | 1.65× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,418.4 | 4,474.9 | 1.66× faster |
| Output reuse: maximum | 512 × 3, float64 | 775.6 | 467.4 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,000.0 | 1.66× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 636.4 | 382.8 | 1.66× faster |
| in-place mod | 3 elements | 994.0 | 597.0 | 1.66× faster |
| in-place bitwise and | 3 elements | 994.0 | 597.0 | 1.66× faster |
| in-place bitwise or | 3 elements | 994.0 | 597.0 | 1.66× faster |
| in-place bitwise xor | 3 elements | 994.0 | 597.0 | 1.66× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,470.0 | 8,085.0 | 1.67× faster |
| Output reuse: arctan | 8 × 3, float64 | 348.1 | 208.9 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,500.0 | 900.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 900.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| in-place floor divide | 3 elements | 995.0 | 597.0 | 1.67× faster |
| in-place left shift | 3 elements | 995.0 | 597.0 | 1.67× faster |
| in-place right shift | 3 elements | 995.0 | 597.0 | 1.67× faster |
| Output reuse: exp | 8 × 3, float64 | 348.0 | 208.8 | 1.67× faster |
| Arguments: tobytes order | 8 × 3, float64 | 298.4 | 179.0 | 1.67× faster |
| Output reuse: remainder | 8 × 3, float64 | 482.3 | 288.4 | 1.67× faster |
| multiply | 3 elements | 251.2 | 150.1 | 1.67× faster |
| Array method: copy | 1,024 elements | 341.1 | 203.7 | 1.67× faster |
| square | 3 elements | 207.9 | 124.1 | 1.68× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,818.0 | 2,873.8 | 1.68× faster |
| fmin | 1,024 elements | 456.0 | 271.9 | 1.68× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,400.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,400.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 785.6 | 467.4 | 1.68× faster |
| fmin | 3 elements | 260.9 | 155.2 | 1.68× faster |
| integer less | 1,024 elements, int64 | 414.6 | 246.2 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,100.0 | 4,800.0 | 1.69× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,350.0 | 800.0 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 799.9 | 1.69× faster |
| integer multiply | 1,024 elements, int64 | 612.5 | 362.3 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| subtract | 3 elements | 256.9 | 151.8 | 1.69× faster |
| Array method: flatten | 1,024 elements | 346.2 | 204.3 | 1.69× faster |
| integer subtract | 1,024 elements, int64 | 484.2 | 285.5 | 1.70× faster |
| where(condition): 1d | 512 elements | 1,060.0 | 625.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 666.3 | 392.8 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,150.0 | 4,800.0 | 1.70× faster |
| remainder | 3 elements | 254.8 | 149.9 | 1.70× faster |
| arcsin | 1,024 elements | 3,899.0 | 2,291.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,350.0 | 1.70× faster |
| integer greater | 1,024 elements, int64 | 410.8 | 241.1 | 1.70× faster |
| greater equal | 1,024 elements | 423.8 | 248.7 | 1.70× faster |
| integer equal | 1,024 elements, int64 | 414.8 | 243.3 | 1.70× faster |
| around.decimals | 1,024 elements | 2,008.1 | 1,174.4 | 1.71× faster |
| integer greater equal | 1,024 elements, int64 | 417.6 | 244.2 | 1.71× faster |
| less | 1,024 elements | 429.7 | 250.9 | 1.71× faster |
| in-place power | 1,024 elements | 1,193.0 | 696.5 | 1.71× faster |
| Arguments: transpose axes | 8 × 3, float64 | 477.3 | 278.5 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 280.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| integer less equal | 1,024 elements, int64 | 416.1 | 242.7 | 1.71× faster |
| Output reuse: log | 8 × 3, float64 | 358.0 | 208.8 | 1.71× faster |
| integer operator.not equal | 1,024 elements, int64 | 469.2 | 273.6 | 1.71× faster |
| pow | 1,024 elements | 6,562.9 | 3,815.2 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,800.0 | 1.72× faster |
| atleast 2d | 1,024 elements | 371.5 | 215.4 | 1.72× faster |
| Arguments: transpose axes | 512 × 3, float64 | 566.9 | 328.2 | 1.73× faster |
| less equal | 1,024 elements | 434.8 | 251.3 | 1.73× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 750.0 | 1.73× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 750.0 | 1.73× faster |
| integer operator.greater | 1,024 elements, int64 | 427.0 | 246.2 | 1.73× faster |
| fmin.different | 1,024 elements | 430.0 | 247.9 | 1.73× faster |
| fmax | 3 elements | 271.9 | 156.7 | 1.74× faster |
| Arguments: fromiter count | 8 Python integers | 606.6 | 348.0 | 1.74× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,448.9 | 3,699.3 | 1.74× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 234.2 | 134.0 | 1.75× faster |
| indices | 32 × 32 | 2,187.7 | 1,250.7 | 1.75× faster |
| Output reuse: fmin | 8 × 3, float64 | 417.6 | 238.7 | 1.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 417.6 | 238.7 | 1.75× faster |
| Output reuse: fmax | 8 × 3, float64 | 417.7 | 238.7 | 1.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 799.9 | 1.75× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,400.0 | 10,500.0 | 1.75× faster |
| 2D vector addition | pre-existing rows | 281.7 | 160.7 | 1.75× faster |
| integer operator.equal | 1,024 elements, int64 | 437.2 | 249.4 | 1.75× faster |
| 3D vector addition | pre-existing rows | 285.3 | 162.4 | 1.76× faster |
| operator.xor | 1,024 elements | 502.3 | 285.7 | 1.76× faster |
| log1p | 3 elements | 227.9 | 129.6 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,500.0 | 1.76× faster |
| sinh | 3 elements | 249.3 | 141.6 | 1.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,483.0 | 4,246.2 | 1.76× faster |
| round.decimals | 1,024 elements | 1,991.6 | 1,130.0 | 1.76× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,030.6 | 3,987.6 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 298.3 | 169.1 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 298.3 | 169.1 | 1.76× faster |
| equal | 1,024 elements | 467.5 | 265.0 | 1.76× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 850.0 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 298.3 | 169.0 | 1.77× faster |
| Output reuse: positive | 8 × 3, float64 | 298.3 | 169.0 | 1.77× faster |
| Output reuse: floor | 8 × 3, float64 | 298.4 | 169.0 | 1.77× faster |
| Output reuse: ceil | 8 × 3, float64 | 298.4 | 169.0 | 1.77× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.4 | 253.9 | 1.77× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,600.0 | 6,000.0 | 1.77× faster |
| not equal | 1,024 elements | 439.6 | 248.8 | 1.77× faster |
| Output reuse: vecdot | 8 × 3, float64 | 606.6 | 343.1 | 1.77× faster |
| fromiter | 3 elements | 373.2 | 211.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 494.7 | 279.5 | 1.77× faster |
| operator.divmod | 3 elements | 562.6 | 317.7 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| integer operator.multiply | 1,024 elements, int64 | 650.1 | 366.7 | 1.77× faster |
| arcsinh | 1,024 elements | 6,122.7 | 3,447.3 | 1.78× faster |
| integer operator.subtract | 1,024 elements, int64 | 513.6 | 289.1 | 1.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,600.0 | 900.0 | 1.78× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 503.2 | 282.9 | 1.78× faster |
| trunc | 1,024 elements | 397.4 | 222.9 | 1.78× faster |
| Output reuse: divide | 8 × 3, float64 | 407.8 | 228.7 | 1.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| in-place right shift | 1,024 elements | 1,243.0 | 696.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,400.0 | 4,700.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,050.0 | 1,700.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,050.0 | 5,600.0 | 1.79× faster |
| bitwise or | 1,024 elements | 509.3 | 283.3 | 1.80× faster |
| Output reuse: log2 | 8 × 3, float64 | 358.0 | 198.9 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 750.0 | 1.80× faster |
| 2D vector component-wise multiplication | pre-existing rows | 284.9 | 158.2 | 1.80× faster |
| integer operator.less | 1,024 elements, int64 | 438.8 | 243.5 | 1.80× faster |
| bitwise xor | 1,024 elements | 514.5 | 285.2 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 412.7 | 228.7 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 2,050.0 | 1.80× faster |
| Output reuse: tan | 8 × 3, float64 | 368.0 | 203.8 | 1.81× faster |
| divide | 3 elements | 257.7 | 142.6 | 1.81× faster |
| integer add | 3 elements, int64 | 244.8 | 135.3 | 1.81× faster |
| Output reuse: expm1 | 8 × 3, float64 | 377.8 | 208.8 | 1.81× faster |
| ndim | 1,024 elements | 160.5 | 88.7 | 1.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| empty like | 3 elements | 178.0 | 98.2 | 1.81× faster |
| signbit | 1,024 elements | 324.1 | 178.5 | 1.82× faster |
| Array method: astype | 3 elements | 231.6 | 127.5 | 1.82× faster |
| 3D vector component-wise multiplication | pre-existing rows | 286.3 | 157.5 | 1.82× faster |
| Array method: all | 1,024 elements | 773.9 | 425.5 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,550.0 | 4,700.0 | 1.82× faster |
| floor divide | 3 elements | 289.4 | 158.8 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,700.0 | 1.82× faster |
| log10 | 3 elements | 243.8 | 133.6 | 1.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 417.6 | 228.7 | 1.83× faster |
| Output reuse: add | 8 × 3, float64 | 417.7 | 228.7 | 1.83× faster |
| Output reuse: subtract | 8 × 3, float64 | 417.7 | 228.7 | 1.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,682.0 | 8,571.9 | 1.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 546.9 | 298.3 | 1.83× faster |
| 2D vector subtraction | pre-existing rows | 282.6 | 154.0 | 1.84× faster |
| Output reuse: less equal | 512 × 3, float64 | 566.8 | 308.3 | 1.84× faster |
| Output reuse: greater equal | 512 × 3, float64 | 566.8 | 308.3 | 1.84× faster |
| ndim | 3 elements | 161.5 | 87.8 | 1.84× faster |
| power | 1,024 elements | 6,713.7 | 3,642.3 | 1.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,950.0 | 1,600.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| isscalar | 3 elements | 450.0 | 243.5 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,430.9 | 2,397.5 | 1.85× faster |
| Output reuse: cos | 8 × 3, float64 | 367.9 | 198.9 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,700.0 | 4,700.0 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 5,837.2 | 3,152.3 | 1.85× faster |
| in-place left shift | 1,024 elements | 1,292.0 | 696.0 | 1.86× faster |
| bitwise and | 1,024 elements | 522.0 | 281.2 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| mod | 3 elements | 270.6 | 145.7 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 387.8 | 208.8 | 1.86× faster |
| Output reuse: log10 | 8 × 3, float64 | 387.8 | 208.8 | 1.86× faster |
| Output reuse: fmin | 512 × 3, float64 | 775.7 | 417.6 | 1.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,830.0 | 985.0 | 1.86× faster |
| random.uniform | 1,024 elements | 4,290.0 | 2,306.9 | 1.86× faster |
| integer not equal | 1,024 elements, int64 | 449.2 | 241.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,350.0 | 1,800.0 | 1.86× faster |
| Output reuse: power | 8 × 3, float64 | 537.0 | 288.4 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,050.0 | 1,100.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: less | 512 × 3, float64 | 576.8 | 308.3 | 1.87× faster |
| Output reuse: greater | 512 × 3, float64 | 576.8 | 308.3 | 1.87× faster |
| Output reuse: sign | 512 × 3, float64 | 875.1 | 467.4 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 298.3 | 159.1 | 1.87× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 2,000.0 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| concatenate | 1,024 elements | 646.7 | 344.5 | 1.88× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 4,900.0 | 1.88× faster |
| isscalar | 1,024 elements | 479.4 | 254.4 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 2,600.0 | 1.88× faster |
| integer multiply | 3 elements, int64 | 249.3 | 132.2 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| isnan | 3 elements | 206.4 | 109.2 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: sin | 8 × 3, float64 | 377.9 | 198.9 | 1.90× faster |
| arcsin | 3 elements | 245.3 | 129.1 | 1.90× faster |
| true divide | 3 elements | 250.1 | 131.6 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,950.0 | 2,600.0 | 1.90× faster |
| integer pow | 3 elements, int64 | 241.6 | 126.9 | 1.90× faster |
| logical xor | 3 elements | 252.9 | 132.6 | 1.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 417.6 | 218.8 | 1.91× faster |
| Output reuse: maximum | 8 × 3, float64 | 417.7 | 218.8 | 1.91× faster |
| expm1 | 3 elements | 246.8 | 129.1 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 457.4 | 238.7 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| copy | 1,024 elements | 472.2 | 246.3 | 1.92× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 312.8 | 163.1 | 1.92× faster |
| Output reuse: hypot | 8 × 3, float64 | 477.3 | 248.7 | 1.92× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 725.9 | 377.8 | 1.92× faster |
| integer add | 1,024 elements, int64 | 480.6 | 250.0 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| integer divmod | 3 elements, int64 | 542.5 | 281.6 | 1.93× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,400.0 | 1.93× faster |
| concatenate | 3 elements | 342.5 | 177.5 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,450.0 | 8,000.0 | 1.93× faster |
| integer power | 3 elements, int64 | 262.7 | 135.8 | 1.93× faster |
| integer maximum | 1,024 elements, int64 | 458.9 | 237.0 | 1.94× faster |
| exp | 3 elements | 240.8 | 124.2 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,650.0 | 1.94× faster |
| logical or | 3 elements | 261.2 | 134.6 | 1.94× faster |
| right shift | 3 elements | 245.3 | 126.4 | 1.94× faster |
| integer minimum | 1,024 elements, int64 | 454.3 | 233.9 | 1.94× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,850.0 | 9,700.0 | 1.94× faster |
| subtract | 1,024 elements | 461.1 | 237.2 | 1.94× faster |
| log2 | 3 elements | 243.3 | 125.1 | 1.94× faster |
| copy | 3 elements | 300.7 | 154.6 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,700.0 | 5,500.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,900.0 | 1.95× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,305.0 | 670.0 | 1.95× faster |
| signbit | 3 elements | 207.9 | 106.7 | 1.95× faster |
| Output reuse: exp | 512 × 3, float64 | 4,653.9 | 2,386.6 | 1.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| logical and | 1,024 elements | 767.9 | 393.3 | 1.95× faster |
| Output reuse: minimum | 8 × 3, float64 | 427.6 | 218.8 | 1.95× faster |
| integer subtract | 3 elements, int64 | 252.4 | 128.9 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,400.0 | 4,800.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,800.0 | 5,000.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,800.0 | 5,000.0 | 1.96× faster |
| abs | 1,024 elements | 401.5 | 204.4 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 234.3 | 119.2 | 1.97× faster |
| isinf | 3 elements | 209.9 | 106.7 | 1.97× faster |
| bitwise invert | 3 elements | 225.9 | 114.3 | 1.98× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 462.4 | 233.7 | 1.98× faster |
| left shift | 3 elements | 253.6 | 128.0 | 1.98× faster |
| integer operator.add | 1,024 elements, int64 | 510.4 | 257.3 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 391.9 | 196.7 | 1.99× faster |
| logical not | 1,024 elements | 680.6 | 341.4 | 1.99× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,419.6 | 2,714.8 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,120.0 | 560.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| empty like | 1,024 elements | 200.4 | 100.2 | 2.00× faster |
| Output reuse: equal | 512 × 3, float64 | 636.5 | 318.2 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 636.5 | 318.2 | 2.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 417.7 | 208.8 | 2.00× faster |
| Output reuse: less | 8 × 3, float64 | 417.7 | 208.8 | 2.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 417.7 | 208.8 | 2.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 417.7 | 208.8 | 2.00× faster |
| hypot | 3 elements | 252.7 | 126.0 | 2.01× faster |
| rint | 1,024 elements | 384.6 | 191.6 | 2.01× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,297.8 | 646.4 | 2.01× faster |
| arctan2 | 3 elements | 280.7 | 139.3 | 2.02× faster |
| bitwise xor | 3 elements | 251.8 | 124.7 | 2.02× faster |
| column stack | 1,024 elements | 1,607.0 | 795.7 | 2.02× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 422.7 | 208.8 | 2.02× faster |
| Output reuse: equal | 8 × 3, float64 | 422.7 | 208.8 | 2.02× faster |
| cos | 3 elements | 233.4 | 115.2 | 2.03× faster |
| bitwise and | 3 elements | 250.8 | 123.5 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,250.0 | 1,600.0 | 2.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 1,600.0 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 626.4 | 308.3 | 2.03× faster |
| sin | 3 elements | 235.7 | 116.0 | 2.03× faster |
| Output reuse: clip | 512 × 3, float64 | 1,760.1 | 865.1 | 2.03× faster |
| 3D vector subtraction | pre-existing rows | 286.7 | 140.8 | 2.04× faster |
| bitwise or | 3 elements | 251.9 | 123.7 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,850.0 | 6,800.0 | 2.04× faster |
| integer floor divide | 3 elements, int64 | 248.0 | 121.7 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,501.6 | 735.9 | 2.04× faster |
| arccos | 3 elements | 237.0 | 116.1 | 2.04× faster |
| Arguments: empty like shape | 512 × 3, float64 | 447.5 | 218.8 | 2.05× faster |
| Output reuse: fmax | 512 × 3, float64 | 855.1 | 417.6 | 2.05× faster |
| Output reuse: greater | 8 × 3, float64 | 427.6 | 208.8 | 2.05× faster |
| logical not | 3 elements | 243.2 | 118.7 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,500.0 | 6,100.0 | 2.05× faster |
| log1p | 1,024 elements | 4,599.0 | 2,243.7 | 2.05× faster |
| logical and | 3 elements | 260.8 | 127.1 | 2.05× faster |
| integer operator.power | 3 elements, int64 | 264.9 | 128.9 | 2.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,100.0 | 5,400.0 | 2.06× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,850.0 | 900.0 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,400.0 | 5,050.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,300.0 | 5,000.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,650.0 | 2.06× faster |
| integer operator.subtract | 3 elements, int64 | 277.7 | 134.7 | 2.06× faster |
| tan | 3 elements | 233.8 | 113.4 | 2.06× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| exp | 1,024 elements | 3,101.7 | 1,503.3 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,550.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,550.0 | 2.06× faster |
| bitwise not | 3 elements | 222.4 | 107.7 | 2.06× faster |
| integer remainder | 3 elements, int64 | 248.8 | 120.3 | 2.07× faster |
| integer mod | 3 elements, int64 | 247.0 | 119.3 | 2.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| integer less | 3 elements, int64 | 249.0 | 120.2 | 2.07× faster |
| sign | 3 elements | 230.2 | 111.1 | 2.07× faster |
| negative | 1,024 elements | 406.9 | 196.3 | 2.07× faster |
| integer operator.multiply | 3 elements, int64 | 276.6 | 133.4 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| expm1 | 1,024 elements | 3,525.0 | 1,695.2 | 2.08× faster |
| invert | 3 elements | 227.8 | 109.5 | 2.08× faster |
| integer greater | 3 elements, int64 | 248.2 | 119.3 | 2.08× faster |
| sign | 1,024 elements | 695.0 | 334.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| integer positive | 3 elements, int64 | 229.4 | 110.0 | 2.09× faster |
| 3D vector component-wise division | pre-existing rows | 280.2 | 134.1 | 2.09× faster |
| integer negative | 3 elements, int64 | 229.5 | 109.3 | 2.10× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 417.7 | 198.9 | 2.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 417.7 | 198.9 | 2.10× faster |
| operator.floordiv | 3 elements | 270.5 | 128.7 | 2.10× faster |
| 2D vector component-wise division | pre-existing rows | 280.0 | 133.2 | 2.10× faster |
| integer equal | 3 elements, int64 | 245.6 | 116.8 | 2.10× faster |
| integer operator.negative | 1,024 elements, int64 | 405.1 | 192.6 | 2.10× faster |
| positive | 3 elements | 231.6 | 110.1 | 2.10× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 17,050.0 | 8,100.0 | 2.10× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 950.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 950.0 | 2.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 4,700.0 | 2.11× faster |
| absolute | 1,024 elements | 417.5 | 197.9 | 2.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 900.0 | 2.11× faster |
| integer operator.add | 3 elements, int64 | 285.0 | 134.9 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,300.0 | 4,400.0 | 2.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,300.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 1,300.0 | 2.12× faster |
| integer abs | 3 elements, int64 | 227.3 | 107.4 | 2.12× faster |
| right shift | 1,024 elements | 556.4 | 262.2 | 2.12× faster |
| integer maximum | 3 elements, int64 | 248.5 | 117.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| negative | 3 elements | 233.8 | 110.0 | 2.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 470.0 | 2.13× faster |
| integer greater equal | 3 elements, int64 | 250.6 | 117.6 | 2.13× faster |
| floor | 1,024 elements | 402.0 | 188.5 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,123.1 | 994.4 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 1,100.0 | 2.14× faster |
| integer absolute | 3 elements, int64 | 227.4 | 106.4 | 2.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 2,100.0 | 2.14× faster |
| integer operator.equal | 3 elements, int64 | 251.9 | 117.4 | 2.15× faster |
| logical or | 1,024 elements | 771.4 | 359.1 | 2.15× faster |
| Array method: max | 1,024 elements | 505.9 | 235.3 | 2.15× faster |
| sqrt | 3 elements | 225.8 | 105.0 | 2.15× faster |
| size | 1,024 elements | 198.4 | 92.2 | 2.15× faster |
| unique: return counts | 512 elements | 7,085.0 | 3,290.0 | 2.15× faster |
| minimum | 3 elements | 256.7 | 119.2 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| integer minimum | 3 elements, int64 | 250.6 | 116.3 | 2.15× faster |
| integer less equal | 3 elements, int64 | 251.9 | 116.8 | 2.16× faster |
| rint | 3 elements | 234.0 | 108.3 | 2.16× faster |
| operator.xor | 3 elements | 279.1 | 129.1 | 2.16× faster |
| left shift | 1,024 elements | 526.0 | 243.3 | 2.16× faster |
| ceil | 1,024 elements | 399.6 | 184.7 | 2.16× faster |
| integer operator.greater | 3 elements, int64 | 250.5 | 115.7 | 2.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| integer not equal | 3 elements, int64 | 252.3 | 116.4 | 2.17× faster |
| tan | 1,024 elements | 4,232.7 | 1,950.9 | 2.17× faster |
| copysign | 3 elements | 247.0 | 113.8 | 2.17× faster |
| less equal | 3 elements | 259.9 | 119.6 | 2.17× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,630.0 | 750.0 | 2.17× faster |
| size | 3 elements | 199.4 | 91.7 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| maximum | 3 elements | 252.4 | 115.9 | 2.18× faster |
| Output reuse: stack | 512 × 3, float64 | 4,942.3 | 2,268.9 | 2.18× faster |
| less | 3 elements | 261.4 | 120.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,300.0 | 4,700.0 | 2.19× faster |
| operator.left shift | 3 elements | 275.9 | 125.7 | 2.19× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,968.4 | 1,352.4 | 2.19× faster |
| greater | 3 elements | 257.5 | 117.3 | 2.20× faster |
| abs | 3 elements | 235.2 | 107.0 | 2.20× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.6 | 124.0 | 2.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,900.0 | 4,500.0 | 2.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,200.0 | 999.9 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,300.0 | 1,950.0 | 2.21× faster |
| integer divide | 1,024 elements, int64 | 1,226.5 | 555.1 | 2.21× faster |
| Array method: min | 1,024 elements | 541.4 | 245.0 | 2.21× faster |
| integer true divide | 1,024 elements, int64 | 1,227.9 | 555.5 | 2.21× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 950.0 | 2.21× faster |
| 3D vector absolute value | pre-existing rows | 236.1 | 106.8 | 2.21× faster |
| equal | 3 elements | 294.1 | 132.9 | 2.21× faster |
| integer operator.remainder | 3 elements, int64 | 263.2 | 118.5 | 2.22× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,000.0 | 900.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| operator.right shift | 1,024 elements | 575.1 | 257.7 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,950.0 | 4,900.0 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,950.0 | 4,900.0 | 2.23× faster |
| greater equal | 3 elements | 256.6 | 114.8 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 4,200.0 | 2.24× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 467.4 | 208.8 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,000.0 | 4,900.0 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 276.5 | 123.0 | 2.25× faster |
| interp.periodic | 1,024 elements | 21,136.7 | 9,400.2 | 2.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,800.0 | 4,800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| absolute | 3 elements | 236.8 | 105.1 | 2.25× faster |
| 2D vector unary plus | pre-existing rows | 260.8 | 115.6 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 5,800.0 | 2.26× faster |
| 2D vector absolute value | pre-existing rows | 232.8 | 103.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,150.0 | 2.26× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 472.4 | 208.8 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,300.0 | 1,900.0 | 2.26× faster |
| integer operator.less | 3 elements, int64 | 272.8 | 120.5 | 2.26× faster |
| operator.left shift | 1,024 elements | 546.5 | 241.3 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,700.0 | 5,600.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 272.7 | 119.9 | 2.27× faster |
| integer operator.invert | 3 elements, int64 | 243.3 | 106.9 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,700.0 | 4,700.0 | 2.28× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 900.0 | 2.28× faster |
| integer positive | 1,024 elements, int64 | 444.7 | 195.1 | 2.28× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,133.7 | 497.2 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,500.0 | 4,600.0 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 477.3 | 208.8 | 2.29× faster |
| Output reuse: left shift | 8 × 3, int64 | 477.4 | 208.8 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,548.9 | 2,426.4 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| integer operator.less equal | 3 elements, int64 | 276.7 | 120.6 | 2.29× faster |
| fmin.different | 3 elements | 240.5 | 104.8 | 2.29× faster |
| pow | 3 elements | 261.8 | 113.9 | 2.30× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,850.0 | 800.0 | 2.31× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 950.0 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,000.0 | 4,750.0 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,400.0 | 1,900.0 | 2.32× faster |
| integer operator.negative | 3 elements, int64 | 240.2 | 103.7 | 2.32× faster |
| Output reuse: positive | 512 × 3, float64 | 760.8 | 328.1 | 2.32× faster |
| floor | 3 elements | 231.7 | 99.9 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,800.0 | 2,500.0 | 2.32× faster |
| 3D vector unary plus | pre-existing rows | 259.9 | 112.0 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 447.2 | 192.7 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 447.1 | 192.2 | 2.33× faster |
| vstack | 3 elements | 1,158.7 | 497.1 | 2.33× faster |
| Output reuse: power | 512 × 3, float64 | 9,626.0 | 4,126.8 | 2.33× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 556.8 | 238.7 | 2.33× faster |
| Arguments: tobytes order | 512 × 3, float64 | 765.7 | 328.2 | 2.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 5,100.0 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 899.9 | 2.33× faster |
| Output reuse: right shift | 8 × 3, int64 | 477.4 | 203.9 | 2.34× faster |
| not equal | 3 elements | 266.8 | 113.8 | 2.34× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,050.0 | 1,300.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,500.0 | 4,900.0 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 8,450.0 | 3,600.0 | 2.35× faster |
| round.decimals | 3 elements | 1,447.8 | 616.6 | 2.35× faster |
| power | 3 elements | 269.9 | 114.9 | 2.35× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| integer operator.positive | 3 elements, int64 | 249.6 | 106.2 | 2.35× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,433.8 | 2,734.7 | 2.35× faster |
| integer operator.not equal | 3 elements, int64 | 280.5 | 119.2 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,300.0 | 4,800.0 | 2.35× faster |
| integer operator.absolute | 3 elements, int64 | 249.6 | 106.0 | 2.35× faster |
| arccos | 1,024 elements | 4,092.7 | 1,737.9 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,300.0 | 1,400.0 | 2.36× faster |
| ceil | 3 elements | 230.5 | 97.7 | 2.36× faster |
| unravel index | 3 elements | 515.4 | 217.5 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| reshape | 1,024 elements | 519.5 | 218.9 | 2.37× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 4,550.0 | 2.37× faster |
| in-place floor divide | 1,024 elements | 1,889.5 | 796.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,050.0 | 2.38× faster |
| diagonal | 1 × 3 | 453.7 | 190.5 | 2.38× faster |
| bitwise invert | 1,024 elements | 440.4 | 184.9 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,150.0 | 5,100.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,100.0 | 4,650.0 | 2.39× faster |
| Array method: prod | 3 elements | 420.6 | 176.1 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,296.7 | 542.5 | 2.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,600.0 | 7,350.0 | 2.39× faster |
| operator.right shift | 3 elements | 289.7 | 120.8 | 2.40× faster |
| Array protocol: pickle | 3 int64 elements | 4,452.6 | 1,856.2 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| Output reuse: copysign | 512 × 3, float64 | 954.6 | 397.7 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,650.0 | 4,850.0 | 2.40× faster |
| result type | 1,024 elements | 193.3 | 80.4 | 2.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,850.0 | 1,600.0 | 2.41× faster |
| Array method: min | 3 elements | 399.7 | 165.7 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,611.0 | 666.3 | 2.42× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,110.0 | 870.0 | 2.43× faster |
| invert | 1,024 elements | 457.9 | 188.7 | 2.43× faster |
| frombuffer | 1,024 elements | 187.6 | 77.3 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,300.0 | 4,650.0 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 466.7 | 191.5 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 469.0 | 192.2 | 2.44× faster |
| bitwise not | 1,024 elements | 457.7 | 187.5 | 2.44× faster |
| diag | 3 elements | 700.0 | 286.7 | 2.44× faster |
| arange | 3 elements | 292.3 | 119.7 | 2.44× faster |
| 3D vector negation | pre-existing rows | 266.1 | 108.9 | 2.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,400.0 | 1,800.0 | 2.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,118.7 | 457.4 | 2.45× faster |
| eye | 2 × 2 | 656.6 | 267.7 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| frombuffer | 3 elements | 187.6 | 76.3 | 2.46× faster |
| nonzero | 3 elements | 365.5 | 148.6 | 2.46× faster |
| around.decimals | 3 elements | 1,484.7 | 603.2 | 2.46× faster |
| count nonzero | 3 elements | 191.5 | 77.8 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 686.2 | 278.5 | 2.46× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,450.0 | 1,400.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 1,400.0 | 2.46× faster |
| vstack | 1,024 elements | 1,532.7 | 620.7 | 2.47× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| result type | 3 elements | 195.2 | 78.9 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,150.0 | 4,100.0 | 2.48× faster |
| 2D vector negation | pre-existing rows | 261.7 | 105.7 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,100.0 | 1,650.0 | 2.48× faster |
| integer operator.invert | 1,024 elements, int64 | 476.1 | 191.5 | 2.49× faster |
| Output reuse: log | 512 × 3, float64 | 5,295.3 | 2,128.0 | 2.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,450.0 | 5,000.0 | 2.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 999.9 | 2.50× faster |
| copysign | 1,024 elements | 693.5 | 276.9 | 2.50× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,305.2 | 2,118.1 | 2.50× faster |
| log2 | 1,024 elements | 3,412.3 | 1,352.7 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,850.0 | 3,900.0 | 2.53× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,400.0 | 950.0 | 2.53× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 950.0 | 2.53× faster |
| hypot | 1,024 elements | 3,990.8 | 1,579.0 | 2.53× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,650.0 | 5,400.0 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,300.0 | 1,700.0 | 2.53× faster |
| cos | 1,024 elements | 4,075.3 | 1,608.4 | 2.53× faster |
| trace | 32 × 32 | 654.6 | 258.3 | 2.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,083.9 | 427.6 | 2.53× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,065.0 | 420.0 | 2.54× faster |
| unravel index | 1,024 elements | 1,790.0 | 705.9 | 2.54× faster |
| log | 1,024 elements | 3,437.3 | 1,354.2 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,900.0 | 3,500.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| Array method: max | 3 elements | 401.8 | 157.8 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,700.0 | 4,200.0 | 2.55× faster |
| divmod | 1,024 elements | 5,344.2 | 2,094.7 | 2.55× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,850.0 | 1,900.0 | 2.55× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 280.9 | 109.8 | 2.56× faster |
| column stack | 3 elements | 1,102.9 | 430.8 | 2.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| full | 1,024 elements | 620.2 | 241.8 | 2.56× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,155.0 | 450.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| diag | 32 elements | 863.1 | 335.5 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,000.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,350.0 | 1,300.0 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,050.0 | 3,500.0 | 2.59× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,461.3 | 4,042.3 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,350.0 | 2.59× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,100.0 | 3,500.0 | 2.60× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,100.0 | 3,500.0 | 2.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,200.0 | 2,000.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| shape | 3 elements | 183.0 | 70.3 | 2.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,250.0 | 2,400.0 | 2.60× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,476.7 | 566.8 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 1,300.0 | 2.62× faster |
| int64 | scalar 3 | 188.1 | 71.8 | 2.62× faster |
| shape | 1,024 elements | 185.5 | 70.8 | 2.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 950.0 | 2.63× faster |
| reshape | 3 elements | 517.0 | 196.4 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| int64 | scalar 1,024 | 190.1 | 71.8 | 2.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,600.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 4,100.0 | 2.66× faster |
| frombuffer.offset | 1,024 elements | 354.7 | 133.2 | 2.66× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,511.5 | 566.9 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| sin out | 512 elements | 2,320.0 | 870.0 | 2.67× faster |
| arctan2 | 1,024 elements | 7,692.2 | 2,884.1 | 2.67× faster |
| sinh | 1,024 elements | 6,415.4 | 2,404.7 | 2.67× faster |
| intp | scalar 1,024 | 189.6 | 70.8 | 2.68× faster |
| searchsorted | 1,024 elements | 8,481.2 | 3,165.0 | 2.68× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| Output reuse: logical not | 512 × 3, float64 | 855.2 | 318.2 | 2.69× faster |
| transpose | 16 × 64 | 311.1 | 115.7 | 2.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,450.0 | 2.69× faster |
| divmod | 3 elements | 596.8 | 221.7 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,600.0 | 2.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,050.0 | 1,500.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| Arguments: index range | 512 × 3, float64 | 16,596.9 | 6,140.6 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,800.0 | 5,100.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,800.0 | 5,100.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,350.0 | 5,300.0 | 2.71× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,776.3 | 2,868.9 | 2.71× faster |
| diagonal | 32 × 32 | 467.7 | 172.5 | 2.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,600.0 | 3,900.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,775.1 | 3,589.9 | 2.72× faster |
| Output reuse: stack | 8 × 3, float64 | 1,625.9 | 596.7 | 2.72× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.3 | 308.3 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,690.0 | 620.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| array equiv | 3 elements | 1,022.1 | 374.4 | 2.73× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 1,300.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,550.0 | 1,300.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,200.0 | 5,200.0 | 2.73× faster |
| Output reuse: clip | 8 × 3, float64 | 1,412.1 | 517.1 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 5,897.0 | 2,157.9 | 2.73× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| transpose | 1 × 3 | 315.1 | 114.7 | 2.75× faster |
| sin | 1,024 elements | 3,831.0 | 1,394.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| in-place mod | 1,024 elements | 2,188.0 | 795.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,300.0 | 4,100.0 | 2.76× faster |
| Arguments: unique equal nan | 512 elements | 6,404.1 | 2,317.0 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 3,900.0 | 2.77× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,147.9 | 775.6 | 2.77× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,506.0 | 904.9 | 2.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,900.0 | 6,100.0 | 2.77× faster |
| Arguments: interp period | 512 elements | 8,537.1 | 3,077.7 | 2.77× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,500.0 | 2,700.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 900.0 | 2.78× faster |
| sort | 3 elements, non-monotonic | 564.8 | 203.1 | 2.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,850.0 | 2,100.0 | 2.79× faster |
| array equiv | 1,024 elements | 1,273.4 | 456.7 | 2.79× faster |
| full like | 1,024 elements | 735.4 | 263.3 | 2.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,734.7 | 974.5 | 2.81× faster |
| repeat | 1,024 elements | 1,811.4 | 645.2 | 2.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 9,000.0 | 3,200.0 | 2.81× faster |
| arange | 1,024 elements | 572.2 | 203.4 | 2.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,270.0 | 805.0 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,050.0 | 2,500.0 | 2.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| array equal | 3 elements | 759.9 | 268.7 | 2.83× faster |
| array equal | 1,024 elements | 1,022.6 | 361.5 | 2.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 900.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,100.5 | 1,800.0 | 2.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,800.0 | 4,500.0 | 2.84× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,300.0 | 2.85× faster |
| integer pow | 1,024 elements, int64 | 1,296.5 | 455.1 | 2.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,750.0 | 4,100.0 | 2.87× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,113.8 | 387.8 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| eye | 32 × 32 | 942.8 | 327.6 | 2.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 1,300.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,250.5 | 2.89× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,600.0 | 900.0 | 2.89× faster |
| normalize | 1,024 elements | 1,674.8 | 578.8 | 2.89× faster |
| random.randint | 1,024 elements | 7,975.9 | 2,748.9 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,699.2 | 1,272.9 | 2.91× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,800.0 | 3,700.0 | 2.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,930.0 | 660.0 | 2.92× faster |
| integer power | 1,024 elements, int64 | 1,291.3 | 441.2 | 2.93× faster |
| integer operator.power | 1,024 elements, int64 | 1,327.9 | 453.6 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,200.0 | 2.93× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,305.0 | 445.0 | 2.93× faster |
| bool | scalar 3 | 183.1 | 62.4 | 2.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 399.6 | 136.1 | 2.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| Array method: any | 3 elements | 682.0 | 232.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,050.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,050.0 | 2.95× faster |
| ix  | 1,024 elements | 1,951.0 | 660.5 | 2.95× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,010.0 | 680.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,300.0 | 3.00× faster |
| where(condition): 2d | 512 × 2 | 4,200.0 | 1,400.0 | 3.00× faster |
| bool | scalar 1,024 | 188.1 | 62.4 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,200.0 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,050.0 | 3.02× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,024.3 | 338.1 | 3.03× faster |
| fliplr | 3 elements | 275.2 | 90.7 | 3.03× faster |
| Arguments: take clip | 8 × 3, float64 | 845.3 | 278.4 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 1,300.0 | 3.04× faster |
| 2D vector addition | indexed row, tuple as left operand | 541.3 | 178.1 | 3.04× faster |
| squeeze | 1 × 3 | 235.3 | 77.3 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,050.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,050.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,050.0 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,050.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,198.3 | 392.8 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,000.0 | 3,600.0 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 3,600.0 | 3.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,085.0 | 680.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,750.0 | 2,200.0 | 3.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,750.0 | 2,200.0 | 3.07× faster |
| Arguments: take wrap | 8 × 3, float64 | 855.2 | 278.4 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,650.0 | 2,800.0 | 3.09× faster |
| positive | 1,024 elements | 610.0 | 197.3 | 3.09× faster |
| fliplr | 1,024 elements | 277.7 | 89.8 | 3.09× faster |
| Array method: sum | 1,024 elements | 566.5 | 182.9 | 3.10× faster |
| 3D vector addition | indexed row, tuple as left operand | 560.2 | 180.8 | 3.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| stack | 1,024 elements | 1,831.6 | 590.4 | 3.10× faster |
| frombuffer.offset | 3 elements | 353.7 | 113.7 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,715.0 | 550.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 1,200.0 | 3.12× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,500.0 | 800.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 799.9 | 3.13× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 545.2 | 174.4 | 3.13× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 533.3 | 170.1 | 3.14× faster |
| 2D vector addition | indexed row, tuple as right operand | 545.6 | 173.8 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,850.0 | 4,400.0 | 3.15× faster |
| vecdot | 3 elements | 358.2 | 113.7 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,300.0 | 3.15× faster |
| ones | 1,024 elements | 788.2 | 249.3 | 3.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,050.0 | 3.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| nanmin | 1,024 elements, finite/NaN | 1,661.8 | 521.8 | 3.18× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,062.2 | 1,272.9 | 3.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,980.0 | 620.0 | 3.19× faster |
| outer | 1,024 elements | 6,190.5 | 1,937.5 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,150.0 | 3,800.0 | 3.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 541.2 | 169.1 | 3.20× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 556.8 | 173.9 | 3.20× faster |
| trace | 1 × 3 | 692.0 | 215.9 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 730.0 | 3.21× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 549.6 | 171.4 | 3.21× faster |
| nanmax | 1,024 elements, finite/NaN | 1,668.8 | 519.4 | 3.21× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 735.8 | 228.7 | 3.22× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 552.9 | 171.7 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 900.0 | 3.22× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 545.1 | 169.0 | 3.23× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 548.4 | 170.0 | 3.23× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,123.1 | 656.4 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,600.0 | 4,200.0 | 3.24× faster |
| identity | 32 × 32 | 1,329.7 | 409.3 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 1,350.0 | 3.26× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 564.7 | 173.2 | 3.26× faster |
| Array method: any | 1,024 elements | 775.8 | 237.5 | 3.27× faster |
| 3D vector addition | indexed row, tuple as right operand | 563.1 | 172.3 | 3.27× faster |
| Output reuse: argmax | 8 × 3, float64 | 845.3 | 258.6 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 564.3 | 172.3 | 3.28× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,603.5 | 1,710.4 | 3.28× faster |
| broadcast shapes | 1,024 elements | 774.3 | 236.3 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 4,750.0 | 3.28× faster |
| Arguments: index range | 8 × 3, float64 | 1,372.3 | 417.7 | 3.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 700.0 | 3.29× faster |
| Output reuse: argmin | 8 × 3, float64 | 850.3 | 258.5 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,950.0 | 1,200.0 | 3.29× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 561.4 | 170.2 | 3.30× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 562.9 | 170.1 | 3.31× faster |
| broadcast arrays | 1,024 elements | 784.3 | 236.8 | 3.31× faster |
| Array method: sum | 3 elements | 396.4 | 119.4 | 3.32× faster |
| isneginf | 1,024 elements | 1,025.6 | 308.6 | 3.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,592.4 | 2,277.2 | 3.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 710.0 | 3.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,350.0 | 1,300.0 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 1,250.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| Array method: prod | 1,024 elements | 1,423.8 | 422.6 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,700.0 | 3.38× faster |
| integer remainder | 1,024 elements, int64 | 1,537.3 | 454.3 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| argmax | 1,024 elements | 965.4 | 284.9 | 3.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 900.0 | 3.39× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,183.4 | 348.0 | 3.40× faster |
| matmul | 3 elements | 481.6 | 141.6 | 3.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,940.0 | 570.0 | 3.40× faster |
| broadcast arrays | 3 elements | 807.7 | 237.3 | 3.40× faster |
| flatnonzero | 3 elements | 684.1 | 200.9 | 3.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,950.0 | 1,450.0 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| integer mod | 1,024 elements, int64 | 1,545.3 | 452.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 700.0 | 3.43× faster |
| diff | 1,024 elements | 1,516.2 | 440.3 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| integer operator.matmul | 3 elements, int64 | 433.0 | 125.7 | 3.44× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,690.0 | 490.0 | 3.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 4,800.0 | 3.46× faster |
| moveaxis | 16 × 64 | 2,042.7 | 590.3 | 3.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,500.0 | 1,300.0 | 3.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,034.1 | 298.3 | 3.47× faster |
| Arguments: full like shape | 8 × 3, float64 | 865.2 | 248.6 | 3.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,050.0 | 1,450.0 | 3.48× faster |
| Arguments: fromiter count | 512 Python integers | 7,070.3 | 2,028.6 | 3.49× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,565.0 | 447.7 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 700.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| nonzero | 1,024 elements | 1,988.4 | 567.4 | 3.50× faster |
| linspace: dtype=float64 | 512 samples | 3,160.0 | 900.0 | 3.51× faster |
| cumprod | 1,024 elements | 3,897.9 | 1,109.2 | 3.51× faster |
| random.rand | 3 elements | 396.6 | 112.8 | 3.52× faster |
| Arguments: ones like shape | 8 × 3, float64 | 875.1 | 248.6 | 3.52× faster |
| mod | 1,024 elements | 4,259.3 | 1,209.8 | 3.52× faster |
| intp | scalar 3 | 214.5 | 60.9 | 3.52× faster |
| squared distance | 1,024 elements | 1,187.0 | 336.4 | 3.53× faster |
| diff | 3 elements | 1,248.0 | 353.5 | 3.53× faster |
| Array protocol: iter | 3 int64 elements | 545.6 | 154.4 | 3.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,300.0 | 3.54× faster |
| all | 1,024 elements | 1,378.6 | 389.1 | 3.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| moveaxis | 1 × 3 | 2,073.6 | 584.3 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 7,227.5 | 2,035.5 | 3.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,745.0 | 490.0 | 3.56× faster |
| take | 3 elements | 641.6 | 180.1 | 3.56× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 461.5 | 129.4 | 3.57× faster |
| Output reuse: round | 512 × 3, float64 | 994.4 | 278.5 | 3.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 950.0 | 3.58× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,034.2 | 288.4 | 3.59× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,392.2 | 387.9 | 3.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| log10 | 1,024 elements | 5,095.1 | 1,413.5 | 3.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,965.0 | 545.0 | 3.61× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 452.5 | 125.2 | 3.61× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,402.1 | 387.8 | 3.62× faster |
| stack | 3 elements | 1,383.0 | 382.4 | 3.62× faster |
| ravel multi index | 3 elements | 626.6 | 173.1 | 3.62× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 535.0 | 3.63× faster |
| where | 3 elements | 505.8 | 139.4 | 3.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,670.0 | 460.0 | 3.63× faster |
| Array protocol: repr | 1,024 int64 elements | 19,011.0 | 5,234.2 | 3.63× faster |
| 2D vector addition | existing row, tuple as right operand | 462.3 | 127.1 | 3.64× faster |
| radians | 1,024 elements | 1,080.7 | 296.9 | 3.64× faster |
| Output reuse: radians | 512 × 3, float64 | 1,486.6 | 407.7 | 3.65× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 466.3 | 127.8 | 3.65× faster |
| 2D vector subtraction | existing row, tuple as left operand | 462.7 | 126.6 | 3.65× faster |
| linalg.norm | 1,024 elements | 1,108.4 | 303.1 | 3.66× faster |
| ones like | 1,024 elements | 895.5 | 244.8 | 3.66× faster |
| 2D vector subtraction | existing row, tuple as right operand | 465.1 | 126.9 | 3.67× faster |
| fromiter | 1,024 elements | 12,809.2 | 3,488.3 | 3.67× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 469.6 | 127.8 | 3.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,018.7 | 547.0 | 3.69× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,811.8 | 1,839.7 | 3.70× faster |
| 3D vector addition | existing row, tuple as right operand | 479.2 | 129.2 | 3.71× faster |
| 3D vector subtraction | existing row, tuple as left operand | 474.4 | 127.6 | 3.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| deg2rad | 1,024 elements | 1,121.7 | 300.8 | 3.73× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 480.4 | 128.8 | 3.73× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,969.0 | 527.0 | 3.74× faster |
| Arguments: searchsorted right | 512 elements | 855.2 | 228.7 | 3.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,800.0 | 1,550.0 | 3.74× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 895.0 | 238.7 | 3.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,000.0 | 800.0 | 3.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,950.0 | 520.0 | 3.75× faster |
| where | 1,024 elements | 1,086.5 | 289.7 | 3.75× faster |
| identity | 2 × 2 | 970.8 | 258.3 | 3.76× faster |
| Arguments: searchsorted right | 8 elements | 785.6 | 208.8 | 3.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 2,000.0 | 3.77× faster |
| unique: return index | 512 elements | 7,670.0 | 2,030.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,100.0 | 3,200.0 | 3.78× faster |
| flatnonzero | 1,024 elements | 2,348.9 | 618.8 | 3.80× faster |
| broadcast shapes | 3 elements | 768.8 | 202.4 | 3.80× faster |
| 2D vector addition | existing row, tuple as left operand | 462.8 | 121.6 | 3.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,275.4 | 1,382.2 | 3.82× faster |
| rollaxis | 1 × 3 | 498.6 | 130.6 | 3.82× faster |
| rollaxis | 16 × 64 | 500.6 | 131.1 | 3.82× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,272.9 | 333.2 | 3.82× faster |
| 3D vector addition | existing row, tuple as left operand | 480.8 | 125.7 | 3.82× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,750.2 | 457.5 | 3.83× faster |
| 3D vector subtraction | existing row, tuple as right operand | 486.4 | 127.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| ptp | 1,024 elements | 1,435.9 | 373.9 | 3.84× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,300.0 | 3,200.0 | 3.84× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,600.0 | 3.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| interp | 3 elements | 469.0 | 121.2 | 3.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,440.0 | 370.0 | 3.89× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,987.6 | 1,024.2 | 3.89× faster |
| Array method: all | 3 elements | 612.9 | 157.2 | 3.90× faster |
| bincount | 1,024 elements | 1,122.0 | 287.4 | 3.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,300.0 | 1,100.0 | 3.91× faster |
| Output reuse: logical xor | 8 × 3, float64 | 894.9 | 228.7 | 3.91× faster |
| Output reuse: std | 512 × 3, float64 | 16,348.3 | 4,156.7 | 3.93× faster |
| Output reuse: sum | 512 × 3, float64 | 5,842.2 | 1,481.7 | 3.94× faster |
| linspace: retstep=True | 512 samples | 2,920.0 | 740.0 | 3.95× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,460.0 | 370.0 | 3.95× faster |
| Output reuse: round | 8 × 3, float64 | 805.5 | 203.8 | 3.95× faster |
| Output reuse: logical and | 8 × 3, float64 | 905.0 | 228.7 | 3.96× faster |
| integer operator.true divide | 3 elements, int64 | 530.1 | 133.8 | 3.96× faster |
| integer divide | 3 elements, int64 | 520.6 | 131.0 | 3.97× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,656.5 | 4,181.6 | 3.98× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,350.0 | 3,100.0 | 3.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| integer true divide | 3 elements, int64 | 524.7 | 130.8 | 4.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,730.0 | 430.0 | 4.02× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,353.2 | 4,062.3 | 4.03× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 490.0 | 121.3 | 4.04× faster |
| Arguments: std correction | 512 × 3, float64 | 16,388.0 | 4,022.5 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 485.7 | 119.1 | 4.08× faster |
| expand dims | 3 elements | 1,198.6 | 293.7 | 4.08× faster |
| remainder | 1,024 elements | 4,694.3 | 1,149.2 | 4.08× faster |
| linspace: dtype=bool | 512 samples | 3,475.0 | 850.0 | 4.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,500.0 | 1,100.0 | 4.09× faster |
| broadcast to | 1,024 elements | 1,375.1 | 336.0 | 4.09× faster |
| expand dims | 1,024 elements | 1,192.1 | 290.7 | 4.10× faster |
| ix  | 3 elements | 1,908.2 | 463.9 | 4.11× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,911.2 | 1,675.6 | 4.12× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,272.9 | 308.3 | 4.13× faster |
| Output reuse: logical or | 8 × 3, float64 | 905.0 | 218.8 | 4.14× faster |
| full | 3 elements | 409.8 | 98.7 | 4.15× faster |
| matmul | 1,024 elements | 897.1 | 215.4 | 4.16× faster |
| broadcast to | 3 elements | 1,601.0 | 382.9 | 4.18× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,474.9 | 1,069.0 | 4.19× faster |
| full like | 3 elements | 517.5 | 123.6 | 4.19× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 492.3 | 117.5 | 4.19× faster |
| Output reuse: isneginf | 8 × 3, float64 | 835.3 | 198.9 | 4.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 1,000.0 | 4.20× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 200.0 | 4.20× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,653.9 | 1,103.8 | 4.22× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,227.5 | 527.1 | 4.23× faster |
| 3D vector dot product | pre-existing rows | 370.1 | 87.0 | 4.25× faster |
| dot | 1,024 elements | 707.2 | 165.8 | 4.27× faster |
| interp | 1,024 elements | 2,940.5 | 689.0 | 4.27× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,665.0 | 390.0 | 4.27× faster |
| array split | 3 elements | 3,488.1 | 816.2 | 4.27× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,522.0 | 5,026.9 | 4.28× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,491.7 | 348.1 | 4.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,300.0 | 1,000.0 | 4.30× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,606.7 | 1,998.8 | 4.31× faster |
| linspace: dtype=int64 | 512 samples | 4,190.0 | 970.0 | 4.32× faster |
| isposinf | 1,024 elements | 1,333.2 | 308.6 | 4.32× faster |
| zeros like: dtype=float | 8 elements | 825.0 | 190.0 | 4.34× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,213.2 | 278.5 | 4.36× faster |
| rad2deg | 1,024 elements | 1,073.3 | 246.3 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,000.0 | 2,750.0 | 4.36× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,121.2 | 1,173.4 | 4.36× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 190.0 | 4.37× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,710.0 | 390.0 | 4.38× faster |
| operator.matmul | 3 elements | 374.2 | 85.3 | 4.39× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,491.6 | 338.2 | 4.41× faster |
| meshgrid | two 3-element vectors | 6,639.8 | 1,505.2 | 4.41× faster |
| cumsum | 1,024 elements | 3,807.2 | 862.1 | 4.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,750.0 | 1,300.0 | 4.42× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,842.9 | 1,093.9 | 4.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,900.0 | 6,510.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| hstack | 1,024 elements | 1,482.1 | 333.4 | 4.45× faster |
| Array protocol: iter | 1,024 int64 elements | 21,809.0 | 4,903.2 | 4.45× faster |
| degrees | 1,024 elements | 1,117.5 | 249.9 | 4.47× faster |
| array | 1,024 elements | 17,622.1 | 3,936.1 | 4.48× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,300.0 | 2,300.0 | 4.48× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,300.0 | 2,300.0 | 4.48× faster |
| interp.unordered | 3 elements | 556.3 | 123.7 | 4.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,205.0 | 490.0 | 4.50× faster |
| split | 1,024 elements | 4,415.5 | 979.2 | 4.51× faster |
| zeros like: dtype=bool | 512 elements | 1,040.0 | 230.0 | 4.52× faster |
| distance | 1,024 elements | 1,678.9 | 370.4 | 4.53× faster |
| array split | 1,024 elements | 3,951.3 | 871.0 | 4.54× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,430.0 | 6,470.0 | 4.55× faster |
| Output reuse: mean | 512 × 3, float64 | 6,791.9 | 1,491.6 | 4.55× faster |
| vecdot | 1,024 elements | 730.4 | 160.1 | 4.56× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,987.6 | 865.1 | 4.61× faster |
| around | 1,024 elements | 834.2 | 180.1 | 4.63× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,210.0 | 260.0 | 4.65× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,481.7 | 318.2 | 4.66× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,912.4 | 1,054.0 | 4.66× faster |
| squared length | 1,024 elements | 750.7 | 160.7 | 4.67× faster |
| linspace: endpoint=False | 512 samples | 2,710.0 | 580.0 | 4.67× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,060.0 | 440.0 | 4.68× faster |
| Output reuse: amax | 512 × 3, float64 | 8,169.2 | 1,740.2 | 4.69× faster |
| Output reuse: sum | 8 × 3, float64 | 1,312.6 | 278.5 | 4.71× faster |
| 2D vector cross product | pre-existing rows | 364.6 | 77.3 | 4.72× faster |
| repeat | 3 elements | 564.9 | 119.7 | 4.72× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,690.5 | 358.0 | 4.72× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,080.0 | 440.0 | 4.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,083.9 | 228.7 | 4.74× faster |
| dot | 3 elements | 388.6 | 81.7 | 4.76× faster |
| Array method: mean | 1,024 elements | 1,490.2 | 313.3 | 4.76× faster |
| zeros like: dtype=int | 512 elements | 1,000.0 | 210.0 | 4.76× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,200.0 | 5,500.0 | 4.76× faster |
| 2D vector dot product | pre-existing rows | 414.2 | 86.9 | 4.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 900.0 | 4.78× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,980.4 | 3,341.3 | 4.78× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,670.7 | 348.1 | 4.80× faster |
| prod | 1,024 elements | 1,883.2 | 388.9 | 4.84× faster |
| split | 3 elements | 3,884.5 | 801.7 | 4.85× faster |
| clip | 1,024 elements | 1,737.2 | 358.3 | 4.85× faster |
| Output reuse: take | 512 × 3, float64 | 1,978.9 | 408.0 | 4.85× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,940.0 | 605.0 | 4.86× faster |
| zeros like: dtype=float | 512 elements | 1,000.0 | 205.0 | 4.88× faster |
| operator.matmul | 1,024 elements | 748.3 | 153.2 | 4.88× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,000.0 | 4.90× faster |
| Output reuse: prod | 8 × 3, float64 | 1,272.9 | 258.6 | 4.92× faster |
| Output reuse: amax | 8 × 3, float64 | 1,372.3 | 278.5 | 4.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,450.0 | 900.0 | 4.94× faster |
| Output reuse: all | 8 × 3, float64 | 1,282.8 | 258.5 | 4.96× faster |
| inner | 3 elements | 457.0 | 90.8 | 5.03× faster |
| Arguments: var correction | 512 × 3, float64 | 15,920.7 | 3,162.3 | 5.03× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,380.0 | 5,425.0 | 5.05× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,940.0 | 580.0 | 5.07× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,014.3 | 198.8 | 5.10× faster |
| Output reuse: amin | 8 × 3, float64 | 1,382.3 | 268.5 | 5.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,300.0 | 5.15× faster |
| Array method: mean | 3 elements | 1,299.1 | 251.4 | 5.17× faster |
| Output reuse: var | 512 × 3, float64 | 15,393.7 | 2,973.3 | 5.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 2,200.0 | 5.18× faster |
| argmin | 1,024 elements | 965.4 | 185.6 | 5.20× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,145.0 | 410.0 | 5.23× faster |
| std | 1,024 elements | 5,477.9 | 1,046.2 | 5.24× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,050.0 | 200.0 | 5.25× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,725.3 | 328.2 | 5.26× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,307.7 | 248.6 | 5.26× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,471.8 | 278.4 | 5.29× faster |
| round | 1,024 elements | 1,002.1 | 189.5 | 5.29× faster |
| Output reuse: prod | 512 × 3, float64 | 4,529.6 | 855.2 | 5.30× faster |
| 3D vector squared length | pre-existing rows | 445.6 | 83.9 | 5.31× faster |
| Output reuse: any | 8 × 3, float64 | 1,437.0 | 268.5 | 5.35× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,822.9 | 900.0 | 5.36× faster |
| argwhere | 1,024 elements | 3,525.4 | 655.3 | 5.38× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,765.2 | 328.1 | 5.38× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,233.1 | 228.7 | 5.39× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,330.1 | 984.5 | 5.41× faster |
| 2D vector squared length | pre-existing rows | 447.3 | 82.3 | 5.43× faster |
| squared length | 3 elements | 425.7 | 78.0 | 5.46× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,169.2 | 1,491.7 | 5.48× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,045.0 | 2,925.0 | 5.49× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,590.0 | 470.0 | 5.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,000.0 | 900.0 | 5.56× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,500.0 | 450.0 | 5.56× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,829.1 | 507.2 | 5.58× faster |
| linalg.det | 32 × 32 | 5,779.3 | 1,032.1 | 5.60× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,437.7 | 2,928.5 | 5.61× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,650.8 | 293.3 | 5.63× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,476.1 | 437.6 | 5.66× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,014.3 | 179.0 | 5.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| searchsorted | 3 elements | 563.3 | 98.8 | 5.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,500.0 | 1,300.0 | 5.77× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 220.0 | 5.77× faster |
| diagflat | 32 elements | 2,271.1 | 392.9 | 5.78× faster |
| ravel multi index | 1,024 elements | 3,734.7 | 645.6 | 5.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| inner | 1,024 elements | 1,043.2 | 178.1 | 5.86× faster |
| amin | 1,024 elements | 1,155.5 | 196.7 | 5.87× faster |
| amax | 1,024 elements | 1,161.7 | 196.1 | 5.92× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,916.2 | 1,163.5 | 5.94× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,665.7 | 278.4 | 5.98× faster |
| argmin | 3 elements | 701.5 | 117.2 | 5.99× faster |
| argmax | 3 elements | 741.9 | 123.2 | 6.02× faster |
| Array protocol: contains | 1,024 int64 elements | 1,193.4 | 197.5 | 6.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,050.0 | 1,000.0 | 6.05× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,845.0 | 470.0 | 6.05× faster |
| Arguments: unique options | 512 elements | 14,841.8 | 2,446.3 | 6.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,879.4 | 308.3 | 6.10× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 1,000.0 | 6.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| hstack | 3 elements | 1,005.4 | 163.9 | 6.13× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,230.0 | 200.0 | 6.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,400.0 | 1,200.0 | 6.17× faster |
| isclose | 1,024 elements | 9,360.5 | 1,513.7 | 6.18× faster |
| isneginf | 3 elements | 775.8 | 125.1 | 6.20× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,735.0 | 440.0 | 6.22× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,200.0 | 1,800.0 | 6.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,500.0 | 1,200.0 | 6.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,680.5 | 268.5 | 6.26× faster |
| outer | 3 elements | 1,077.5 | 172.0 | 6.26× faster |
| unique: return index | 8 elements | 2,635.0 | 420.0 | 6.27× faster |
| determinant | 32 × 32 | 6,295.1 | 1,001.4 | 6.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,300.0 | 1,000.0 | 6.30× faster |
| diagflat | 3 elements | 2,068.6 | 324.6 | 6.37× faster |
| around | 3 elements | 660.0 | 103.3 | 6.39× faster |
| random.uniform | 3 elements | 974.8 | 152.2 | 6.40× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,200.0 | 1,900.0 | 6.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,000.0 | 6.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,000.0 | 6.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 950.0 | 6.53× faster |
| ones | 3 elements | 617.7 | 94.3 | 6.55× faster |
| argsort | 3 elements, non-monotonic | 775.3 | 118.2 | 6.56× faster |
| tile | 1,024 elements | 1,948.5 | 296.7 | 6.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,900.0 | 1,200.0 | 6.58× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,200.0 | 1,700.0 | 6.59× faster |
| ones like | 3 elements | 678.1 | 102.7 | 6.60× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,720.0 | 410.0 | 6.63× faster |
| sum | 1,024 elements | 1,249.5 | 186.8 | 6.69× faster |
| linspace: dtype=int64 | 8 samples | 3,150.0 | 470.0 | 6.70× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,360.0 | 1,540.0 | 6.73× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,740.2 | 258.6 | 6.73× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,040.0 | 450.0 | 6.76× faster |
| any | 3 elements | 1,125.3 | 165.5 | 6.80× faster |
| zeros like | 1,024 elements | 979.0 | 142.9 | 6.85× faster |
| ptp | 3 elements | 1,208.1 | 175.5 | 6.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,160.0 | 1,470.0 | 6.91× faster |
| linspace: retstep=True | 8 samples | 2,490.0 | 360.0 | 6.92× faster |
| linspace: dtype=float64 | 8 samples | 2,780.0 | 400.0 | 6.95× faster |
| Output reuse: amin | 512 × 3, float64 | 8,571.9 | 1,233.1 | 6.95× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,797.5 | 826.0 | 7.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,325.0 | 1,470.0 | 7.02× faster |
| prod | 3 elements | 899.5 | 126.6 | 7.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 800.0 | 7.12× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,935.5 | 1,113.7 | 7.13× faster |
| round | 3 elements | 775.5 | 108.6 | 7.14× faster |
| linspace: dtype=bool | 8 samples | 2,945.0 | 410.0 | 7.18× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,705.0 | 1,755.0 | 7.24× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,180.1 | 300.0 | 7.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 8,000.0 | 1,100.0 | 7.27× faster |
| linspace: endpoint=False | 8 samples | 2,340.0 | 320.0 | 7.31× faster |
| zeros like | 3 elements | 751.5 | 102.7 | 7.32× faster |
| linspace | 1,024 elements | 3,126.4 | 424.2 | 7.37× faster |
| squared distance | 3 elements | 652.5 | 86.9 | 7.51× faster |
| allclose | 1,024 elements | 10,580.6 | 1,401.9 | 7.55× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,427.1 | 188.9 | 7.55× faster |
| 3D vector squared distance | pre-existing rows | 666.6 | 88.2 | 7.56× faster |
| any | 1,024 elements | 1,252.0 | 165.0 | 7.59× faster |
| 2D vector squared distance | pre-existing rows | 664.7 | 87.2 | 7.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,735.0 | 3,475.0 | 7.69× faster |
| Output reuse: mean | 8 × 3, float64 | 2,157.9 | 278.4 | 7.75× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,785.0 | 228.7 | 7.80× faster |
| Arguments: interp period | 8 elements | 5,444.4 | 686.2 | 7.93× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,400.0 | 800.0 | 8.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,440.0 | 420.0 | 8.19× faster |
| cumsum | 3 elements | 965.3 | 116.7 | 8.27× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,590.0 | 190.0 | 8.37× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,665.6 | 198.9 | 8.37× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,700.0 | 800.0 | 8.38× faster |
| nansum | 1,024 elements, finite/NaN | 4,045.1 | 480.1 | 8.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,935.0 | 3,070.0 | 8.45× faster |
| indices | 2 × 2 | 1,544.6 | 182.6 | 8.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 16,125.0 | 1,900.0 | 8.49× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,205.0 | 3,295.0 | 8.56× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,450.1 | 3,315.0 | 8.58× faster |
| interp.periodic | 3 elements | 4,865.2 | 562.8 | 8.64× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,905.0 | 220.0 | 8.66× faster |
| 2D vector length (norm) | pre-existing rows | 831.5 | 95.6 | 8.70× faster |
| cumprod | 3 elements | 1,075.5 | 123.6 | 8.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,945.0 | 2,980.0 | 8.71× faster |
| 3D vector length (norm) | pre-existing rows | 843.9 | 95.8 | 8.81× faster |
| unique with inverse indices | 8 elements, int64, reversed | 7,050.0 | 800.0 | 8.81× faster |
| amin | 3 elements | 1,031.4 | 116.7 | 8.84× faster |
| amax | 3 elements | 1,035.1 | 115.6 | 8.95× faster |
| isposinf | 3 elements | 967.3 | 107.7 | 8.98× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,515.0 | 2,950.0 | 8.99× faster |
| fabs | 1,024 elements | 1,802.9 | 199.4 | 9.04× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,355.0 | 260.0 | 9.06× faster |
| interp.unordered | 1,024 elements | 41,837.0 | 4,604.3 | 9.09× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,470.0 | 3,020.0 | 9.10× faster |
| sum | 3 elements | 1,068.4 | 115.8 | 9.23× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,665.0 | 288.4 | 9.24× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,805.0 | 2,995.0 | 9.28× faster |
| mean | 1,024 elements | 1,754.0 | 188.5 | 9.31× faster |
| clip | 3 elements | 1,415.1 | 150.0 | 9.43× faster |
| 2D vector distance | pre-existing rows | 1,123.0 | 117.8 | 9.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,505.0 | 890.0 | 9.56× faster |
| linalg.norm | 3 elements | 757.5 | 79.0 | 9.59× faster |
| mean | 3 elements | 1,545.1 | 158.1 | 9.77× faster |
| 3D vector distance | pre-existing rows | 1,135.7 | 116.0 | 9.79× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,635.2 | 268.5 | 9.81× faster |
| roll | 1,024 elements | 4,125.8 | 414.8 | 9.95× faster |
| Output reuse: any | 512 × 3, float64 | 4,847.9 | 482.3 | 10.05× faster |
| Output reuse: std | 8 × 3, float64 | 5,041.7 | 497.2 | 10.14× faster |
| cross | 1,024 × 3 | 16,491.8 | 1,621.7 | 10.17× faster |
| all | 3 elements | 1,207.1 | 118.2 | 10.21× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,835.8 | 1,631.4 | 10.32× faster |
| Output reuse: var | 8 × 3, float64 | 4,728.5 | 457.5 | 10.34× faster |
| distance | 3 elements | 1,106.8 | 101.9 | 10.86× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,984.6 | 1,429.3 | 11.18× faster |
| normalize | 3 elements | 1,172.2 | 104.8 | 11.19× faster |
| nansum | 3 elements, finite/NaN | 2,161.9 | 191.5 | 11.29× faster |
| Output reuse: all | 512 × 3, float64 | 5,091.4 | 442.6 | 11.50× faster |
| determinant | 3 × 3 | 1,530.9 | 133.0 | 11.51× faster |
| Array protocol: contains | 3 int64 elements | 1,039.4 | 88.1 | 11.80× faster |
| 2D vector normalization | pre-existing rows | 1,257.9 | 105.8 | 11.89× faster |
| 3D vector normalization | pre-existing rows | 1,261.0 | 102.0 | 12.36× faster |
| roll | 3 elements | 3,836.6 | 307.6 | 12.47× faster |
| linalg.det | 3 × 3 | 1,537.8 | 122.9 | 12.51× faster |
| linspace | 3 elements | 2,439.5 | 194.8 | 12.52× faster |
| Arguments: unique equal nan | 8 elements | 4,629.1 | 367.9 | 12.58× faster |
| unique: return counts | 8 elements | 4,870.0 | 385.0 | 12.65× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,140.0 | 2,200.0 | 12.79× faster |
| random.randint | 3 elements | 2,435.1 | 190.1 | 12.81× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,790.0 | 2,170.0 | 13.27× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,420.0 | 2,200.0 | 13.83× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,080.0 | 1,880.0 | 13.87× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,670.0 | 1,840.0 | 13.95× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,795.0 | 2,175.0 | 14.16× faster |
| tile | 3 elements | 1,728.1 | 120.7 | 14.32× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,992.0 | 348.0 | 14.34× faster |
| argwhere | 3 elements | 1,780.0 | 124.0 | 14.35× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,350.0 | 1,810.0 | 14.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,430.0 | 1,815.0 | 14.56× faster |
| nanmin | 3 elements, finite/NaN | 1,582.5 | 107.8 | 14.68× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,175.9 | 348.0 | 14.87× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,960.0 | 530.0 | 15.02× faster |
| Arguments: unique options | 8 elements | 8,258.7 | 546.9 | 15.10× faster |
| Arguments: var correction | 8 × 3, float64 | 4,957.2 | 328.2 | 15.10× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,260.0 | 1,605.0 | 15.12× faster |
| Arguments: std correction | 8 × 3, float64 | 5,151.1 | 328.2 | 15.70× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,825.0 | 560.0 | 15.76× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,180.9 | 328.2 | 15.79× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,817.9 | 303.3 | 15.88× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,915.0 | 1,535.0 | 16.23× faster |
| nanmax | 3 elements, finite/NaN | 1,573.0 | 95.8 | 16.42× faster |
| sum method: out | 512 × 4 × 3, float64 | 23,870.0 | 1,410.0 | 16.93× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,580.1 | 1,390.0 | 17.68× faster |
| unique | 1,024 elements | 7,504.2 | 413.9 | 18.13× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,120.2 | 726.0 | 20.83× faster |
| unique | 3 elements | 4,444.5 | 208.9 | 21.28× faster |
| std | 3 elements | 4,823.3 | 197.1 | 24.47× faster |
| isclose | 3 elements | 7,566.1 | 264.2 | 28.64× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,575.8 | 616.5 | 30.13× faster |
| unique: axis=0, return index | 8 × 2 | 14,990.0 | 480.0 | 31.23× faster |
| unique: axis=0, return counts | 8 × 2 | 17,555.0 | 490.0 | 35.83× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,215.0 | 615.0 | 36.12× faster |
| unique: axis=0, return counts | 512 × 2 | 142,240.1 | 3,730.0 | 38.13× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 197,715.6 | 4,867.7 | 40.62× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 170,090.0 | 3,975.0 | 42.79× faster |
| unique: axis=0, return index | 512 × 2 | 148,195.0 | 3,370.0 | 43.97× faster |
| allclose | 3 elements | 8,273.1 | 129.7 | 63.79× faster |
| Array protocol: repr | 3 int64 elements | 14,045.0 | 133.9 | 104.89× faster |
| 3D vector cross product | pre-existing rows | 11,563.0 | 107.7 | 107.36× faster |
| cross | 3 elements | 11,326.4 | 104.5 | 108.39× faster |
| coplanar | 4 points | 12,646.0 | 45.4 | 278.55× faster |
| coplanar | 1,024 points | 648,862.3 | 868.0 | 747.54× faster |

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

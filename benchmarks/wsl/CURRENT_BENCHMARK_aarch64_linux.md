# nvarray full benchmark (aarch64, linux)

**2026-12-16 08:48 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1986/1997**
Median nvarray vs NumPy: **2.44× faster** · Average nvarray vs NumPy: **4.01× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D add with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 3,022.0 | 7,019.0 | 2.32× slower |
| Output reuse: cumprod **NumPy wins** | 8 × 3, float64 | 1,226.8 | 1,875.9 | 1.53× slower |
| Output reuse: cumsum **NumPy wins** | 8 × 3, float64 | 1,241.7 | 1,875.9 | 1.51× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 149.6 | 159.6 | 1.07× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 149.6 | 159.6 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.4 | 60.9 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.4 | 60.9 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 58.4 | 59.9 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 58.4 | 59.9 | 1.03× slower |
| Array protocol: len | 1,024 int64 elements | 50.1 | 50.1 | same speed |
| Arguments: astype copy | 8 × 3, float64 | 159.6 | 159.6 | same speed |
| Array method: tolist.rows.int | 3 × 3 int64 | 123.3 | 119.3 | 1.03× faster |
| Array method: transpose | 1,024 elements | 165.7 | 159.7 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 201.7 | 191.8 | 1.05× faster |
| Array protocol: len | 3 int64 elements | 52.2 | 49.5 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 81,378.0 | 77,151.2 | 1.05× faster |
| Array method: tolist | 1,024 elements | 15,412.6 | 14,578.9 | 1.06× faster |
| Array method: tolist | 3 elements | 126.2 | 118.1 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,465.7 | 64,962.9 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 149.6 | 139.6 | 1.07× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,076.0 | 978.0 | 1.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 900.0 | 1.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 900.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,449.9 | 60,511.5 | 1.11× faster |
| Array method: tobytes | 3 elements | 93.1 | 83.2 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 877.5 | 780.0 | 1.12× faster |
| Array method: transpose | 3 elements | 180.7 | 158.7 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 188.7 | 165.7 | 1.14× faster |
| in-place power | 3 elements | 797.0 | 698.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,021.4 | 892.1 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,042.9 | 47,970.8 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 261.6 | 227.8 | 1.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 850.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,215.1 | 1,020.0 | 1.19× faster |
| Array method: reshape | 1,024 elements | 166.3 | 139.5 | 1.19× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 880.0 | 733.5 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,173.5 | 978.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,173.5 | 978.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,170.0 | 975.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,174.0 | 978.0 | 1.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,174.0 | 978.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,174.0 | 977.5 | 1.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,072.0 | 877.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,076.0 | 880.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,073.0 | 877.0 | 1.22× faster |
| Array method: ravel | 1,024 elements | 106.6 | 86.1 | 1.24× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 974.0 | 780.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,500.0 | 1,200.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 975.0 | 780.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 975.0 | 780.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 975.0 | 780.0 | 1.25× faster |
| Array method: ravel | 3 elements | 107.0 | 85.6 | 1.25× faster |
| Arguments: array copy | 512 × 3, float64 | 174.5 | 139.6 | 1.25× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,467.0 | 1,173.5 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,466.9 | 1,173.0 | 1.25× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,121.5 | 877.0 | 1.28× faster |
| Output reuse: radians | 8 × 3, float64 | 294.3 | 229.4 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 877.0 | 683.0 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 880.0 | 685.0 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 880.0 | 685.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 3,500.0 | 1.29× faster |
| float64 | scalar 1,024 | 107.3 | 82.4 | 1.30× faster |
| float64 | scalar 3 | 107.3 | 81.9 | 1.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,091.0 | 6,141.0 | 1.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 782.0 | 587.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 782.0 | 587.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,170.0 | 878.0 | 1.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 299.2 | 224.5 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 900.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 780.0 | 585.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,169.5 | 877.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,174.0 | 880.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,174.0 | 880.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,174.0 | 880.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,174.0 | 880.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,170.0 | 877.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,170.0 | 877.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,170.0 | 877.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,170.0 | 877.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,170.0 | 877.0 | 1.33× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,565.0 | 1,173.0 | 1.33× faster |
| zeros | 1,024 elements | 194.4 | 142.6 | 1.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,271.0 | 929.5 | 1.37× faster |
| Array method: reshape | 3 elements | 165.3 | 120.7 | 1.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.0 | 780.0 | 1.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.0 | 780.0 | 1.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.0 | 780.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,072.0 | 780.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.0 | 779.5 | 1.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,073.0 | 780.0 | 1.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,944.5 | 5,751.0 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,249.5 | 1,613.5 | 1.39× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,365.0 | 975.0 | 1.40× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 418.9 | 299.2 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,054.0 | 1,467.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,369.0 | 977.5 | 1.40× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 359.1 | 254.4 | 1.41× faster |
| Output reuse: arctan | 8 × 3, float64 | 339.1 | 239.3 | 1.42× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 538.6 | 379.0 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 974.5 | 683.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 975.0 | 683.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 978.0 | 684.5 | 1.43× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 978.0 | 684.5 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 974.5 | 682.0 | 1.43× faster |
| Arguments: astype copy | 512 × 3, float64 | 199.5 | 139.6 | 1.43× faster |
| in-place mod | 3 elements | 998.0 | 698.0 | 1.43× faster |
| random.seed | seed value | 1,178.4 | 823.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,121.0 | 780.0 | 1.44× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,121.0 | 780.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,271.0 | 881.0 | 1.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,271.0 | 880.5 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,271.0 | 880.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,271.0 | 880.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,271.0 | 880.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,267.0 | 877.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.0 | 877.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,267.5 | 877.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,450.0 | 1,000.0 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,463.7 | 1,697.1 | 1.45× faster |
| empty | 1,024 elements | 149.4 | 102.9 | 1.45× faster |
| nvarray | 3 elements | 130.4 | 89.7 | 1.45× faster |
| Output reuse: log1p | 8 × 3, float64 | 364.0 | 249.3 | 1.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,738.0 | 1,858.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 279.3 | 189.5 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 3,500.0 | 1.49× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,649.0 | 7,818.0 | 1.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,173.0 | 783.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,169.0 | 780.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 877.0 | 585.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 877.0 | 585.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 877.0 | 585.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 880.0 | 587.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 880.0 | 587.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 880.0 | 587.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 880.0 | 587.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 880.0 | 587.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 880.0 | 587.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,174.0 | 783.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,174.0 | 783.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,174.0 | 783.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,462.0 | 975.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,169.0 | 779.5 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 800.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,050.0 | 700.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,170.0 | 780.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,170.0 | 780.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,170.0 | 780.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,170.0 | 780.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,170.0 | 780.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,170.0 | 780.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,170.0 | 780.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,170.0 | 780.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,170.0 | 780.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,170.0 | 780.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,170.0 | 780.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,170.0 | 780.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,170.0 | 780.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,170.0 | 780.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,170.0 | 780.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,173.0 | 782.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,173.0 | 782.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,170.0 | 779.5 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,462.0 | 974.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,174.0 | 782.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 880.0 | 586.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,170.0 | 779.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,170.0 | 779.0 | 1.50× faster |
| Output reuse: sqrt | 512 × 3, float64 | 827.9 | 548.8 | 1.51× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 349.1 | 229.4 | 1.52× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,559.0 | 1,023.5 | 1.52× faster |
| Output reuse: logical not | 8 × 3, float64 | 289.3 | 189.5 | 1.53× faster |
| Arguments: fromiter count | 8 Python integers | 548.6 | 359.1 | 1.53× faster |
| Arguments: astype dtype | 8 × 3, float64 | 259.3 | 169.6 | 1.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,024.4 | 7,857.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 2,350.0 | 1.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,121.0 | 731.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,146.3 | 4,659.8 | 1.53× faster |
| empty | 3 elements | 128.0 | 83.2 | 1.54× faster |
| log10 | 3 elements | 205.1 | 133.2 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,427.5 | 9,358.0 | 1.54× faster |
| zeros | 3 elements | 133.2 | 86.3 | 1.54× faster |
| sqrt out | 512 elements | 428.9 | 277.8 | 1.54× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 6,044.0 | 3,899.5 | 1.55× faster |
| random.rand | 1,024 elements | 3,600.5 | 2,319.3 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,365.0 | 878.0 | 1.55× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,369.0 | 880.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 279.3 | 179.5 | 1.56× faster |
| Output reuse: floor | 8 × 3, float64 | 279.3 | 179.5 | 1.56× faster |
| Output reuse: rint | 8 × 3, float64 | 279.3 | 179.5 | 1.56× faster |
| Output reuse: isnan | 8 × 3, float64 | 279.3 | 179.5 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,369.5 | 880.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,365.0 | 877.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,365.0 | 877.0 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,365.0 | 877.0 | 1.56× faster |
| sqrt | 1,024 elements | 517.3 | 332.2 | 1.56× faster |
| in-place bitwise and | 1,024 elements | 1,397.0 | 897.0 | 1.56× faster |
| nvarray | 1,024 elements | 195.3 | 125.1 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,218.5 | 780.0 | 1.56× faster |
| Output reuse: tan | 8 × 3, float64 | 359.0 | 229.4 | 1.56× faster |
| Output reuse: log | 8 × 3, float64 | 344.2 | 219.4 | 1.57× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,075.0 | 685.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.0 | 683.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.0 | 683.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.0 | 683.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.0 | 683.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,072.0 | 683.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,072.5 | 683.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,072.5 | 683.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.0 | 682.5 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.0 | 682.5 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.0 | 683.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,073.0 | 683.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.0 | 682.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.0 | 682.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.0 | 682.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.0 | 682.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.0 | 682.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.0 | 682.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.0 | 682.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.0 | 682.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,072.0 | 682.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,072.0 | 682.0 | 1.57× faster |
| fmax | 1,024 elements | 437.2 | 278.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,073.0 | 682.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,073.0 | 682.0 | 1.57× faster |
| floor divide | 1,024 elements | 4,333.2 | 2,753.7 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,934.0 | 1,858.0 | 1.58× faster |
| sin out | 8 elements | 292.5 | 185.2 | 1.58× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,858.5 | 1,173.5 | 1.58× faster |
| Output reuse: ceil | 8 × 3, float64 | 284.3 | 179.5 | 1.58× faster |
| Array protocol: unpickle | 3 int64 elements | 2,390.8 | 1,509.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,315.5 | 828.5 | 1.59× faster |
| fmin.different | 1,024 elements | 390.8 | 246.1 | 1.59× faster |
| iterable | 1,024 elements | 115.2 | 72.3 | 1.59× faster |
| fmin | 1,024 elements | 444.2 | 278.5 | 1.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,169.0 | 731.0 | 1.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,170.0 | 731.5 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,347.5 | 1,467.0 | 1.60× faster |
| iterable | 3 elements | 113.3 | 70.8 | 1.60× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,170.0 | 731.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,170.0 | 731.0 | 1.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,170.0 | 731.0 | 1.60× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,521.6 | 7,818.1 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 468.8 | 292.6 | 1.60× faster |
| Output reuse: log2 | 8 × 3, float64 | 344.0 | 214.4 | 1.60× faster |
| Output reuse: isfinite | 8 × 3, float64 | 289.2 | 179.5 | 1.61× faster |
| Output reuse: isnan | 512 × 3, float64 | 418.9 | 259.5 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 418.9 | 259.5 | 1.61× faster |
| multiply | 1,024 elements | 450.0 | 278.2 | 1.62× faster |
| Output reuse: exp | 8 × 3, float64 | 339.1 | 209.5 | 1.62× faster |
| fmin | 3 elements | 253.0 | 156.2 | 1.62× faster |
| arcsin | 3 elements | 214.5 | 132.2 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,271.0 | 783.0 | 1.62× faster |
| in-place power | 1,024 elements | 1,296.1 | 798.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,271.0 | 782.5 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,267.0 | 780.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.0 | 780.0 | 1.62× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,271.0 | 782.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,271.0 | 782.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,271.0 | 782.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,271.0 | 782.0 | 1.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,271.0 | 782.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,271.0 | 782.0 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,267.0 | 779.5 | 1.63× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,268.0 | 780.0 | 1.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,268.0 | 779.5 | 1.63× faster |
| Array method: copy | 3 elements | 167.3 | 102.7 | 1.63× faster |
| arctan | 1,024 elements | 3,260.8 | 1,999.6 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| array | 3 elements | 220.7 | 134.9 | 1.64× faster |
| Output reuse: expm1 | 8 × 3, float64 | 359.0 | 219.4 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 359.0 | 219.4 | 1.64× faster |
| Output reuse: sin | 8 × 3, float64 | 359.1 | 219.4 | 1.64× faster |
| integer less | 1,024 elements, int64 | 389.0 | 237.4 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,121.5 | 683.0 | 1.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,121.0 | 682.5 | 1.64× faster |
| in-place floor divide | 3 elements | 1,146.5 | 698.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,249.0 | 1,369.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,249.5 | 1,369.0 | 1.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,242.0 | 1,364.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 596.4 | 362.7 | 1.64× faster |
| integer equal | 1,024 elements, int64 | 390.0 | 237.1 | 1.64× faster |
| Output reuse: signbit | 8 × 3, float64 | 279.3 | 169.6 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| integer operator.multiply | 1,024 elements, int64 | 570.6 | 346.3 | 1.65× faster |
| trunc | 3 elements | 241.0 | 146.2 | 1.65× faster |
| arctan | 3 elements | 209.0 | 126.7 | 1.65× faster |
| isinf | 1,024 elements | 317.3 | 192.1 | 1.65× faster |
| Output reuse: rint | 512 × 3, float64 | 428.8 | 259.4 | 1.65× faster |
| remainder | 3 elements | 251.0 | 151.7 | 1.65× faster |
| deg2rad | 3 elements | 216.0 | 130.4 | 1.66× faster |
| fabs | 3 elements | 234.0 | 141.2 | 1.66× faster |
| isnan | 1,024 elements | 315.3 | 190.1 | 1.66× faster |
| Output reuse: arccos | 8 × 3, float64 | 364.1 | 219.5 | 1.66× faster |
| Output reuse: abs | 512 × 3, float64 | 438.8 | 264.4 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,091.0 | 4,874.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,091.0 | 4,874.0 | 1.66× faster |
| mod | 3 elements | 251.0 | 151.1 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,462.0 | 878.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,462.0 | 878.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 978.0 | 587.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 978.0 | 587.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 978.0 | 587.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 978.0 | 587.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 975.0 | 585.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 975.0 | 585.0 | 1.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 299.2 | 179.5 | 1.67× faster |
| Output reuse: fabs | 8 × 3, float64 | 299.2 | 179.5 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,437.0 | 1,462.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,467.0 | 880.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 997.0 | 598.0 | 1.67× faster |
| in-place bitwise or | 3 elements | 997.0 | 598.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 997.0 | 598.0 | 1.67× faster |
| in-place left shift | 3 elements | 997.5 | 598.0 | 1.67× faster |
| integer greater | 1,024 elements, int64 | 396.8 | 237.6 | 1.67× faster |
| integer less equal | 1,024 elements, int64 | 398.3 | 238.4 | 1.67× faster |
| Output reuse: invert | 512 × 3, int64 | 518.6 | 309.3 | 1.68× faster |
| Array method: copy | 1,024 elements | 317.7 | 188.9 | 1.68× faster |
| radians | 3 elements | 218.7 | 130.0 | 1.68× faster |
| Array method: flatten | 3 elements | 173.7 | 103.2 | 1.68× faster |
| integer greater equal | 1,024 elements, int64 | 399.8 | 237.5 | 1.68× faster |
| less | 1,024 elements | 398.1 | 236.3 | 1.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,632.0 | 1,560.0 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,896.0 | 4,679.0 | 1.69× faster |
| greater | 1,024 elements | 394.1 | 233.0 | 1.69× faster |
| Output reuse: trunc | 512 × 3, float64 | 438.8 | 259.4 | 1.69× faster |
| equal | 1,024 elements | 396.7 | 234.4 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,152.0 | 1,271.0 | 1.69× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,076.0 | 635.5 | 1.69× faster |
| less equal | 1,024 elements | 401.5 | 236.8 | 1.70× faster |
| greater equal | 1,024 elements | 399.8 | 235.5 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 413.2 | 242.6 | 1.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,242.0 | 1,316.0 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 748.0 | 439.0 | 1.70× faster |
| fromiter | 3 elements | 433.2 | 254.0 | 1.71× faster |
| Array method: flatten | 1,024 elements | 324.6 | 190.1 | 1.71× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,107.1 | 648.3 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 528.7 | 309.4 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,169.0 | 683.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,169.0 | 683.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,169.0 | 683.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,169.5 | 683.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,169.0 | 682.5 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,169.0 | 682.5 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,170.0 | 683.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,170.0 | 683.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,170.0 | 683.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,170.0 | 683.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,169.5 | 682.5 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,169.5 | 682.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,169.5 | 682.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,197.0 | 698.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,170.0 | 682.0 | 1.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,170.0 | 682.0 | 1.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,170.0 | 682.0 | 1.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,170.0 | 682.0 | 1.72× faster |
| log | 3 elements | 214.5 | 124.7 | 1.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,600.0 | 1.72× faster |
| Output reuse: sinh | 8 × 3, float64 | 403.9 | 234.4 | 1.72× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,534.5 | 1,463.0 | 1.73× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 763.0 | 438.9 | 1.74× faster |
| integer operator.greater | 1,024 elements, int64 | 417.8 | 240.1 | 1.74× faster |
| Output reuse: isfinite | 512 × 3, float64 | 468.8 | 269.4 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 515.1 | 295.8 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,358.0 | 5,362.0 | 1.75× faster |
| integer operator.less equal | 1,024 elements, int64 | 417.2 | 238.8 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,369.0 | 783.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,364.0 | 780.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,369.5 | 783.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,364.5 | 780.0 | 1.75× faster |
| sqrt out | 8 elements | 272.9 | 156.0 | 1.75× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 837.8 | 478.8 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,200.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,365.0 | 780.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,365.0 | 780.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,365.0 | 780.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,365.0 | 780.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,365.0 | 780.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,365.0 | 780.0 | 1.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 279.3 | 159.6 | 1.75× faster |
| in-place bitwise or | 1,024 elements | 1,397.0 | 798.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,369.0 | 782.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,369.0 | 782.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,369.0 | 782.0 | 1.75× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 753.1 | 429.0 | 1.76× faster |
| integer operator.equal | 1,024 elements, int64 | 417.2 | 237.5 | 1.76× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 438.8 | 249.3 | 1.76× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 738.1 | 419.1 | 1.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 1,900.0 | 1.76× faster |
| fmin.different | 3 elements | 213.6 | 120.8 | 1.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,242.5 | 1,268.0 | 1.77× faster |
| concatenate | 3 elements | 371.7 | 210.0 | 1.77× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 477.3 | 269.6 | 1.77× faster |
| integer not equal | 1,024 elements, int64 | 419.6 | 236.8 | 1.77× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,056.8 | 2,853.7 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,909.2 | 2,200.7 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,339.0 | 1,316.0 | 1.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,339.0 | 1,316.0 | 1.78× faster |
| in-place bitwise xor | 1,024 elements | 1,246.5 | 699.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,218.5 | 683.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,218.5 | 683.0 | 1.78× faster |
| ndim | 1,024 elements | 161.1 | 90.3 | 1.78× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,081.2 | 5,088.8 | 1.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,222.5 | 685.0 | 1.78× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 748.1 | 419.1 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,445.0 | 1,369.0 | 1.79× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,218.5 | 682.0 | 1.79× faster |
| arcsinh | 1,024 elements | 6,246.3 | 3,494.3 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,189.0 | 4,581.0 | 1.79× faster |
| Output reuse: sign | 8 × 3, float64 | 339.1 | 189.5 | 1.79× faster |
| rint | 3 elements | 230.6 | 128.8 | 1.79× faster |
| indices | 32 × 32 | 2,234.9 | 1,248.2 | 1.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.5 | 1,200.0 | 1.79× faster |
| bitwise and | 1,024 elements | 475.3 | 265.2 | 1.79× faster |
| degrees | 3 elements | 217.9 | 121.5 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 448.8 | 249.5 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,632.0 | 1,463.0 | 1.80× faster |
| empty like | 3 elements | 175.1 | 97.3 | 1.80× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| bitwise xor | 1,024 elements | 481.9 | 267.6 | 1.80× faster |
| ndim | 3 elements | 162.1 | 89.8 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,100.0 | 1.81× faster |
| arcsinh | 3 elements | 256.9 | 142.2 | 1.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,730.0 | 1,511.0 | 1.81× faster |
| operator.xor | 1,024 elements | 485.1 | 268.4 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,286.0 | 4,582.0 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 379.0 | 209.5 | 1.81× faster |
| Output reuse: log10 | 8 × 3, float64 | 379.0 | 209.5 | 1.81× faster |
| Output reuse: clip | 8 × 3, float64 | 1,291.6 | 713.4 | 1.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,418.5 | 782.0 | 1.81× faster |
| bitwise or | 1,024 elements | 480.5 | 264.5 | 1.82× faster |
| rad2deg | 3 elements | 218.7 | 120.3 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 817.9 | 448.8 | 1.82× faster |
| where(condition): 1d | 8 elements | 302.2 | 165.7 | 1.82× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,602.0 | 5,264.0 | 1.82× faster |
| sinh | 3 elements | 254.9 | 139.7 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,383.0 | 4,582.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,383.5 | 4,581.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,072.0 | 585.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,072.5 | 585.0 | 1.83× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,179.6 | 643.4 | 1.83× faster |
| trunc | 1,024 elements | 395.1 | 215.5 | 1.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,681.0 | 1,462.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,073.0 | 585.0 | 1.83× faster |
| frombuffer.writable | 1,024 elements | 176.7 | 96.3 | 1.83× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,991.9 | 2,719.0 | 1.84× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 558.5 | 304.2 | 1.84× faster |
| in-place right shift | 3 elements | 1,098.0 | 598.0 | 1.84× faster |
| Array method: all | 1,024 elements | 761.8 | 414.7 | 1.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.8 | 119.1 | 1.84× faster |
| divide | 3 elements | 236.4 | 128.6 | 1.84× faster |
| floor divide | 3 elements | 251.2 | 136.6 | 1.84× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,683.2 | 3,090.2 | 1.84× faster |
| Output reuse: add | 512 × 3, float64 | 698.2 | 379.2 | 1.84× faster |
| Output reuse: multiply | 512 × 3, float64 | 698.2 | 379.2 | 1.84× faster |
| log1p | 3 elements | 243.0 | 131.7 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,340.0 | 1,268.0 | 1.85× faster |
| not equal | 1,024 elements | 434.9 | 235.6 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,347.0 | 1,271.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,340.0 | 1,267.0 | 1.85× faster |
| integer add | 3 elements, int64 | 240.7 | 130.2 | 1.85× faster |
| rint | 1,024 elements | 360.8 | 195.1 | 1.85× faster |
| true divide | 3 elements | 238.1 | 128.6 | 1.85× faster |
| expm1 | 3 elements | 241.5 | 130.2 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.0 | 683.0 | 1.86× faster |
| isinf | 3 elements | 207.5 | 111.8 | 1.86× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.0 | 209.5 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,535.0 | 1,365.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,267.5 | 682.5 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,267.0 | 682.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,267.0 | 682.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,267.0 | 682.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,267.0 | 682.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,267.0 | 682.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,267.0 | 682.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,267.0 | 682.0 | 1.86× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,271.0 | 684.0 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 431.5 | 232.2 | 1.86× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,746.6 | 3,090.2 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 5,100.0 | 1.86× faster |
| integer minimum | 1,024 elements, int64 | 432.5 | 232.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.5 | 1,500.5 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 279.3 | 149.6 | 1.87× faster |
| concatenate | 1,024 elements | 625.1 | 334.3 | 1.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,467.0 | 783.0 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,467.0 | 783.0 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,467.0 | 782.5 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,925.0 | 1,560.0 | 1.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,467.0 | 782.0 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,467.0 | 782.0 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,467.0 | 782.0 | 1.88× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,803.4 | 960.2 | 1.88× faster |
| isfinite | 1,024 elements | 325.3 | 173.1 | 1.88× faster |
| divide | 1,024 elements | 455.5 | 242.3 | 1.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 638.3 | 339.1 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 658.3 | 349.2 | 1.89× faster |
| Output reuse: greater | 512 × 3, float64 | 658.3 | 349.2 | 1.89× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 17,839.0 | 9,455.0 | 1.89× faster |
| integer operator.not equal | 1,024 elements, int64 | 449.4 | 238.0 | 1.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,657.0 | 877.0 | 1.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 528.6 | 279.4 | 1.89× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 528.6 | 279.2 | 1.89× faster |
| Output reuse: cos | 8 × 3, float64 | 359.0 | 189.5 | 1.89× faster |
| integer multiply | 3 elements, int64 | 238.5 | 125.8 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,200.0 | 4,850.0 | 1.90× faster |
| true divide | 1,024 elements | 460.9 | 242.8 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 1,000.0 | 1.90× faster |
| integer subtract | 3 elements, int64 | 243.3 | 127.7 | 1.91× faster |
| Output reuse: square | 512 × 3, float64 | 513.7 | 269.4 | 1.91× faster |
| exp | 1,024 elements | 3,131.1 | 1,641.9 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,053.5 | 1,076.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 418.9 | 219.4 | 1.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,109.0 | 7,896.0 | 1.91× faster |
| log2 | 3 elements | 241.5 | 126.2 | 1.91× faster |
| logical xor | 3 elements | 242.2 | 126.5 | 1.91× faster |
| random.uniform | 1,024 elements | 4,615.1 | 2,409.6 | 1.92× faster |
| subtract | 1,024 elements | 442.9 | 231.1 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,331.5 | 6,433.5 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,173.0 | 1.92× faster |
| Output reuse: clip | 512 × 3, float64 | 1,860.1 | 967.9 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,444.5 | 1,271.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,437.0 | 1,267.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,445.0 | 1,271.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,437.5 | 1,267.0 | 1.92× faster |
| exp | 3 elements | 240.0 | 124.7 | 1.92× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,565.9 | 812.9 | 1.93× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,316.0 | 683.0 | 1.93× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,316.0 | 683.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,632.0 | 1,365.0 | 1.93× faster |
| atleast 1d | 3 elements | 176.1 | 91.3 | 1.93× faster |
| Arguments: transpose axes | 8 × 3, float64 | 403.9 | 209.4 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,641.0 | 1,369.0 | 1.93× faster |
| Output reuse: abs | 8 × 3, float64 | 289.2 | 149.6 | 1.93× faster |
| Output reuse: negative | 8 × 3, float64 | 289.2 | 149.6 | 1.93× faster |
| Output reuse: positive | 8 × 3, float64 | 289.2 | 149.6 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,827.0 | 1,462.0 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 907.6 | 468.8 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,022.0 | 1,560.0 | 1.94× faster |
| integer operator.greater equal | 1,024 elements, int64 | 439.3 | 226.6 | 1.94× faster |
| arctan2 | 3 elements | 256.5 | 132.3 | 1.94× faster |
| copy | 1,024 elements | 466.5 | 240.5 | 1.94× faster |
| logical or | 3 elements | 245.8 | 126.6 | 1.94× faster |
| Output reuse: subtract | 512 × 3, float64 | 718.1 | 369.2 | 1.95× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 1,000.0 | 1.95× faster |
| square | 1,024 elements | 393.6 | 201.6 | 1.95× faster |
| empty like | 1,024 elements | 193.1 | 98.8 | 1.95× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 428.9 | 219.4 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 917.6 | 468.8 | 1.96× faster |
| unique: return counts | 512 elements | 6,224.2 | 3,177.9 | 1.96× faster |
| Output reuse: floor | 512 × 3, float64 | 508.7 | 259.4 | 1.96× faster |
| where(condition): 1d | 512 elements | 994.3 | 506.9 | 1.96× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,054.6 | 1,047.3 | 1.96× faster |
| operator.divmod | 3 elements | 569.6 | 290.2 | 1.96× faster |
| copysign | 3 elements | 229.6 | 116.8 | 1.97× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,265.5 | 1,657.0 | 1.97× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,077.2 | 545.9 | 1.97× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 433.9 | 219.4 | 1.98× faster |
| expm1 | 1,024 elements | 3,555.7 | 1,797.1 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 3,541.4 | 1,777.4 | 1.99× faster |
| copy | 3 elements | 302.3 | 151.7 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,497.5 | 8,773.0 | 1.99× faster |
| Output reuse: var | 8 × 3, float64 | 4,707.6 | 2,359.8 | 1.99× faster |
| integer divmod | 3 elements, int64 | 550.2 | 275.6 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,169.0 | 585.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,365.0 | 683.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,365.0 | 683.0 | 2.00× faster |
| column stack | 1,024 elements | 1,578.5 | 789.8 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.5 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,347.0 | 1,174.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,173.5 | 587.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,119.0 | 1,560.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 418.9 | 209.5 | 2.00× faster |
| Output reuse: add | 8 × 3, float64 | 418.9 | 209.5 | 2.00× faster |
| Output reuse: divide | 8 × 3, float64 | 418.9 | 209.5 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 950.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 950.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,365.0 | 682.5 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,534.0 | 1,267.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,267.0 | 633.5 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,535.0 | 1,267.5 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,755.0 | 877.5 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.0 | 975.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,934.0 | 1,467.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,174.0 | 587.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,396.0 | 698.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 458.8 | 229.4 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,704.5 | 1,852.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,534.5 | 1,267.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,534.5 | 1,267.0 | 2.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 418.9 | 209.4 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,535.0 | 1,267.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,365.0 | 682.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,365.0 | 682.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,365.0 | 682.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,365.0 | 682.0 | 2.00× faster |
| integer negative | 1,024 elements, int64 | 372.4 | 185.8 | 2.00× faster |
| Output reuse: maximum | 512 × 3, float64 | 902.6 | 449.1 | 2.01× faster |
| Output reuse: fmin | 512 × 3, float64 | 892.6 | 444.0 | 2.01× faster |
| logical and | 1,024 elements | 749.5 | 372.0 | 2.01× faster |
| Arguments: bincount weights | 512 elements | 987.4 | 488.7 | 2.02× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,261.0 | 4,582.0 | 2.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 926.1 | 458.2 | 2.02× faster |
| add | 1,024 elements | 431.9 | 213.6 | 2.02× faster |
| isscalar | 3 elements | 501.6 | 247.6 | 2.03× faster |
| integer operator.add | 3 elements, int64 | 247.0 | 121.8 | 2.03× faster |
| Arguments: astype dtype | 512 × 3, float64 | 528.7 | 259.3 | 2.04× faster |
| Output reuse: minimum | 512 × 3, float64 | 917.6 | 449.0 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,453.0 | 6,580.5 | 2.04× faster |
| Output reuse: signbit | 512 × 3, float64 | 448.8 | 219.5 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 4,400.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 2,100.0 | 2.05× faster |
| integer power | 3 elements, int64 | 243.5 | 118.9 | 2.05× faster |
| Output reuse: std | 8 × 3, float64 | 4,992.0 | 2,434.6 | 2.05× faster |
| integer pow | 3 elements, int64 | 243.8 | 118.9 | 2.05× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 950.5 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 389.0 | 189.6 | 2.05× faster |
| Output reuse: divide | 512 × 3, float64 | 758.0 | 369.2 | 2.05× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.5 | 950.0 | 2.05× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 900.0 | 2.06× faster |
| maximum | 1,024 elements | 441.9 | 214.9 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: tobytes order | 8 × 3, float64 | 319.1 | 154.6 | 2.06× faster |
| logical or | 1,024 elements | 727.3 | 352.0 | 2.07× faster |
| integer equal | 3 elements, int64 | 221.3 | 107.1 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,022.0 | 1,462.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,827.0 | 1,365.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,827.0 | 1,365.0 | 2.07× faster |
| right shift | 3 elements | 243.8 | 117.6 | 2.07× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,632.0 | 1,268.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,640.0 | 1,271.5 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,632.0 | 1,267.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,632.0 | 1,267.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,632.0 | 1,267.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,632.0 | 1,267.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,632.0 | 1,267.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,632.0 | 1,267.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,632.0 | 1,267.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,632.0 | 1,267.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,632.0 | 1,267.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,632.0 | 1,267.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,640.5 | 1,271.0 | 2.08× faster |
| signbit | 1,024 elements | 334.8 | 161.1 | 2.08× faster |
| Output reuse: ceil | 512 × 3, float64 | 518.7 | 249.5 | 2.08× faster |
| log1p | 1,024 elements | 4,713.2 | 2,262.5 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| Array method: min | 1,024 elements | 471.9 | 226.5 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,445.0 | 1,173.0 | 2.08× faster |
| signbit | 3 elements | 236.0 | 113.2 | 2.08× faster |
| fmax | 3 elements | 270.0 | 129.3 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,249.0 | 1,076.0 | 2.09× faster |
| bincount | 3 elements | 218.1 | 104.3 | 2.09× faster |
| square | 3 elements | 237.0 | 113.3 | 2.09× faster |
| minimum | 1,024 elements | 449.5 | 214.8 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 4,300.0 | 2.09× faster |
| integer operator.negative | 1,024 elements, int64 | 383.6 | 183.1 | 2.10× faster |
| floor | 1,024 elements | 369.8 | 176.5 | 2.10× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,571.5 | 7,896.0 | 2.10× faster |
| Array method: astype | 1,024 elements | 439.1 | 209.2 | 2.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 418.9 | 199.5 | 2.10× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,054.0 | 978.0 | 2.10× faster |
| Array method: max | 1,024 elements | 474.5 | 225.9 | 2.10× faster |
| left shift | 3 elements | 244.6 | 116.4 | 2.10× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 515.2 | 244.9 | 2.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 950.5 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 243.9 | 115.9 | 2.10× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 950.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 950.0 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 926.0 | 2.11× faster |
| Output reuse: tan | 512 × 3, float64 | 5,834.7 | 2,764.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.5 | 900.0 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,852.0 | 877.0 | 2.11× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,306.6 | 618.4 | 2.11× faster |
| isnan | 3 elements | 204.6 | 96.8 | 2.11× faster |
| Arguments: take clip | 512 × 3, float64 | 1,924.9 | 907.6 | 2.12× faster |
| Array method: astype | 3 elements | 231.5 | 109.1 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,400.5 | 4,900.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,657.0 | 780.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,325.0 | 1,565.0 | 2.12× faster |
| bitwise or | 3 elements | 240.1 | 113.0 | 2.12× faster |
| sign | 1,024 elements | 675.8 | 316.8 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,119.0 | 1,462.0 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,119.5 | 1,462.0 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,120.0 | 1,462.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,550.0 | 2,600.0 | 2.13× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,596.0 | 2,151.0 | 2.14× faster |
| minimum | 3 elements | 244.8 | 114.5 | 2.14× faster |
| hypot | 3 elements | 250.3 | 117.0 | 2.14× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,467.0 | 685.0 | 2.14× faster |
| 2D vector component-wise division | pre-existing rows | 262.2 | 122.4 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,925.0 | 1,365.0 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 448.8 | 209.4 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,462.0 | 682.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,462.0 | 682.0 | 2.14× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,467.0 | 684.0 | 2.14× faster |
| integer maximum | 3 elements, int64 | 243.9 | 113.7 | 2.15× faster |
| bitwise xor | 3 elements | 242.4 | 113.0 | 2.15× faster |
| Output reuse: exp | 512 × 3, float64 | 4,647.8 | 2,165.3 | 2.15× faster |
| bitwise and | 3 elements | 241.4 | 112.4 | 2.15× faster |
| size | 1,024 elements | 199.6 | 92.8 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,730.0 | 1,268.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,730.0 | 1,267.5 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,729.5 | 1,267.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,730.0 | 1,267.0 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,365.0 | 633.5 | 2.15× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,365.0 | 633.5 | 2.15× faster |
| integer minimum | 3 elements, int64 | 245.1 | 113.7 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 1,600.0 | 2.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.9 | 189.5 | 2.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,996.5 | 1,852.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 4,400.0 | 2.16× faster |
| abs | 1,024 elements | 365.3 | 168.7 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,267.0 | 585.0 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 264.1 | 121.9 | 2.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,535.0 | 1,170.0 | 2.17× faster |
| size | 3 elements | 201.1 | 92.8 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,268.0 | 585.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,268.0 | 585.0 | 2.17× faster |
| ceil | 1,024 elements | 370.9 | 170.8 | 2.17× faster |
| isscalar | 1,024 elements | 530.5 | 244.1 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,437.0 | 1,121.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,700.0 | 2.18× faster |
| sin | 3 elements | 226.0 | 103.8 | 2.18× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 955.3 | 438.7 | 2.18× faster |
| maximum | 3 elements | 245.3 | 112.6 | 2.18× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 708.1 | 324.2 | 2.18× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,241.3 | 2,394.8 | 2.19× faster |
| tan | 3 elements | 223.9 | 102.3 | 2.19× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 360.8 | 164.7 | 2.19× faster |
| absolute | 1,024 elements | 371.9 | 169.7 | 2.19× faster |
| logical and | 3 elements | 256.1 | 116.5 | 2.20× faster |
| Output reuse: less | 512 × 3, float64 | 658.2 | 299.3 | 2.20× faster |
| Output reuse: greater equal | 512 × 3, float64 | 658.3 | 299.3 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,500.0 | 2.20× faster |
| frombuffer.writable | 3 elements | 182.2 | 82.8 | 2.20× faster |
| integer remainder | 3 elements, int64 | 244.5 | 111.1 | 2.20× faster |
| right shift | 1,024 elements | 542.3 | 245.8 | 2.21× faster |
| integer mod | 3 elements, int64 | 245.0 | 111.0 | 2.21× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,006.6 | 3,173.0 | 2.21× faster |
| where(condition): 2d | 8 × 2 | 516.7 | 233.9 | 2.21× faster |
| negative | 1,024 elements | 379.8 | 171.9 | 2.21× faster |
| not equal | 3 elements | 244.2 | 110.5 | 2.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 950.0 | 2.21× faster |
| Output reuse: fmax | 8 × 3, float64 | 418.9 | 189.5 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,200.5 | 1,900.0 | 2.21× faster |
| integer add | 1,024 elements, int64 | 468.8 | 212.0 | 2.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,511.0 | 682.0 | 2.22× faster |
| interp.periodic | 1,024 elements | 21,575.3 | 9,727.3 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,100.0 | 5,000.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,100.5 | 5,000.0 | 2.22× faster |
| Output reuse: sign | 512 × 3, float64 | 997.4 | 449.1 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.5 | 900.0 | 2.22× faster |
| integer operator.power | 3 elements, int64 | 261.3 | 117.5 | 2.22× faster |
| cos | 3 elements | 224.0 | 100.7 | 2.22× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 688.2 | 309.2 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,350.0 | 4,200.0 | 2.23× faster |
| integer greater | 3 elements, int64 | 246.1 | 110.4 | 2.23× faster |
| left shift | 1,024 elements | 504.8 | 226.3 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,827.0 | 1,267.0 | 2.23× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,413.5 | 633.5 | 2.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 668.2 | 299.3 | 2.23× faster |
| column stack | 3 elements | 1,053.2 | 471.5 | 2.23× faster |
| integer operator.multiply | 3 elements, int64 | 286.9 | 128.2 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,600.5 | 5,167.0 | 2.25× faster |
| bool | scalar 3 | 163.7 | 72.9 | 2.25× faster |
| greater equal | 3 elements | 245.9 | 109.5 | 2.25× faster |
| integer less equal | 3 elements, int64 | 245.5 | 109.3 | 2.25× faster |
| integer operator.subtract | 3 elements, int64 | 285.6 | 127.1 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,632.0 | 1,170.0 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,641.0 | 1,174.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,755.0 | 780.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,755.0 | 780.0 | 2.25× faster |
| less equal | 3 elements | 247.3 | 109.9 | 2.25× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.9 | 688.2 | 2.25× faster |
| integer positive | 3 elements, int64 | 220.2 | 97.7 | 2.25× faster |
| integer greater equal | 3 elements, int64 | 248.2 | 110.1 | 2.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,801.2 | 6,562.8 | 2.26× faster |
| integer negative | 3 elements, int64 | 220.7 | 97.8 | 2.26× faster |
| equal | 3 elements | 245.8 | 108.9 | 2.26× faster |
| less | 3 elements | 248.1 | 109.9 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,050.0 | 1,350.0 | 2.26× faster |
| sign | 3 elements | 222.5 | 98.4 | 2.26× faster |
| Output reuse: fmax | 512 × 3, float64 | 902.6 | 399.1 | 2.26× faster |
| operator.right shift | 1,024 elements | 556.8 | 245.8 | 2.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| bitwise invert | 3 elements | 215.2 | 94.9 | 2.27× faster |
| sum method: out | 8 × 4 × 3, float64 | 906.5 | 399.7 | 2.27× faster |
| invert | 3 elements | 215.5 | 94.9 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,437.0 | 1,072.0 | 2.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,598.7 | 701.9 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,600.0 | 4,650.5 | 2.28× faster |
| bitwise not | 3 elements | 216.8 | 95.1 | 2.28× faster |
| Output reuse: floor divide | 8 × 3, float64 | 568.5 | 249.3 | 2.28× faster |
| logical not | 1,024 elements | 666.4 | 292.1 | 2.28× faster |
| arccos | 3 elements | 229.1 | 100.3 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,119.0 | 1,365.0 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,120.0 | 1,365.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,560.0 | 682.0 | 2.29× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,027.3 | 448.8 | 2.29× faster |
| round.decimals | 3 elements | 1,468.3 | 641.3 | 2.29× faster |
| integer operator.add | 1,024 elements, int64 | 477.3 | 208.3 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 430.8 | 188.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,200.0 | 2.29× faster |
| diag | 32 elements | 962.8 | 419.7 | 2.29× faster |
| squeeze | 1 × 16 × 64 | 236.0 | 102.8 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 423.0 | 183.6 | 2.30× faster |
| operator.left shift | 1,024 elements | 516.4 | 223.9 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,462.0 | 633.5 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,462.0 | 633.5 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,925.0 | 1,267.0 | 2.31× faster |
| operator.floordiv | 3 elements | 262.9 | 113.8 | 2.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,037.3 | 448.8 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,100.0 | 4,800.0 | 2.31× faster |
| operator.right shift | 3 elements | 268.1 | 115.9 | 2.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 950.0 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,178.5 | 1,369.0 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,801.0 | 4,650.5 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,550.0 | 2.32× faster |
| reshape | 1,024 elements | 508.9 | 218.5 | 2.33× faster |
| positive | 3 elements | 221.3 | 95.0 | 2.33× faster |
| Output reuse: not equal | 512 × 3, float64 | 698.2 | 299.3 | 2.33× faster |
| Output reuse: power | 8 × 3, float64 | 558.5 | 239.4 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,365.0 | 585.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 418.9 | 179.5 | 2.33× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,370.0 | 587.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,054.0 | 880.0 | 2.33× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,333.9 | 997.4 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,350.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,550.0 | 4,500.0 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,983.0 | 1,271.5 | 2.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,600.0 | 2.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 842.8 | 359.1 | 2.35× faster |
| Output reuse: power | 512 × 3, float64 | 9,799.3 | 4,170.8 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 850.0 | 2.35× faster |
| integer operator.greater equal | 3 elements, int64 | 268.8 | 114.2 | 2.35× faster |
| integer abs | 1,024 elements, int64 | 427.9 | 181.7 | 2.35× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.1 | 113.1 | 2.36× faster |
| arccos | 1,024 elements | 4,044.0 | 1,712.2 | 2.36× faster |
| integer abs | 3 elements, int64 | 220.7 | 93.4 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| operator.xor | 3 elements | 261.0 | 110.2 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,852.0 | 780.0 | 2.37× faster |
| in-place floor divide | 1,024 elements | 1,895.0 | 798.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 1,050.0 | 2.38× faster |
| integer absolute | 3 elements, int64 | 222.2 | 93.3 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,700.5 | 3,650.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,022.0 | 1,267.0 | 2.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,022.0 | 1,267.0 | 2.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,022.0 | 1,267.0 | 2.39× faster |
| Output reuse: right shift | 512 × 3, int64 | 738.1 | 309.3 | 2.39× faster |
| result type | 3 elements | 162.1 | 67.9 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,600.0 | 3,600.0 | 2.39× faster |
| sqrt | 3 elements | 212.9 | 89.1 | 2.39× faster |
| around.decimals | 3 elements | 1,491.8 | 623.4 | 2.39× faster |
| result type | 1,024 elements | 163.0 | 68.1 | 2.39× faster |
| Arguments: reshape copy | 8 × 3, float64 | 812.9 | 339.1 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,509.0 | 1,463.0 | 2.40× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,528.0 | 4,387.0 | 2.40× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,196.8 | 498.7 | 2.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| integer operator.negative | 3 elements, int64 | 227.6 | 94.7 | 2.40× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,977.2 | 1,236.8 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,650.0 | 1,100.0 | 2.41× faster |
| integer operator.less | 3 elements, int64 | 269.3 | 111.7 | 2.41× faster |
| integer operator.not equal | 3 elements, int64 | 265.6 | 110.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,700.0 | 3,600.0 | 2.42× faster |
| integer not equal | 3 elements, int64 | 259.2 | 107.2 | 2.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,667.5 | 1,515.5 | 2.42× faster |
| divmod | 1,024 elements | 4,751.2 | 1,962.7 | 2.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,150.0 | 4,600.0 | 2.42× faster |
| integer operator.greater | 3 elements, int64 | 267.1 | 110.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,315.0 | 1,365.0 | 2.43× faster |
| arcsin | 1,024 elements | 3,972.8 | 1,634.4 | 2.43× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,600.8 | 658.3 | 2.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| floor | 3 elements | 210.9 | 86.4 | 2.44× faster |
| nonzero | 3 elements | 413.2 | 169.2 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 12,941.1 | 5,291.1 | 2.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,124.2 | 459.5 | 2.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,850.5 | 2,800.0 | 2.45× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,065.0 | 3,705.0 | 2.45× faster |
| integer operator.less equal | 3 elements, int64 | 268.8 | 109.8 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 488.7 | 199.5 | 2.45× faster |
| full | 1,024 elements | 618.1 | 251.9 | 2.45× faster |
| logical not | 3 elements | 228.5 | 93.1 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,750.0 | 2,750.0 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 442.4 | 180.1 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,600.0 | 2.46× faster |
| integer operator.equal | 3 elements, int64 | 269.0 | 109.5 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,600.5 | 3,500.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,119.5 | 1,268.0 | 2.46× faster |
| integer divmod | 1,024 elements, int64 | 1,927.0 | 782.9 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,119.0 | 1,267.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,119.0 | 1,267.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,119.0 | 1,267.0 | 2.46× faster |
| negative | 3 elements | 221.1 | 89.8 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,130.0 | 1,271.0 | 2.46× faster |
| pow | 1,024 elements | 6,506.1 | 2,637.3 | 2.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 418.9 | 169.6 | 2.47× faster |
| integer operator.positive | 3 elements, int64 | 237.8 | 96.2 | 2.47× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 950.0 | 2.47× faster |
| power | 1,024 elements | 6,504.1 | 2,629.3 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,050.0 | 2.48× faster |
| Output reuse: remainder | 8 × 3, float64 | 568.5 | 229.4 | 2.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| abs | 3 elements | 220.2 | 88.8 | 2.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,500.0 | 2.48× faster |
| log | 1,024 elements | 3,416.5 | 1,377.0 | 2.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,701.0 | 2,700.0 | 2.48× faster |
| frombuffer | 3 elements | 187.2 | 75.4 | 2.48× faster |
| bitwise not | 1,024 elements | 430.8 | 173.4 | 2.48× faster |
| power | 3 elements | 257.5 | 103.6 | 2.49× faster |
| invert | 1,024 elements | 426.6 | 171.6 | 2.49× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,693.0 | 7,116.5 | 2.49× faster |
| operator.divmod | 1,024 elements | 1,851.3 | 743.6 | 2.49× faster |
| bitwise invert | 1,024 elements | 431.4 | 173.0 | 2.49× faster |
| integer operator.invert | 3 elements, int64 | 241.0 | 96.6 | 2.49× faster |
| absolute | 3 elements | 220.8 | 88.4 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.5 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,462.0 | 585.0 | 2.50× faster |
| unravel index | 1,024 elements | 1,766.3 | 706.7 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,912.0 | 1,565.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,445.0 | 978.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,924.0 | 1,169.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,250.5 | 1,700.0 | 2.50× faster |
| Arguments: take wrap | 8 × 3, float64 | 748.1 | 299.2 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,949.5 | 779.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,610.5 | 1,441.8 | 2.50× faster |
| hypot | 1,024 elements | 3,893.8 | 1,554.8 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,050.5 | 3,600.0 | 2.51× faster |
| vstack | 3 elements | 1,182.9 | 470.5 | 2.51× faster |
| integer operator.bitwise and | 3 elements, int64 | 284.9 | 113.3 | 2.51× faster |
| pow | 3 elements | 258.8 | 102.9 | 2.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,050.0 | 2.52× faster |
| 2D vector absolute value | pre-existing rows | 221.9 | 88.0 | 2.52× faster |
| Array method: any | 3 elements | 681.3 | 270.0 | 2.52× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 950.0 | 2.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,650.0 | 2.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 428.8 | 169.5 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,704.0 | 1,462.5 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,086.9 | 428.9 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,216.5 | 1,268.0 | 2.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 454.2 | 179.0 | 2.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,900.0 | 3,900.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.5 | 1,300.0 | 2.54× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,217.0 | 1,267.0 | 2.54× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,800.0 | 4,250.0 | 2.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,200.0 | 2.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,400.0 | 2.54× faster |
| ceil | 3 elements | 222.0 | 87.3 | 2.54× faster |
| 3D vector unary plus | pre-existing rows | 241.2 | 94.7 | 2.55× faster |
| greater | 3 elements | 261.9 | 102.8 | 2.55× faster |
| isfinite | 3 elements | 247.0 | 96.8 | 2.55× faster |
| arange | 3 elements | 280.8 | 110.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,250.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| vstack | 1,024 elements | 1,571.6 | 613.2 | 2.56× faster |
| reshape | 3 elements | 510.4 | 199.1 | 2.56× faster |
| integer operator.absolute | 3 elements, int64 | 239.3 | 93.3 | 2.56× faster |
| Array method: prod | 3 elements | 418.7 | 163.2 | 2.57× faster |
| shape | 3 elements | 184.6 | 71.8 | 2.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,632.0 | 1,023.5 | 2.57× faster |
| shape | 1,024 elements | 183.6 | 71.3 | 2.58× faster |
| 2D vector unary plus | pre-existing rows | 241.6 | 93.8 | 2.58× faster |
| diag | 3 elements | 767.1 | 297.5 | 2.58× faster |
| integer operator.invert | 1,024 elements, int64 | 455.9 | 176.7 | 2.58× faster |
| log2 | 1,024 elements | 3,510.3 | 1,360.5 | 2.58× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,032.0 | 1,174.0 | 2.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| squeeze | 1 × 3 | 201.1 | 77.8 | 2.58× faster |
| Array method: max | 3 elements | 369.9 | 143.1 | 2.58× faster |
| Output reuse: cos | 512 × 3, float64 | 5,545.5 | 2,145.3 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,450.5 | 5,200.0 | 2.59× faster |
| round.decimals | 1,024 elements | 1,978.4 | 764.6 | 2.59× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| add | 3 elements | 240.8 | 93.0 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,850.0 | 3,800.0 | 2.59× faster |
| integer less | 3 elements, int64 | 260.3 | 100.4 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,534.0 | 975.0 | 2.60× faster |
| array equal | 1,024 elements | 1,004.8 | 386.6 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,925.0 | 1,124.5 | 2.60× faster |
| 3D vector absolute value | pre-existing rows | 226.3 | 86.9 | 2.60× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,092.2 | 419.1 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 2,800.0 | 2.61× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,314.0 | 1,267.0 | 2.62× faster |
| Array method: min | 3 elements | 371.2 | 141.8 | 2.62× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,379.0 | 2,054.0 | 2.62× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,550.0 | 2,500.0 | 2.62× faster |
| Arguments: index range | 512 × 3, float64 | 16,606.5 | 6,333.4 | 2.62× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,072.2 | 408.9 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,900.0 | 5,300.0 | 2.62× faster |
| array equiv | 1,024 elements | 1,225.3 | 467.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,047.0 | 780.0 | 2.62× faster |
| Output reuse: equal | 8 × 3, float64 | 418.9 | 159.6 | 2.62× faster |
| Output reuse: greater equal | 8 × 3, float64 | 418.9 | 159.6 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| eye | 32 × 32 | 863.6 | 328.8 | 2.63× faster |
| diagonal | 1 × 3 | 503.1 | 191.1 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,827.0 | 1,072.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,827.0 | 1,072.0 | 2.64× faster |
| operator.floordiv | 1,024 elements | 1,224.8 | 464.1 | 2.64× faster |
| 2D vector negation | pre-existing rows | 244.4 | 92.6 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,228.0 | 1,222.0 | 2.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,886.3 | 711.6 | 2.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 2,450.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,800.0 | 5,200.5 | 2.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 423.9 | 159.6 | 2.66× faster |
| Output reuse: less | 8 × 3, float64 | 423.9 | 159.6 | 2.66× faster |
| Arguments: unique equal nan | 512 elements | 6,153.9 | 2,314.0 | 2.66× faster |
| atleast 1d | 1,024 elements | 205.6 | 77.3 | 2.66× faster |
| diagonal | 32 × 32 | 506.1 | 190.2 | 2.66× faster |
| arctan2 | 1,024 elements | 7,555.6 | 2,839.0 | 2.66× faster |
| transpose | 1 × 3 | 310.8 | 116.7 | 2.66× faster |
| searchsorted | 1,024 elements | 8,523.0 | 3,198.2 | 2.66× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,509.0 | 1,316.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| sin out | 512 elements | 1,900.9 | 711.6 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,650.0 | 5,100.0 | 2.68× faster |
| atleast 2d | 3 elements | 371.7 | 138.7 | 2.68× faster |
| transpose | 16 × 64 | 311.8 | 116.2 | 2.68× faster |
| int64 | scalar 3 | 191.7 | 71.4 | 2.68× faster |
| Output reuse: greater | 8 × 3, float64 | 428.9 | 159.6 | 2.69× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,400.0 | 2.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,598.7 | 594.6 | 2.69× faster |
| subtract | 3 elements | 243.6 | 90.6 | 2.69× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,413.7 | 897.7 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,450.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,500.0 | 3,900.0 | 2.69× faster |
| integer operator.remainder | 3 elements, int64 | 277.1 | 102.7 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| multiply | 3 elements | 240.4 | 89.0 | 2.70× faster |
| around.decimals | 1,024 elements | 1,965.9 | 727.2 | 2.70× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| copysign | 1,024 elements | 747.1 | 276.0 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,240.5 | 1,559.0 | 2.72× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,221.8 | 448.8 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,900.0 | 4,000.0 | 2.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,925.0 | 1,072.0 | 2.73× faster |
| operator.left shift | 3 elements | 291.8 | 106.9 | 2.73× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,061.1 | 4,036.1 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,700.0 | 3,900.0 | 2.74× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,383.3 | 2,324.9 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,680.5 | 975.0 | 2.75× faster |
| in-place mod | 1,024 elements | 2,194.0 | 798.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 438.9 | 159.6 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,750.0 | 3,900.0 | 2.76× faster |
| take | 1,024 elements | 1,243.7 | 451.2 | 2.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,500.0 | 3,800.0 | 2.76× faster |
| sinh | 1,024 elements | 6,018.8 | 2,178.2 | 2.76× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,238.6 | 2,255.1 | 2.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,915.5 | 692.1 | 2.77× faster |
| full like | 1,024 elements | 720.9 | 260.4 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,800.0 | 3,900.0 | 2.77× faster |
| Arguments: index tuple | 512 × 3, float64 | 967.5 | 349.1 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.0 | 1,100.0 | 2.77× faster |
| Output reuse: left shift | 512 × 3, int64 | 748.0 | 269.4 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,450.5 | 1,600.0 | 2.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,150.0 | 2.78× faster |
| array equiv | 3 elements | 1,009.3 | 362.7 | 2.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 4,200.0 | 2.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,814.0 | 1,369.0 | 2.79× faster |
| atleast 2d | 1,024 elements | 385.2 | 138.2 | 2.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.5 | 2,400.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,250.5 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,738.0 | 978.0 | 2.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,377.0 | 5,849.0 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,000.5 | 2,500.0 | 2.80× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,129.9 | 760.4 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,950.0 | 3,900.5 | 2.81× faster |
| Arguments: take clip | 8 × 3, float64 | 728.1 | 259.3 | 2.81× faster |
| flip | 3 elements | 340.7 | 121.2 | 2.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,250.5 | 800.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,800.0 | 4,550.0 | 2.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,550.0 | 3,750.0 | 2.81× faster |
| unravel index | 3 elements | 512.6 | 182.2 | 2.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,727.8 | 967.9 | 2.82× faster |
| 3D vector negation | pre-existing rows | 244.4 | 86.7 | 2.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,679.0 | 1,657.0 | 2.82× faster |
| eye | 2 × 2 | 649.6 | 230.0 | 2.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,340.0 | 828.5 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 4,000.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,600.5 | 3,750.5 | 2.83× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,900.0 | 3,850.0 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,900.0 | 3,850.0 | 2.83× faster |
| Output reuse: logical not | 512 × 3, float64 | 847.8 | 299.4 | 2.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,325.0 | 1,173.5 | 2.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,325.0 | 1,173.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 1,250.0 | 2.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 907.6 | 319.2 | 2.84× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,107.1 | 389.1 | 2.85× faster |
| integer pow | 1,024 elements, int64 | 1,287.8 | 452.5 | 2.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,607.0 | 1,267.0 | 2.85× faster |
| Output reuse: std | 512 × 3, float64 | 14,467.1 | 5,078.8 | 2.85× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,140.6 | 399.7 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,950.0 | 683.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,150.0 | 2,500.0 | 2.86× faster |
| integer power | 1,024 elements, int64 | 1,290.2 | 450.7 | 2.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.5 | 1,100.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,150.0 | 2.87× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,242.0 | 780.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,250.0 | 2.88× faster |
| normalize | 1,024 elements | 1,676.4 | 582.0 | 2.88× faster |
| flip | 1,024 elements | 352.2 | 122.2 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,655.5 | 1,268.0 | 2.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,750.0 | 1,300.0 | 2.88× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,465.4 | 2,584.4 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| count nonzero | 3 elements | 226.6 | 78.4 | 2.89× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,803.4 | 623.9 | 2.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,948.5 | 1,365.0 | 2.89× faster |
| integer operator.power | 1,024 elements, int64 | 1,310.8 | 452.9 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 277.5 | 95.8 | 2.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,836.0 | 978.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| Output reuse: stack | 8 × 3, float64 | 1,476.1 | 508.9 | 2.90× faster |
| divmod | 3 elements | 538.7 | 185.7 | 2.90× faster |
| frombuffer.offset | 3 elements | 385.8 | 132.8 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| arange | 1,024 elements | 555.7 | 190.9 | 2.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,412.0 | 1,170.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| Arguments: std correction | 512 × 3, float64 | 14,706.4 | 5,041.8 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 5,400.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 498.7 | 169.6 | 2.94× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 558.5 | 189.6 | 2.95× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,159.2 | 731.1 | 2.95× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,100.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 528.0 | 178.7 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,550.5 | 1,200.0 | 2.96× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,759.5 | 594.6 | 2.96× faster |
| 2D vector addition | pre-existing rows | 265.0 | 89.4 | 2.96× faster |
| 3D vector addition | pre-existing rows | 268.5 | 90.5 | 2.97× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,211.3 | 1,756.1 | 2.97× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,645.5 | 1,565.0 | 2.97× faster |
| stack | 1,024 elements | 1,715.0 | 576.5 | 2.97× faster |
| trace | 32 × 32 | 763.6 | 256.5 | 2.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,974.0 | 662.8 | 2.98× faster |
| where(condition): 2d | 512 × 2 | 4,035.7 | 1,355.0 | 2.98× faster |
| frombuffer | 1,024 elements | 221.6 | 74.4 | 2.98× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,150.5 | 2,400.0 | 2.98× faster |
| array equal | 3 elements | 808.7 | 271.4 | 2.98× faster |
| random.randint | 1,024 elements | 8,104.3 | 2,717.6 | 2.98× faster |
| bool | scalar 1,024 | 190.7 | 63.9 | 2.98× faster |
| intp | scalar 1,024 | 213.1 | 71.4 | 2.98× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,825.2 | 608.6 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,679.0 | 1,560.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,340.0 | 780.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,934.0 | 978.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 999.9 | 3.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 748.0 | 249.3 | 3.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,801.9 | 1,267.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,047.0 | 682.0 | 3.00× faster |
| nanmin | 1,024 elements, finite/NaN | 1,654.0 | 549.0 | 3.01× faster |
| Output reuse: round | 512 × 3, float64 | 917.6 | 304.3 | 3.02× faster |
| Output reuse: log | 512 × 3, float64 | 5,316.0 | 1,756.1 | 3.03× faster |
| ones | 1,024 elements | 732.0 | 241.6 | 3.03× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,251.0 | 4,350.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,330.6 | 3,053.3 | 3.06× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 488.7 | 159.7 | 3.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,776.5 | 1,560.0 | 3.06× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 488.7 | 159.6 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,450.0 | 800.0 | 3.06× faster |
| trace | 1 × 3 | 750.1 | 244.6 | 3.07× faster |
| Output reuse: sin | 512 × 3, float64 | 5,879.6 | 1,915.8 | 3.07× faster |
| 2D vector subtraction | pre-existing rows | 266.4 | 86.8 | 3.07× faster |
| logical xor | 1,024 elements | 845.6 | 275.5 | 3.07× faster |
| ix  | 1,024 elements | 1,548.3 | 504.2 | 3.07× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,911.5 | 1,272.0 | 3.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,700.5 | 2,500.0 | 3.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 270.2 | 87.7 | 3.08× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,200.5 | 3.08× faster |
| 2D vector component-wise multiplication | pre-existing rows | 268.6 | 87.0 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,944.9 | 628.4 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,550.0 | 4,050.0 | 3.10× faster |
| 3D vector subtraction | pre-existing rows | 268.4 | 86.6 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,730.0 | 877.0 | 3.11× faster |
| Output reuse: positive | 512 × 3, float64 | 807.8 | 259.5 | 3.11× faster |
| Output reuse: left shift | 8 × 3, int64 | 498.7 | 159.6 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 498.7 | 159.6 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,750.0 | 1,200.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,450.0 | 4,300.0 | 3.13× faster |
| Output reuse: argmax | 8 × 3, float64 | 688.2 | 219.4 | 3.14× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,652.3 | 526.4 | 3.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,660.7 | 528.7 | 3.14× faster |
| outer | 1,024 elements | 6,252.8 | 1,990.1 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,014.5 | 1,277.2 | 3.14× faster |
| fliplr | 1,024 elements | 287.4 | 91.3 | 3.15× faster |
| Array protocol: iter | 3 int64 elements | 427.0 | 135.4 | 3.15× faster |
| nanmax | 1,024 elements, finite/NaN | 1,657.0 | 524.0 | 3.16× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,365.0 | 431.5 | 3.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,704.0 | 1,170.0 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,704.0 | 1,170.0 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| fliplr | 3 elements | 282.4 | 88.8 | 3.18× faster |
| intp | scalar 3 | 217.6 | 68.4 | 3.18× faster |
| matmul | 3 elements | 429.2 | 134.9 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 382.2 | 119.8 | 3.19× faster |
| positive | 1,024 elements | 575.1 | 180.2 | 3.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.5 | 2,350.0 | 3.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,681.5 | 526.4 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,119.0 | 975.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,130.0 | 978.0 | 3.20× faster |
| broadcast arrays | 3 elements | 907.9 | 283.0 | 3.21× faster |
| flatnonzero | 3 elements | 749.6 | 233.6 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,400.0 | 2,300.0 | 3.22× faster |
| int64 | scalar 1,024 | 214.1 | 66.4 | 3.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,472.0 | 1,076.0 | 3.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| Output reuse: sum | 512 × 3, float64 | 4,812.4 | 1,486.8 | 3.24× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,802.0 | 1,170.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| broadcast arrays | 1,024 elements | 924.8 | 284.0 | 3.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,881.4 | 575.1 | 3.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,818.0 | 555.6 | 3.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| moveaxis | 16 × 64 | 1,917.8 | 585.7 | 3.27× faster |
| all | 1,024 elements | 1,228.9 | 375.3 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,250.0 | 3.28× faster |
| Arguments: interp period | 512 elements | 9,001.4 | 2,742.8 | 3.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| Array method: sum | 1,024 elements | 536.1 | 163.0 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 16,265.6 | 4,935.1 | 3.30× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 476.7 | 143.9 | 3.31× faster |
| random.rand | 3 elements | 376.3 | 113.3 | 3.32× faster |
| linalg.norm | 1,024 elements | 1,046.5 | 314.8 | 3.32× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,899.0 | 1,170.0 | 3.33× faster |
| stack | 3 elements | 1,259.5 | 376.8 | 3.34× faster |
| linspace: dtype=float64 | 512 samples | 2,914.7 | 867.6 | 3.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,200.0 | 1,250.0 | 3.36× faster |
| Array method: prod | 1,024 elements | 1,424.9 | 423.7 | 3.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,922.5 | 1,462.0 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,050.0 | 1,200.0 | 3.38× faster |
| Output reuse: argmin | 8 × 3, float64 | 708.2 | 209.5 | 3.38× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,303.0 | 1,272.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.5 | 1,300.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.5 | 1,300.0 | 3.38× faster |
| cumprod | 1,024 elements | 3,759.5 | 1,107.4 | 3.39× faster |
| Arguments: full like shape | 8 × 3, float64 | 812.9 | 239.4 | 3.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| diff | 1,024 elements | 1,687.4 | 493.6 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,450.0 | 1,300.0 | 3.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,803.4 | 526.4 | 3.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,603.6 | 467.9 | 3.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 700.0 | 3.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| integer remainder | 1,024 elements, int64 | 1,527.9 | 445.3 | 3.43× faster |
| diff | 3 elements | 1,377.0 | 401.3 | 3.43× faster |
| frombuffer.offset | 1,024 elements | 388.8 | 113.3 | 3.43× faster |
| integer mod | 1,024 elements, int64 | 1,532.6 | 446.5 | 3.43× faster |
| 2D vector addition | indexed row, tuple as right operand | 497.7 | 144.9 | 3.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,085.0 | 4,679.5 | 3.44× faster |
| Arguments: ones like shape | 8 × 3, float64 | 822.9 | 239.4 | 3.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,600.0 | 3.44× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,530.7 | 444.8 | 3.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.5 | 4,500.0 | 3.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,022.0 | 877.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,950.0 | 2,300.0 | 3.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,743.5 | 1,369.5 | 3.46× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,149.3 | 618.4 | 3.48× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 802.9 | 229.4 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,603.7 | 458.2 | 3.50× faster |
| take | 3 elements | 639.3 | 182.2 | 3.51× faster |
| squared distance | 1,024 elements | 1,160.8 | 329.7 | 3.52× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,476.9 | 419.2 | 3.52× faster |
| log10 | 1,024 elements | 5,099.3 | 1,446.3 | 3.53× faster |
| moveaxis | 1 × 3 | 1,920.8 | 544.3 | 3.53× faster |
| ones like | 1,024 elements | 859.6 | 243.5 | 3.53× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 503.8 | 142.7 | 3.53× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,950.0 | 1,400.0 | 3.54× faster |
| isneginf | 1,024 elements | 1,051.7 | 297.4 | 3.54× faster |
| 2D vector addition | indexed row, tuple as left operand | 522.3 | 147.6 | 3.54× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 520.2 | 147.0 | 3.54× faster |
| ix  | 3 elements | 1,692.8 | 478.1 | 3.54× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.9 | 147.2 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,750.0 | 1,900.0 | 3.55× faster |
| mod | 1,024 elements | 4,235.5 | 1,186.3 | 3.57× faster |
| zeros like: dtype=float | 8 elements | 731.1 | 204.7 | 3.57× faster |
| meshgrid | two 32-element vectors | 7,340.7 | 2,053.3 | 3.58× faster |
| degrees | 1,024 elements | 1,036.0 | 289.5 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.0 | 145.0 | 3.58× faster |
| Arguments: searchsorted right | 8 elements | 678.3 | 189.5 | 3.58× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,184.3 | 608.4 | 3.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,686.5 | 467.9 | 3.60× faster |
| identity | 32 × 32 | 1,220.3 | 338.3 | 3.61× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 509.2 | 141.1 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 522.5 | 144.4 | 3.62× faster |
| matmul | 1,024 elements | 775.6 | 214.1 | 3.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,900.0 | 800.0 | 3.62× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,238.1 | 341.2 | 3.63× faster |
| Arguments: index range | 8 × 3, float64 | 1,521.0 | 418.9 | 3.63× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 534.1 | 146.8 | 3.64× faster |
| Array method: sum | 3 elements | 369.6 | 101.4 | 3.64× faster |
| remainder | 1,024 elements | 4,321.0 | 1,184.6 | 3.65× faster |
| 3D vector addition | indexed row, tuple as left operand | 535.9 | 146.9 | 3.65× faster |
| Array method: any | 1,024 elements | 860.9 | 235.1 | 3.66× faster |
| Output reuse: radians | 512 × 3, float64 | 1,466.2 | 399.1 | 3.67× faster |
| argmax | 1,024 elements | 1,016.2 | 276.5 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,040.5 | 2,729.5 | 3.68× faster |
| 3D vector addition | indexed row, tuple as right operand | 537.0 | 145.9 | 3.68× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,122.0 | 304.2 | 3.69× faster |
| deg2rad | 1,024 elements | 1,033.9 | 280.3 | 3.69× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,511.0 | 409.4 | 3.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,300.0 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 456.3 | 123.5 | 3.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,607.0 | 975.0 | 3.70× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 536.1 | 144.8 | 3.70× faster |
| Arguments: fromiter count | 512 Python integers | 7,540.3 | 2,034.7 | 3.71× faster |
| vecdot | 3 elements | 357.3 | 96.3 | 3.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,534.0 | 682.0 | 3.72× faster |
| radians | 1,024 elements | 1,044.2 | 281.0 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,997.0 | 1,072.0 | 3.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,730.0 | 731.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 527.5 | 141.1 | 3.74× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,384.0 | 2,242.0 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 539.9 | 144.3 | 3.74× faster |
| count nonzero | 1,024 elements | 510.6 | 136.3 | 3.75× faster |
| rollaxis | 1 × 3 | 491.9 | 131.2 | 3.75× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,705.3 | 987.4 | 3.75× faster |
| broadcast shapes | 3 elements | 896.9 | 238.1 | 3.77× faster |
| rad2deg | 1,024 elements | 1,034.3 | 273.8 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,314.0 | 877.0 | 3.78× faster |
| broadcast shapes | 1,024 elements | 892.4 | 236.1 | 3.78× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,476.2 | 389.1 | 3.79× faster |
| linspace: dtype=int64 | 512 samples | 3,480.1 | 916.3 | 3.80× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| linspace: dtype=bool | 512 samples | 3,187.7 | 838.3 | 3.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,896.0 | 497.2 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,041.0 | 2,632.0 | 3.81× faster |
| 3D vector subtraction | existing row, tuple as left operand | 421.0 | 110.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,484.0 | 1,170.0 | 3.83× faster |
| linspace: retstep=True | 512 samples | 2,729.5 | 711.6 | 3.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 419.8 | 108.9 | 3.85× faster |
| where | 1,024 elements | 1,057.2 | 273.7 | 3.86× faster |
| integer true divide | 3 elements, int64 | 526.1 | 136.1 | 3.87× faster |
| integer divide | 3 elements, int64 | 523.2 | 135.2 | 3.87× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 538.7 | 139.0 | 3.88× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,276.7 | 329.3 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.5 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,235.0 | 2,632.0 | 3.89× faster |
| where | 3 elements | 510.3 | 130.8 | 3.90× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,052.2 | 269.3 | 3.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,100.0 | 3.91× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,096.4 | 1,811.0 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,333.0 | 2,632.0 | 3.93× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,600.1 | 1,935.7 | 3.93× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 425.2 | 108.1 | 3.93× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,462.2 | 370.4 | 3.95× faster |
| zeros like: dtype=bool | 8 elements | 731.1 | 185.2 | 3.95× faster |
| expand dims | 3 elements | 1,148.0 | 289.4 | 3.97× faster |
| fromiter | 1,024 elements | 13,438.1 | 3,387.3 | 3.97× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,101.9 | 277.2 | 3.98× faster |
| Arguments: searchsorted right | 512 elements | 832.9 | 209.4 | 3.98× faster |
| around | 1,024 elements | 841.0 | 211.1 | 3.98× faster |
| identity | 2 × 2 | 1,001.3 | 251.0 | 3.99× faster |
| ravel multi index | 3 elements | 582.4 | 145.7 | 4.00× faster |
| interp | 3 elements | 483.6 | 120.8 | 4.00× faster |
| integer true divide | 1,024 elements, int64 | 1,161.1 | 288.1 | 4.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 439.6 | 108.9 | 4.04× faster |
| Output reuse: mean | 512 × 3, float64 | 6,029.2 | 1,486.8 | 4.06× faster |
| repeat | 1,024 elements | 1,860.6 | 458.7 | 4.06× faster |
| hstack | 1,024 elements | 1,344.0 | 330.7 | 4.06× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,321.6 | 324.1 | 4.08× faster |
| Array method: all | 3 elements | 604.6 | 148.1 | 4.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| ptp | 1,024 elements | 1,419.4 | 345.7 | 4.11× faster |
| 2D vector addition | existing row, tuple as right operand | 447.4 | 108.9 | 4.11× faster |
| 2D vector subtraction | existing row, tuple as left operand | 451.0 | 109.3 | 4.13× faster |
| integer divide | 1,024 elements, int64 | 1,187.2 | 287.6 | 4.13× faster |
| 2D vector addition | existing row, tuple as left operand | 446.1 | 107.9 | 4.13× faster |
| zeros like: dtype=int | 8 elements | 848.1 | 204.7 | 4.14× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,680.4 | 887.7 | 4.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,918.0 | 2,632.0 | 4.15× faster |
| broadcast to | 1,024 elements | 1,612.1 | 387.8 | 4.16× faster |
| zeros like: dtype=bool | 512 elements | 770.2 | 185.2 | 4.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,297.6 | 3,431.0 | 4.17× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 450.2 | 107.3 | 4.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.5 | 107.6 | 4.20× faster |
| unique: return index | 512 elements | 7,428.2 | 1,769.3 | 4.20× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,543.5 | 6,541.1 | 4.21× faster |
| 2D vector subtraction | existing row, tuple as right operand | 454.4 | 107.7 | 4.22× faster |
| 3D vector addition | existing row, tuple as left operand | 462.6 | 109.5 | 4.22× faster |
| broadcast to | 3 elements | 1,648.9 | 390.3 | 4.22× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,150.5 | 2,400.0 | 4.23× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,710.0 | 1,346.5 | 4.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,480.9 | 584.9 | 4.24× faster |
| full like | 3 elements | 524.9 | 123.7 | 4.24× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,101.4 | 1,665.7 | 4.26× faster |
| isposinf | 1,024 elements | 1,274.7 | 297.8 | 4.28× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.9 | 103.7 | 4.28× faster |
| 3D vector addition | existing row, tuple as right operand | 469.2 | 109.6 | 4.28× faster |
| array split | 1,024 elements | 4,536.8 | 1,057.6 | 4.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 1,300.0 | 4.31× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,597.5 | 1,995.6 | 4.31× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,428.4 | 1,027.3 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,450.0 | 800.0 | 4.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,017.9 | 467.9 | 4.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,504.5 | 2,193.5 | 4.33× faster |
| full | 3 elements | 424.1 | 97.8 | 4.34× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,471.1 | 339.2 | 4.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 466.7 | 107.6 | 4.34× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,782.5 | 1,102.5 | 4.34× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,000.0 | 2,300.0 | 4.35× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,772.5 | 1,097.6 | 4.35× faster |
| cumsum | 1,024 elements | 3,755.3 | 863.1 | 4.35× faster |
| operator.matmul | 3 elements | 376.3 | 86.3 | 4.36× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,137.0 | 259.5 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as right operand | 469.5 | 107.0 | 4.39× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 457.4 | 104.0 | 4.40× faster |
| rollaxis | 16 × 64 | 491.9 | 111.8 | 4.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| distance | 1,024 elements | 1,585.1 | 360.2 | 4.40× faster |
| interp | 1,024 elements | 3,084.9 | 694.7 | 4.44× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,899.0 | 878.0 | 4.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,237.5 | 1,852.1 | 4.45× faster |
| Output reuse: round | 8 × 3, float64 | 688.2 | 154.7 | 4.45× faster |
| meshgrid | two 3-element vectors | 6,648.4 | 1,494.3 | 4.45× faster |
| array split | 3 elements | 3,894.9 | 873.9 | 4.46× faster |
| repeat | 3 elements | 627.9 | 140.7 | 4.46× faster |
| interp.unordered | 3 elements | 463.7 | 103.8 | 4.47× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,657.2 | 370.5 | 4.47× faster |
| inner | 3 elements | 424.2 | 94.8 | 4.47× faster |
| Output reuse: var | 512 × 3, float64 | 13,998.3 | 3,128.2 | 4.47× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,602.0 | 2,144.0 | 4.48× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,846.0 | 2,193.5 | 4.49× faster |
| linspace: endpoint=False | 512 samples | 2,544.3 | 565.4 | 4.50× faster |
| integer operator.true divide | 3 elements, int64 | 556.3 | 123.3 | 4.51× faster |
| split | 1,024 elements | 5,021.4 | 1,110.0 | 4.52× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,206.5 | 6,229.0 | 4.53× faster |
| expand dims | 1,024 elements | 1,153.5 | 253.9 | 4.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,996.0 | 878.0 | 4.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| dot | 1,024 elements | 687.8 | 150.9 | 4.56× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,137.0 | 249.3 | 4.56× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,358.0 | 2,047.0 | 4.57× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,835.0 | 837.8 | 4.58× faster |
| round | 1,024 elements | 823.4 | 179.7 | 4.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,088.0 | 2,632.0 | 4.59× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,106.7 | 1,107.1 | 4.61× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.5 | 331.4 | 4.62× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,081.7 | 1,097.2 | 4.63× faster |
| split | 3 elements | 4,425.0 | 953.8 | 4.64× faster |
| Arguments: index memoryview | 8 × 3, float64 | 972.5 | 209.4 | 4.64× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,553.0 | 2,047.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| array | 1,024 elements | 17,533.4 | 3,728.4 | 4.70× faster |
| zeros like: dtype=float | 512 elements | 872.5 | 185.2 | 4.71× faster |
| Array method: mean | 1,024 elements | 1,482.3 | 314.4 | 4.71× faster |
| Output reuse: take | 512 × 3, float64 | 2,074.6 | 439.0 | 4.73× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,120.2 | 448.4 | 4.73× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,468.5 | 518.9 | 4.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,022.0 | 633.5 | 4.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,044.0 | 1,267.0 | 4.77× faster |
| zeros like: dtype=int | 512 elements | 887.1 | 185.2 | 4.79× faster |
| Arguments: var correction | 512 × 3, float64 | 14,103.1 | 2,942.3 | 4.79× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,538.3 | 528.6 | 4.80× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,013.1 | 419.2 | 4.80× faster |
| vecdot | 1,024 elements | 764.6 | 158.2 | 4.83× faster |
| Array protocol: reversed | 1,024 int64 elements | 23,622.9 | 4,884.9 | 4.84× faster |
| 3D vector dot product | pre-existing rows | 337.1 | 69.5 | 4.85× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,037.4 | 5,361.6 | 4.86× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,037.3 | 419.2 | 4.86× faster |
| squared length | 1,024 elements | 712.4 | 145.7 | 4.89× faster |
| prod | 1,024 elements | 1,908.8 | 389.1 | 4.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,665.6 | 339.3 | 4.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,176.9 | 239.4 | 4.92× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,722.6 | 957.9 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,189.0 | 1,657.0 | 4.94× faster |
| Output reuse: amax | 512 × 3, float64 | 8,537.6 | 1,726.2 | 4.95× faster |
| operator.matmul | 1,024 elements | 753.1 | 151.7 | 4.96× faster |
| Array protocol: iter | 1,024 int64 elements | 23,663.0 | 4,765.1 | 4.97× faster |
| Output reuse: sum | 8 × 3, float64 | 1,167.0 | 234.3 | 4.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,218.6 | 5,015.5 | 5.03× faster |
| Output reuse: stack | 512 × 3, float64 | 4,817.4 | 957.9 | 5.03× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,846.4 | 565.4 | 5.03× faster |
| inner | 1,024 elements | 797.1 | 158.2 | 5.04× faster |
| Output reuse: prod | 8 × 3, float64 | 1,107.1 | 219.4 | 5.05× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,586.8 | 2,887.4 | 5.05× faster |
| Output reuse: logical xor | 8 × 3, float64 | 907.6 | 179.5 | 5.06× faster |
| Arguments: unique options | 512 elements | 14,746.4 | 2,912.4 | 5.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| dot | 3 elements | 355.6 | 70.0 | 5.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| clip | 1,024 elements | 1,651.8 | 323.2 | 5.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,349.4 | 458.1 | 5.13× faster |
| nonzero | 1,024 elements | 2,295.3 | 445.2 | 5.16× faster |
| argwhere | 1,024 elements | 3,227.7 | 625.7 | 5.16× faster |
| Output reuse: logical and | 8 × 3, float64 | 927.6 | 179.5 | 5.17× faster |
| Output reuse: prod | 512 × 3, float64 | 4,363.5 | 843.1 | 5.18× faster |
| 2D vector cross product | pre-existing rows | 362.4 | 70.0 | 5.18× faster |
| flatnonzero | 1,024 elements | 2,640.7 | 509.6 | 5.18× faster |
| amin | 1,024 elements | 973.2 | 186.5 | 5.22× faster |
| Output reuse: amax | 8 × 3, float64 | 1,216.8 | 229.4 | 5.30× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,405.0 | 2,145.0 | 5.32× faster |
| Output reuse: isneginf | 8 × 3, float64 | 797.9 | 149.7 | 5.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| amax | 1,024 elements | 988.0 | 185.2 | 5.33× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,730.2 | 698.2 | 5.34× faster |
| Output reuse: logical or | 8 × 3, float64 | 907.6 | 169.6 | 5.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 11,502.5 | 2,145.0 | 5.36× faster |
| bincount | 1,024 elements | 1,105.5 | 206.1 | 5.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| random.uniform | 3 elements | 968.2 | 178.2 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,795.3 | 329.1 | 5.46× faster |
| Output reuse: all | 8 × 3, float64 | 1,147.0 | 209.5 | 5.47× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,915.0 | 349.2 | 5.48× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,795.0 | 2,145.0 | 5.50× faster |
| Output reuse: amin | 8 × 3, float64 | 1,206.8 | 219.4 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,950.5 | 900.0 | 5.50× faster |
| vector norm: ord=1, axis=0 | 8 elements | 965.1 | 175.4 | 5.50× faster |
| Output reuse: any | 8 × 3, float64 | 1,157.0 | 209.5 | 5.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,650.5 | 1,200.0 | 5.54× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,757.6 | 857.8 | 5.55× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,082.1 | 194.9 | 5.55× faster |
| Output reuse: take | 8 × 3, float64 | 997.4 | 179.6 | 5.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,780.3 | 319.2 | 5.58× faster |
| searchsorted | 3 elements | 565.0 | 101.3 | 5.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.1 | 1,200.0 | 5.58× faster |
| 2D vector dot product | pre-existing rows | 388.9 | 69.6 | 5.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,990.0 | 2,145.0 | 5.59× faster |
| Array method: mean | 3 elements | 1,300.6 | 231.6 | 5.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| linalg.det | 32 × 32 | 5,658.3 | 1,001.0 | 5.65× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,737.6 | 837.8 | 5.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,649.5 | 2,047.0 | 5.69× faster |
| diagflat | 32 elements | 2,570.3 | 451.2 | 5.70× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,492.8 | 1,486.8 | 5.71× faster |
| Array protocol: contains | 1,024 int64 elements | 1,143.0 | 199.9 | 5.72× faster |
| hstack | 3 elements | 893.5 | 154.3 | 5.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,485.8 | 429.0 | 5.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 1,000.0 | 5.80× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,071.9 | 528.6 | 5.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,749.1 | 2,529.7 | 5.83× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,515.0 | 428.9 | 5.86× faster |
| linspace: dtype=int64 | 8 samples | 2,929.4 | 497.1 | 5.89× faster |
| argmin | 1,024 elements | 974.7 | 165.2 | 5.90× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,359.0 | 399.7 | 5.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,100.0 | 5.91× faster |
| determinant | 32 × 32 | 5,894.1 | 992.8 | 5.94× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,171.5 | 867.7 | 5.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,636.9 | 1,433.0 | 6.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,050.5 | 1,000.0 | 6.05× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,570.9 | 259.3 | 6.06× faster |
| ptp | 3 elements | 1,203.4 | 198.6 | 6.06× faster |
| ravel multi index | 1,024 elements | 3,637.9 | 597.9 | 6.08× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,645.7 | 269.4 | 6.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,400.0 | 1,200.0 | 6.17× faster |
| 3D vector squared length | pre-existing rows | 414.7 | 67.1 | 6.18× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,145.4 | 185.2 | 6.18× faster |
| 2D vector squared length | pre-existing rows | 414.6 | 66.6 | 6.23× faster |
| argmax | 3 elements | 711.7 | 114.3 | 6.23× faster |
| unique: return index | 8 elements | 2,490.7 | 399.7 | 6.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,304.7 | 1,481.7 | 6.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,900.0 | 1,250.0 | 6.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 900.0 | 6.33× faster |
| sum | 1,024 elements | 1,072.4 | 169.1 | 6.34× faster |
| squared length | 3 elements | 410.4 | 64.7 | 6.34× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,046.6 | 1,107.6 | 6.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,850.0 | 1,700.0 | 6.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,148.7 | 1,432.9 | 6.38× faster |
| diagflat | 3 elements | 2,276.4 | 354.9 | 6.41× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.5 | 1,100.0 | 6.46× faster |
| around | 3 elements | 670.8 | 103.8 | 6.46× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,140.6 | 175.5 | 6.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,366.5 | 209.5 | 6.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 977.4 | 149.7 | 6.53× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,900.0 | 900.0 | 6.56× faster |
| argmin | 3 elements | 693.7 | 105.3 | 6.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,448.1 | 977.5 | 6.60× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,645.7 | 249.3 | 6.60× faster |
| ones | 3 elements | 594.8 | 90.1 | 6.60× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,900.0 | 1,650.5 | 6.60× faster |
| ones like | 3 elements | 666.5 | 100.8 | 6.61× faster |
| zeros like | 1,024 elements | 891.7 | 134.3 | 6.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,001.0 | 900.0 | 6.67× faster |
| linspace: dtype=float64 | 8 samples | 2,607.7 | 390.0 | 6.69× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,221.8 | 179.6 | 6.80× faster |
| isclose | 1,024 elements | 10,278.8 | 1,507.3 | 6.82× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,605.8 | 234.5 | 6.85× faster |
| tile | 1,024 elements | 2,300.3 | 332.4 | 6.92× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,590.9 | 229.5 | 6.93× faster |
| Output reuse: amin | 512 × 3, float64 | 8,517.7 | 1,227.3 | 6.94× faster |
| linspace: retstep=True | 8 samples | 2,378.6 | 341.2 | 6.97× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,753.9 | 394.8 | 6.98× faster |
| any | 3 elements | 1,064.2 | 152.2 | 6.99× faster |
| round | 3 elements | 659.2 | 94.0 | 7.01× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,026.6 | 997.4 | 7.04× faster |
| linspace: dtype=bool | 8 samples | 2,749.0 | 389.9 | 7.05× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,350.0 | 900.0 | 7.06× faster |
| argsort | 3 elements, non-monotonic | 799.1 | 112.3 | 7.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 800.0 | 7.12× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,851.3 | 399.7 | 7.13× faster |
| cumsum | 3 elements | 968.9 | 135.7 | 7.14× faster |
| linspace: endpoint=False | 8 samples | 2,193.3 | 302.2 | 7.26× faster |
| outer | 3 elements | 1,066.2 | 146.2 | 7.29× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,131.3 | 977.4 | 7.30× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,900.0 | 800.0 | 7.38× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,190.2 | 2,054.6 | 7.39× faster |
| zeros like | 3 elements | 675.1 | 90.9 | 7.43× faster |
| indices | 2 × 2 | 1,558.2 | 209.6 | 7.43× faster |
| any | 1,024 elements | 1,230.8 | 165.1 | 7.45× faster |
| allclose | 1,024 elements | 10,458.0 | 1,400.5 | 7.47× faster |
| Arguments: interp period | 8 elements | 5,495.6 | 733.0 | 7.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.5 | 800.0 | 7.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,110.5 | 273.0 | 7.73× faster |
| interp.unordered | 1,024 elements | 35,709.1 | 4,591.6 | 7.78× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,949.9 | 249.3 | 7.82× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,549.3 | 3,382.6 | 7.85× faster |
| mean | 1,024 elements | 1,735.2 | 220.5 | 7.87× faster |
| nansum | 1,024 elements, finite/NaN | 4,006.7 | 502.9 | 7.97× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,695.5 | 209.5 | 8.09× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 23,312.8 | 2,865.9 | 8.13× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,502.1 | 1,535.3 | 8.14× faster |
| prod | 3 elements | 901.0 | 109.3 | 8.24× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,600.0 | 800.0 | 8.25× faster |
| cumprod | 3 elements | 911.7 | 110.0 | 8.29× faster |
| isneginf | 3 elements | 799.7 | 96.3 | 8.30× faster |
| interp.periodic | 3 elements | 5,011.4 | 603.4 | 8.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,477.7 | 2,914.7 | 8.40× faster |
| amin | 3 elements | 875.8 | 103.6 | 8.45× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,555.7 | 2,895.2 | 8.48× faster |
| amax | 3 elements | 880.8 | 103.3 | 8.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,848.1 | 2,885.5 | 8.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,301.4 | 838.4 | 8.71× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,793.7 | 204.7 | 8.76× faster |
| sum | 3 elements | 926.5 | 105.6 | 8.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,920.5 | 2,924.5 | 8.86× faster |
| squared distance | 3 elements | 622.2 | 69.9 | 8.90× faster |
| 2D vector squared distance | pre-existing rows | 623.1 | 69.7 | 8.94× faster |
| clip | 3 elements | 1,265.5 | 140.9 | 8.98× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,100.8 | 2,905.0 | 8.98× faster |
| linalg.norm | 3 elements | 713.9 | 79.4 | 8.99× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,105.6 | 234.0 | 9.00× faster |
| var | 1,024 elements | 5,132.7 | 570.0 | 9.00× faster |
| 3D vector squared distance | pre-existing rows | 625.3 | 69.2 | 9.04× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,315.3 | 2,904.9 | 9.06× faster |
| std | 1,024 elements | 5,562.4 | 613.4 | 9.07× faster |
| Output reuse: mean | 8 × 3, float64 | 2,084.6 | 229.4 | 9.09× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,510.9 | 165.7 | 9.12× faster |
| fabs | 1,024 elements | 1,803.5 | 191.6 | 9.41× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,651.2 | 1,761.3 | 9.45× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,905.0 | 199.6 | 9.54× faster |
| cross | 1,024 × 3 | 14,931.7 | 1,554.0 | 9.61× faster |
| 2D vector length (norm) | pre-existing rows | 733.2 | 75.2 | 9.75× faster |
| 3D vector length (norm) | pre-existing rows | 741.0 | 75.8 | 9.78× faster |
| all | 3 elements | 1,077.5 | 109.9 | 9.80× faster |
| roll | 1,024 elements | 4,159.4 | 421.1 | 9.88× faster |
| sin | 1,024 elements | 3,841.0 | 384.8 | 9.98× faster |
| isposinf | 3 elements | 996.8 | 99.3 | 10.04× faster |
| mean | 3 elements | 1,576.5 | 156.2 | 10.09× faster |
| Output reuse: all | 512 × 3, float64 | 5,096.7 | 503.9 | 10.11× faster |
| distance | 3 elements | 1,007.5 | 99.5 | 10.13× faster |
| 2D vector distance | pre-existing rows | 1,016.1 | 99.4 | 10.22× faster |
| 3D vector distance | pre-existing rows | 1,022.9 | 99.4 | 10.29× faster |
| tan | 1,024 elements | 4,214.3 | 401.7 | 10.49× faster |
| Output reuse: any | 512 × 3, float64 | 4,952.0 | 469.0 | 10.56× faster |
| cos | 1,024 elements | 4,066.8 | 384.9 | 10.57× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,737.8 | 254.4 | 10.76× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,994.9 | 1,466.3 | 10.91× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,438.7 | 219.4 | 11.12× faster |
| nansum | 3 elements, finite/NaN | 2,168.2 | 190.1 | 11.41× faster |
| Arguments: unique equal nan | 8 elements | 4,887.2 | 418.9 | 11.67× faster |
| determinant | 3 × 3 | 1,433.3 | 120.4 | 11.90× faster |
| linalg.det | 3 × 3 | 1,442.3 | 119.3 | 12.09× faster |
| unique: return counts | 8 elements | 4,503.6 | 370.4 | 12.16× faster |
| random.randint | 3 elements | 2,544.9 | 206.6 | 12.32× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,468.7 | 926.1 | 12.38× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,007.3 | 2,144.6 | 12.59× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,081.6 | 389.0 | 13.06× faster |
| 2D vector normalization | pre-existing rows | 1,165.1 | 89.1 | 13.08× faster |
| 3D vector normalization | pre-existing rows | 1,157.8 | 88.5 | 13.08× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,410.8 | 398.9 | 13.56× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,887.2 | 359.0 | 13.61× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,307.9 | 2,139.7 | 13.70× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,833.5 | 497.2 | 13.74× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,733.5 | 2,013.0 | 13.78× faster |
| tile | 3 elements | 1,953.9 | 141.7 | 13.79× faster |
| roll | 3 elements | 3,877.0 | 278.4 | 13.93× faster |
| argwhere | 3 elements | 1,552.4 | 110.9 | 14.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 24,628.8 | 1,744.9 | 14.11× faster |
| nanmax | 3 elements, finite/NaN | 1,572.1 | 111.3 | 14.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,663.8 | 2,095.8 | 14.15× faster |
| linspace | 3 elements | 2,506.1 | 177.0 | 14.16× faster |
| normalize | 3 elements | 1,207.6 | 84.5 | 14.29× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,667.0 | 536.2 | 14.30× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,232.4 | 1,783.9 | 14.71× faster |
| Arguments: var correction | 8 × 3, float64 | 4,991.9 | 339.1 | 14.72× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,310.4 | 1,783.9 | 14.75× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,550.2 | 508.7 | 14.84× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,191.4 | 349.1 | 14.87× faster |
| Arguments: unique options | 8 elements | 7,979.1 | 533.6 | 14.95× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,675.9 | 1,749.8 | 15.25× faster |
| Array protocol: contains | 3 int64 elements | 952.2 | 61.8 | 15.41× faster |
| Arguments: std correction | 8 × 3, float64 | 5,341.1 | 329.1 | 16.23× faster |
| linspace | 1,024 elements | 6,751.4 | 399.6 | 16.90× faster |
| nanmin | 3 elements, finite/NaN | 1,575.6 | 92.8 | 16.98× faster |
| unique | 1,024 elements | 7,568.5 | 428.0 | 17.68× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,511.8 | 1,374.5 | 17.83× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,341.3 | 1,364.7 | 17.84× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,052.8 | 1,335.5 | 18.76× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,262.4 | 1,335.5 | 18.92× faster |
| unique | 3 elements | 4,367.0 | 217.6 | 20.07× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,542.0 | 718.4 | 20.24× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,992.9 | 718.1 | 25.06× faster |
| unique: axis=0, return index | 8 × 2 | 13,779.0 | 453.3 | 30.40× faster |
| std | 3 elements | 4,786.8 | 156.7 | 30.55× faster |
| isclose | 3 elements | 8,438.7 | 266.0 | 31.72× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,769.4 | 609.3 | 32.45× faster |
| unique: axis=0, return counts | 8 × 2 | 16,357.5 | 458.2 | 35.70× faster |
| unique: axis=0, return counts | 512 × 2 | 129,080.7 | 3,548.4 | 36.38× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,203.4 | 3,850.5 | 36.41× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 184,880.7 | 5,066.7 | 36.49× faster |
| var | 3 elements | 4,396.0 | 107.8 | 40.78× faster |
| unique: axis=0, return index | 512 × 2 | 133,209.0 | 3,246.2 | 41.04× faster |
| allclose | 3 elements | 8,298.9 | 151.2 | 54.89× faster |
| cross | 3 elements | 9,857.7 | 89.0 | 110.76× faster |
| 3D vector cross product | pre-existing rows | 10,478.0 | 91.9 | 114.02× faster |
| Array protocol: repr | 3 int64 elements | 12,001.7 | 99.6 | 120.50× faster |
| coplanar | 4 points | 12,402.0 | 46.9 | 264.43× faster |
| coplanar | 1,024 points | 647,062.0 | 888.7 | 728.10× faster |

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

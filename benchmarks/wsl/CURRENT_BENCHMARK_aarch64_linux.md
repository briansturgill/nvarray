# nvarray full benchmark (aarch64, linux)

**2026-12-16 04:31 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1982/1997**
Median nvarray vs NumPy: **2.35× faster** · Average nvarray vs NumPy: **3.88× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D remainder with broadcast output **NumPy wins** | 8 × 3, float64/int64, reversed inputs, strided output | 1,215.0 | 4,554.0 | 3.75× slower |
| 2D not equal with broadcast output **NumPy wins** | 8 × 3, int64/float64, contiguous | 1,417.0 | 4,250.0 | 3.00× slower |
| zeros like: dtype=bool **NumPy wins** | 8 elements | 708.6 | 1,062.8 | 1.50× slower |
| 2D vector component-wise multiplication **NumPy wins** | pre-existing rows | 251.8 | 283.6 | 1.13× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 151.8 | 161.9 | 1.07× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 151.8 | 161.9 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.3 | 60.8 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 56.8 | 59.3 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.3 | 54.1 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 57.8 | 58.8 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 59.3 | 1.02× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 186.5 | 188.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.9 | 52.4 | 1.01× slower |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,012.0 | 1,012.0 | same speed |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 911.0 | 911.0 | same speed |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 709.0 | 708.5 | 1.00× faster |
| Array method: tolist | 3 elements | 121.9 | 118.8 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 81,010.5 | 76,884.6 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,251.0 | 65,671.4 | 1.05× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 860.5 | 810.0 | 1.06× faster |
| Arguments: astype copy | 512 × 3, float64 | 172.0 | 161.9 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,973.9 | 14,982.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 151.8 | 141.6 | 1.07× faster |
| Array method: tobytes | 3 elements | 94.0 | 86.9 | 1.08× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,113.0 | 1,013.0 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,113.5 | 1,012.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 261.6 | 235.5 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,440.5 | 60,671.9 | 1.11× faster |
| Array method: reshape | 1,024 elements | 158.4 | 140.9 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,041.1 | 925.8 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 911.0 | 810.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 911.0 | 810.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 911.0 | 809.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 189.7 | 167.8 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,261.3 | 48,536.5 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 809.0 | 709.0 | 1.14× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 810.0 | 709.0 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 810.0 | 709.0 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 809.5 | 708.0 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 810.0 | 708.0 | 1.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,275.5 | 5,465.0 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 125.1 | 107.6 | 1.16× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,417.0 | 1,215.0 | 1.17× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 961.5 | 809.0 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,262.5 | 1,058.8 | 1.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 911.0 | 759.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,215.0 | 1,012.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,215.0 | 1,012.0 | 1.20× faster |
| Arguments: array copy | 512 × 3, float64 | 172.1 | 141.7 | 1.21× faster |
| Array method: transpose | 1,024 elements | 196.7 | 161.3 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,113.0 | 911.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,113.0 | 910.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,732.0 | 2,226.0 | 1.23× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,620.0 | 1,316.0 | 1.23× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,316.0 | 1,063.0 | 1.24× faster |
| isinf | 1,024 elements | 310.2 | 249.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,012.0 | 809.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,012.0 | 809.0 | 1.25× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 637.5 | 505.9 | 1.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,468.5 | 1,164.0 | 1.26× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,215.0 | 961.5 | 1.26× faster |
| Array method: ravel | 1,024 elements | 107.7 | 85.1 | 1.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,833.0 | 2,226.0 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,417.0 | 1,113.0 | 1.27× faster |
| Output reuse: add | 512 × 3, float64 | 576.8 | 450.3 | 1.28× faster |
| Array method: ravel | 3 elements | 108.5 | 84.7 | 1.28× faster |
| frombuffer.writable | 1,024 elements | 156.4 | 122.0 | 1.28× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,143.6 | 890.5 | 1.28× faster |
| in-place floor divide | 3 elements | 911.0 | 708.0 | 1.29× faster |
| in-place bitwise xor | 3 elements | 911.0 | 708.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 860.5 | 1.29× faster |
| zeros | 1,024 elements | 181.6 | 140.1 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,316.0 | 1,012.0 | 1.30× faster |
| Array method: reshape | 3 elements | 159.3 | 121.9 | 1.31× faster |
| nvarray | 3 elements | 120.9 | 92.4 | 1.31× faster |
| Array method: transpose | 3 elements | 188.2 | 143.4 | 1.31× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,137.0 | 2,378.0 | 1.32× faster |
| atleast 1d | 1,024 elements | 183.2 | 138.4 | 1.32× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,214.0 | 911.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,214.0 | 911.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,214.0 | 911.0 | 1.33× faster |
| in-place bitwise or | 1,024 elements | 1,214.0 | 911.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,214.0 | 910.9 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,417.0 | 1,063.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,215.0 | 911.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,215.0 | 911.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,215.0 | 911.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,215.0 | 911.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,215.0 | 911.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,215.0 | 911.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,215.0 | 911.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,215.0 | 911.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,215.0 | 911.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,215.0 | 910.9 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,215.0 | 910.9 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,214.0 | 910.0 | 1.33× faster |
| in-place bitwise xor | 1,024 elements | 1,214.0 | 910.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,171.1 | 875.3 | 1.34× faster |
| bincount | 3 elements | 217.6 | 162.3 | 1.34× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 627.4 | 465.5 | 1.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,164.0 | 860.5 | 1.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,328.0 | 1,721.0 | 1.35× faster |
| Output reuse: rint | 512 × 3, float64 | 425.1 | 313.7 | 1.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 961.5 | 709.0 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 192.3 | 141.6 | 1.36× faster |
| divide | 1,024 elements | 453.7 | 331.0 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,113.0 | 810.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 810.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 810.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 810.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,113.0 | 810.0 | 1.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 810.0 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 810.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,113.0 | 810.0 | 1.37× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.5 | 810.0 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,113.5 | 810.0 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,113.0 | 809.5 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,113.0 | 809.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,113.0 | 809.0 | 1.38× faster |
| empty | 1,024 elements | 145.4 | 105.6 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,114.0 | 809.0 | 1.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,114.0 | 809.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,114.0 | 809.0 | 1.38× faster |
| minimum | 1,024 elements | 435.8 | 315.2 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,402.7 | 8,239.5 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,665.5 | 6,984.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 911.0 | 658.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 911.0 | 658.0 | 1.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,265.0 | 911.0 | 1.39× faster |
| Output reuse: square | 512 × 3, float64 | 506.0 | 364.3 | 1.39× faster |
| atleast 1d | 3 elements | 198.2 | 141.9 | 1.40× faster |
| empty | 3 elements | 117.5 | 84.1 | 1.40× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,475.5 | 7,489.5 | 1.40× faster |
| Arguments: bincount weights | 8 elements | 354.2 | 253.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,417.0 | 1,012.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,417.0 | 1,012.0 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,126.0 | 1,518.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,126.0 | 1,518.0 | 1.40× faster |
| square | 1,024 elements | 388.4 | 276.4 | 1.41× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,662.0 | 1,893.3 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,523.8 | 5,333.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,529.3 | 8,168.7 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,720.0 | 1,214.5 | 1.42× faster |
| Output reuse: degrees | 8 × 3, float64 | 344.0 | 242.9 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,720.0 | 1,214.0 | 1.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,417.9 | 8,021.9 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,012.0 | 709.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,012.0 | 709.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,012.0 | 709.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,012.5 | 709.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,012.0 | 708.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,012.0 | 708.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,012.0 | 708.0 | 1.43× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,764.5 | 9,615.0 | 1.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,087.9 | 759.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,176.5 | 1,518.0 | 1.43× faster |
| true divide | 1,024 elements | 478.4 | 332.8 | 1.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,328.0 | 1,619.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,164.0 | 809.5 | 1.44× faster |
| where(condition): 1d | 8 elements | 1,660.1 | 1,153.9 | 1.44× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,164.0 | 809.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,315.0 | 911.0 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 526.2 | 364.3 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,316.0 | 911.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,316.0 | 911.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,316.0 | 911.0 | 1.44× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,316.0 | 911.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,316.0 | 911.0 | 1.44× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,316.0 | 911.0 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,315.5 | 910.5 | 1.44× faster |
| maximum | 1,024 elements | 443.6 | 306.8 | 1.45× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,316.0 | 910.0 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,783.5 | 1,924.0 | 1.45× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 425.1 | 293.5 | 1.45× faster |
| nvarray | 1,024 elements | 186.7 | 128.9 | 1.45× faster |
| isnan | 1,024 elements | 309.7 | 213.1 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,239.0 | 2,227.0 | 1.45× faster |
| add | 1,024 elements | 430.1 | 294.5 | 1.46× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,113.0 | 759.0 | 1.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,683.5 | 2,509.7 | 1.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,114.0 | 759.0 | 1.47× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,114.0 | 759.0 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 819.7 | 556.6 | 1.47× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,417.0 | 961.5 | 1.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,417.0 | 961.5 | 1.47× faster |
| multiply | 1,024 elements | 433.5 | 293.7 | 1.48× faster |
| Arguments: transpose axes | 8 × 3, float64 | 404.8 | 273.2 | 1.48× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,953.1 | 1,315.5 | 1.48× faster |
| var | 1,024 elements | 5,251.4 | 3,532.5 | 1.49× faster |
| array | 3 elements | 214.4 | 144.2 | 1.49× faster |
| var | 3 elements | 4,511.0 | 3,023.1 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,214.0 | 810.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,214.0 | 810.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,214.0 | 810.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,214.0 | 810.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,214.0 | 810.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,518.0 | 1,012.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,126.0 | 1,418.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,214.5 | 810.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,214.5 | 810.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 911.0 | 607.5 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 911.0 | 607.5 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,215.0 | 810.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,518.0 | 1,012.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,215.0 | 810.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,215.0 | 810.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,215.0 | 810.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,366.5 | 911.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,215.0 | 810.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,215.0 | 810.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,215.0 | 810.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,215.0 | 810.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,215.0 | 810.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,215.0 | 810.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,063.0 | 708.5 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,643.0 | 2,428.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 334.0 | 222.6 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,214.0 | 809.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 911.0 | 607.0 | 1.50× faster |
| in-place mod | 3 elements | 911.0 | 607.0 | 1.50× faster |
| in-place power | 3 elements | 911.0 | 607.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 911.0 | 607.0 | 1.50× faster |
| in-place bitwise or | 3 elements | 911.0 | 607.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,214.5 | 809.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,215.0 | 809.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,215.0 | 809.0 | 1.50× faster |
| Output reuse: less | 512 × 3, float64 | 536.3 | 354.2 | 1.51× faster |
| Array method: flatten | 3 elements | 149.5 | 98.6 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,453.0 | 2,935.0 | 1.52× faster |
| operator.divmod | 1,024 elements | 1,762.5 | 1,160.9 | 1.52× faster |
| Output reuse: sqrt | 512 × 3, float64 | 829.8 | 546.5 | 1.52× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 3,694.0 | 2,429.5 | 1.52× faster |
| Output reuse: expm1 | 8 × 3, float64 | 354.2 | 232.7 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,225.4 | 4,746.1 | 1.52× faster |
| integer floor divide | 1,024 elements, int64 | 1,121.6 | 734.9 | 1.53× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,935.0 | 1,923.0 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 293.5 | 192.3 | 1.53× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 2,632.0 | 1,721.0 | 1.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,316.0 | 860.5 | 1.53× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,316.0 | 860.0 | 1.53× faster |
| sqrt | 1,024 elements | 508.7 | 332.4 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 400.4 | 261.1 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,328.0 | 1,518.0 | 1.53× faster |
| iterable | 3 elements | 110.0 | 71.7 | 1.53× faster |
| Output reuse: divmod | 8 × 3, float64 | 794.4 | 516.1 | 1.54× faster |
| floor divide | 1,024 elements | 4,252.7 | 2,762.1 | 1.54× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 359.2 | 232.7 | 1.54× faster |
| zeros | 3 elements | 126.4 | 81.8 | 1.55× faster |
| Output reuse: subtract | 512 × 3, float64 | 688.1 | 445.2 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 688.1 | 445.2 | 1.55× faster |
| radians | 3 elements | 209.3 | 135.4 | 1.55× faster |
| random.seed | seed value | 1,253.0 | 809.6 | 1.55× faster |
| deg2rad | 3 elements | 209.9 | 135.6 | 1.55× faster |
| Output reuse: isinf | 512 × 3, float64 | 485.7 | 313.7 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,051.0 | 3,259.4 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,137.0 | 2,024.0 | 1.55× faster |
| greater equal | 1,024 elements | 387.0 | 249.4 | 1.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,985.0 | 1,923.0 | 1.55× faster |
| rad2deg | 3 elements | 206.0 | 132.7 | 1.55× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,061.1 | 3,259.3 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,416.0 | 911.0 | 1.55× faster |
| random.rand | 1,024 elements | 3,676.3 | 2,364.0 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,417.0 | 911.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,417.0 | 911.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,417.0 | 911.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,417.0 | 911.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,417.0 | 911.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,417.0 | 911.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,417.0 | 911.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,417.0 | 910.9 | 1.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,417.0 | 910.9 | 1.56× faster |
| Output reuse: abs | 8 × 3, float64 | 283.3 | 182.1 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,417.0 | 910.5 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,417.0 | 910.5 | 1.56× faster |
| Output reuse: floor | 8 × 3, float64 | 283.4 | 182.1 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 381.8 | 245.3 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,418.0 | 911.0 | 1.56× faster |
| degrees | 3 elements | 211.1 | 135.6 | 1.56× faster |
| power | 3 elements | 254.9 | 163.5 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 3,947.0 | 2,530.0 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 3,948.0 | 2,530.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,265.0 | 810.0 | 1.56× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,265.0 | 809.0 | 1.56× faster |
| add | 3 elements | 237.5 | 151.5 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 709.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 709.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 709.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,113.5 | 709.0 | 1.57× faster |
| pow | 3 elements | 255.1 | 162.4 | 1.57× faster |
| where(condition): 2d | 8 × 2 | 445.4 | 283.4 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 380.5 | 242.1 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,340.0 | 2,125.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 708.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 708.0 | 1.57× faster |
| in-place power | 1,024 elements | 1,113.0 | 708.0 | 1.57× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,114.0 | 708.5 | 1.57× faster |
| Arguments: bincount weights | 512 elements | 986.6 | 627.4 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,113.5 | 708.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,114.0 | 708.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,114.0 | 708.0 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 383.7 | 243.6 | 1.58× faster |
| operator.floordiv | 1,024 elements | 1,144.8 | 726.7 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 3,037.0 | 1,923.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,919.0 | 6,275.0 | 1.58× faster |
| mod | 3 elements | 245.1 | 154.7 | 1.58× faster |
| Array method: astype | 1,024 elements | 430.8 | 271.6 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,733.0 | 1,720.0 | 1.59× faster |
| Array method: copy | 3 elements | 163.9 | 103.1 | 1.59× faster |
| Array protocol: unpickle | 3 int64 elements | 2,421.6 | 1,522.0 | 1.59× faster |
| count nonzero | 1,024 elements | 492.0 | 309.2 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 18,519.5 | 11,638.0 | 1.59× faster |
| fmax | 1,024 elements | 450.6 | 282.8 | 1.59× faster |
| multiply | 3 elements | 237.6 | 148.5 | 1.60× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,059.8 | 3,162.3 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,239.0 | 2,024.0 | 1.60× faster |
| less | 1,024 elements | 394.5 | 246.5 | 1.60× faster |
| ndim | 1,024 elements | 143.4 | 89.6 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,215.0 | 759.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,897.0 | 2,430.0 | 1.60× faster |
| Output reuse: sign | 512 × 3, float64 | 860.1 | 536.3 | 1.60× faster |
| integer operator.greater | 1,024 elements, int64 | 358.8 | 223.3 | 1.61× faster |
| equal | 1,024 elements | 394.8 | 245.4 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,615.0 | 5,971.5 | 1.61× faster |
| integer divmod | 1,024 elements, int64 | 1,848.4 | 1,147.4 | 1.61× faster |
| sinh | 3 elements | 223.1 | 138.4 | 1.61× faster |
| Output reuse: abs | 512 × 3, float64 | 505.9 | 313.7 | 1.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,716.0 | 6,022.0 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,125.0 | 1,315.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,126.0 | 1,315.5 | 1.62× faster |
| arcsin | 1,024 elements | 3,936.3 | 2,435.5 | 1.62× faster |
| Array method: flatten | 1,024 elements | 300.0 | 185.6 | 1.62× faster |
| take | 1,024 elements | 1,278.7 | 790.7 | 1.62× faster |
| subtract | 3 elements | 237.9 | 147.1 | 1.62× faster |
| rint | 3 elements | 204.7 | 126.5 | 1.62× faster |
| less equal | 1,024 elements | 400.1 | 247.2 | 1.62× faster |
| integer operator.greater equal | 1,024 elements, int64 | 401.7 | 248.1 | 1.62× faster |
| greater | 1,024 elements | 399.8 | 246.5 | 1.62× faster |
| trunc | 3 elements | 237.5 | 146.4 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,315.5 | 810.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,315.5 | 810.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,316.0 | 810.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,316.0 | 810.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,316.0 | 810.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,316.0 | 810.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,316.0 | 810.0 | 1.62× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,316.0 | 810.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,316.0 | 810.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,316.0 | 810.0 | 1.62× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,316.0 | 809.5 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,138.0 | 1,923.0 | 1.63× faster |
| Arguments: astype dtype | 8 × 3, float64 | 247.9 | 151.8 | 1.63× faster |
| integer operator.equal | 1,024 elements, int64 | 402.6 | 246.4 | 1.63× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 769.0 | 470.6 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 456.5 | 279.2 | 1.64× faster |
| Output reuse: tan | 8 × 3, float64 | 364.3 | 222.7 | 1.64× faster |
| frombuffer.writable | 3 elements | 170.3 | 104.1 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,821.0 | 1,113.0 | 1.64× faster |
| flip | 1,024 elements | 352.0 | 215.1 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 364.3 | 222.6 | 1.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,822.0 | 1,113.0 | 1.64× faster |
| flip | 3 elements | 355.5 | 217.1 | 1.64× faster |
| fmin | 1,024 elements | 463.6 | 282.8 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 588.2 | 358.7 | 1.64× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 531.2 | 323.8 | 1.64× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,906.6 | 4,209.8 | 1.64× faster |
| log10 | 3 elements | 216.6 | 132.0 | 1.64× faster |
| integer operator.less | 1,024 elements, int64 | 402.2 | 245.1 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,716.0 | 5,920.5 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,164.0 | 709.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,328.0 | 1,417.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,745.5 | 2,277.5 | 1.64× faster |
| Output reuse: ceil | 8 × 3, float64 | 283.3 | 172.1 | 1.65× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,417.0 | 860.5 | 1.65× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,417.0 | 860.5 | 1.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,417.0 | 860.5 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,834.0 | 1,721.0 | 1.65× faster |
| Output reuse: isinf | 8 × 3, float64 | 283.4 | 172.1 | 1.65× faster |
| arctan | 3 elements | 206.7 | 125.5 | 1.65× faster |
| around.decimals | 1,024 elements | 1,958.5 | 1,189.1 | 1.65× faster |
| remainder | 3 elements | 254.5 | 154.3 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.9 | 202.4 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,350.0 | 5,061.0 | 1.65× faster |
| logical xor | 1,024 elements | 858.2 | 519.8 | 1.65× faster |
| integer operator.subtract | 1,024 elements, int64 | 465.2 | 281.5 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,176.0 | 1,316.0 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,442.0 | 2,075.0 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 409.6 | 246.7 | 1.66× faster |
| Array method: copy | 1,024 elements | 318.9 | 192.0 | 1.66× faster |
| floor divide | 3 elements | 245.8 | 147.8 | 1.66× faster |
| round.decimals | 1,024 elements | 2,002.8 | 1,204.1 | 1.66× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,012.0 | 608.0 | 1.66× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,013.0 | 608.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,518.0 | 911.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,518.0 | 911.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,518.0 | 911.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,518.0 | 911.0 | 1.67× faster |
| sin out | 8 elements | 303.6 | 182.2 | 1.67× faster |
| 3D vector addition | pre-existing rows | 244.3 | 146.6 | 1.67× faster |
| sqrt out | 8 elements | 278.3 | 167.0 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,530.0 | 1,518.0 | 1.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,530.5 | 1,518.0 | 1.67× faster |
| signbit | 1,024 elements | 329.6 | 197.7 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 718.4 | 430.1 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 465.5 | 278.3 | 1.67× faster |
| log | 3 elements | 213.6 | 127.5 | 1.68× faster |
| 3D vector component-wise multiplication | pre-existing rows | 254.9 | 152.1 | 1.68× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,020.0 | 5,971.0 | 1.68× faster |
| fabs | 3 elements | 231.0 | 137.4 | 1.68× faster |
| Output reuse: negative | 512 × 3, float64 | 536.3 | 318.8 | 1.68× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,716.0 | 5,769.0 | 1.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 597.1 | 354.2 | 1.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,366.5 | 810.0 | 1.69× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,366.5 | 810.0 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,733.0 | 1,619.5 | 1.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,733.0 | 1,619.0 | 1.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,733.0 | 1,619.0 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 273.3 | 161.9 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,366.0 | 809.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,366.5 | 809.0 | 1.69× faster |
| bitwise or | 1,024 elements | 459.6 | 271.9 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 658.0 | 1.69× faster |
| fmax | 3 elements | 265.4 | 156.9 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 602.9 | 356.4 | 1.69× faster |
| Output reuse: exp | 8 × 3, float64 | 334.0 | 197.4 | 1.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,226.0 | 1,315.0 | 1.69× faster |
| Output reuse: concatenate | 8 × 3, float64 | 531.3 | 313.7 | 1.69× faster |
| bitwise and | 1,024 elements | 463.7 | 273.3 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,720.0 | 1,012.0 | 1.70× faster |
| not equal | 1,024 elements | 429.2 | 252.5 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,441.0 | 2,024.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,581.0 | 1,518.0 | 1.70× faster |
| integer not equal | 1,024 elements, int64 | 412.4 | 242.2 | 1.70× faster |
| atleast 2d | 1,024 elements | 369.0 | 216.6 | 1.70× faster |
| pow | 1,024 elements | 6,761.8 | 3,968.9 | 1.70× faster |
| integer less | 1,024 elements, int64 | 400.6 | 235.0 | 1.70× faster |
| operator.xor | 1,024 elements | 463.2 | 271.3 | 1.71× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,014.5 | 2,350.4 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 473.9 | 277.3 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,514.0 | 5,566.5 | 1.71× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,377.1 | 4,310.9 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,214.0 | 709.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,214.0 | 709.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,214.0 | 709.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,214.0 | 708.5 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,214.0 | 708.5 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,215.0 | 709.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,215.0 | 709.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,215.0 | 709.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,215.0 | 709.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,428.9 | 1,417.0 | 1.71× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,324.0 | 6,022.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,214.0 | 708.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,214.0 | 708.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,214.0 | 708.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,215.0 | 708.5 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,215.0 | 708.5 | 1.71× faster |
| fmin.different | 1,024 elements | 422.8 | 246.5 | 1.72× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,215.0 | 708.0 | 1.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,215.0 | 708.0 | 1.72× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,215.0 | 708.0 | 1.72× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,215.0 | 708.0 | 1.72× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,215.0 | 708.0 | 1.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,215.0 | 708.0 | 1.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,215.0 | 708.0 | 1.72× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 217.1 | 126.5 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 471.8 | 274.9 | 1.72× faster |
| arctan | 1,024 elements | 3,387.6 | 1,973.4 | 1.72× faster |
| power | 1,024 elements | 6,782.2 | 3,949.4 | 1.72× faster |
| iterable | 1,024 elements | 113.0 | 65.7 | 1.72× faster |
| fmin | 3 elements | 264.9 | 153.9 | 1.72× faster |
| bitwise xor | 1,024 elements | 477.3 | 276.9 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,710.6 | 992.0 | 1.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,309.6 | 3,658.2 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,615.0 | 5,567.0 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,632.0 | 1,519.0 | 1.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,631.0 | 1,518.0 | 1.73× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,316.0 | 759.0 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 369.4 | 212.5 | 1.74× faster |
| diagonal | 32 × 32 | 489.5 | 281.3 | 1.74× faster |
| Output reuse: isnan | 512 × 3, float64 | 475.7 | 273.2 | 1.74× faster |
| Output reuse: isfinite | 512 × 3, float64 | 475.7 | 273.2 | 1.74× faster |
| diagonal | 1 × 3 | 489.0 | 280.8 | 1.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,733.0 | 1,569.0 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,416.9 | 810.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,125.5 | 1,215.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,417.0 | 810.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,417.0 | 810.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,417.0 | 810.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,417.0 | 810.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,417.0 | 810.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,417.0 | 810.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,417.0 | 810.0 | 1.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,417.0 | 810.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,417.0 | 810.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,417.0 | 810.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,834.0 | 1,620.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,417.0 | 810.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,417.0 | 810.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,417.0 | 810.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,417.0 | 810.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,417.0 | 810.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,417.0 | 810.0 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,834.0 | 1,619.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.5 | 809.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,416.5 | 809.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,417.0 | 809.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,417.0 | 809.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,417.0 | 809.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,418.0 | 809.5 | 1.75× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,080.0 | 2,894.2 | 1.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 7,996.0 | 4,555.0 | 1.76× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 657.7 | 374.4 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,161.0 | 2,934.5 | 1.76× faster |
| sqrt out | 512 elements | 516.2 | 293.5 | 1.76× faster |
| Array method: all | 1,024 elements | 729.7 | 414.6 | 1.76× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,609.4 | 8,859.7 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 374.4 | 212.5 | 1.76× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,880.5 | 6,174.0 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 339.0 | 192.2 | 1.76× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,473.0 | 8,198.0 | 1.77× faster |
| Output reuse: greater | 512 × 3, float64 | 536.4 | 303.6 | 1.77× faster |
| rint | 1,024 elements | 389.4 | 220.1 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,164.1 | 657.9 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,947.0 | 2,226.0 | 1.77× faster |
| fromiter | 3 elements | 432.4 | 243.6 | 1.78× faster |
| integer operator.not equal | 1,024 elements, int64 | 434.0 | 244.1 | 1.78× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,620.0 | 911.0 | 1.78× faster |
| squeeze | 1 × 16 × 64 | 214.1 | 120.0 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,531.0 | 1,417.0 | 1.79× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,265.0 | 708.0 | 1.79× faster |
| Output reuse: log | 8 × 3, float64 | 344.1 | 192.3 | 1.79× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,028.0 | 10,627.0 | 1.79× faster |
| trunc | 1,024 elements | 390.4 | 217.6 | 1.79× faster |
| indices | 32 × 32 | 2,237.3 | 1,245.9 | 1.80× faster |
| concatenate | 1,024 elements | 668.2 | 372.0 | 1.80× faster |
| float64 | scalar 3 | 124.5 | 69.2 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,733.0 | 1,519.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 455.3 | 253.0 | 1.80× faster |
| integer add | 3 elements, int64 | 230.9 | 128.3 | 1.80× faster |
| Output reuse: log2 | 8 × 3, float64 | 364.3 | 202.4 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,020.0 | 5,566.0 | 1.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,733.0 | 1,518.0 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,733.0 | 1,518.0 | 1.80× faster |
| integer floor divide | 3 elements, int64 | 206.6 | 114.7 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,311.0 | 5,162.0 | 1.80× faster |
| integer add | 1,024 elements, int64 | 442.4 | 245.2 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,756.0 | 2,631.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,756.5 | 2,631.0 | 1.81× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,467.5 | 810.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,935.5 | 1,620.0 | 1.81× faster |
| atleast 2d | 3 elements | 362.0 | 199.7 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,362.0 | 5,162.0 | 1.81× faster |
| integer minimum | 1,024 elements, int64 | 418.1 | 230.5 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,121.0 | 5,566.0 | 1.82× faster |
| arcsinh | 3 elements | 257.4 | 141.4 | 1.82× faster |
| Output reuse: vecdot | 8 × 3, float64 | 516.1 | 283.3 | 1.82× faster |
| empty like | 3 elements | 178.8 | 98.1 | 1.82× faster |
| integer operator.add | 1,024 elements, int64 | 473.0 | 259.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,694.0 | 2,024.0 | 1.83× faster |
| ndim | 3 elements | 160.8 | 88.1 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,125.5 | 1,164.0 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 926.0 | 506.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,931.0 | 5,972.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,748.5 | 11,335.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,113.0 | 608.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,113.0 | 608.0 | 1.83× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,113.0 | 608.0 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 418.3 | 228.4 | 1.83× faster |
| Output reuse: signbit | 512 × 3, float64 | 445.2 | 242.9 | 1.83× faster |
| Output reuse: round | 512 × 3, float64 | 1,001.8 | 546.5 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.0 | 607.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,113.0 | 607.0 | 1.83× faster |
| in-place left shift | 3 elements | 1,113.0 | 607.0 | 1.83× faster |
| in-place right shift | 3 elements | 1,113.0 | 607.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,114.0 | 607.5 | 1.83× faster |
| Output reuse: logical not | 8 × 3, float64 | 334.0 | 182.1 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,227.0 | 1,214.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,113.5 | 607.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,113.5 | 607.0 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,222.5 | 5,567.0 | 1.84× faster |
| arctan2 | 3 elements | 253.3 | 137.8 | 1.84× faster |
| isfinite | 1,024 elements | 334.1 | 181.3 | 1.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,429.0 | 1,316.0 | 1.85× faster |
| bitwise xor | 3 elements | 231.3 | 125.3 | 1.85× faster |
| expm1 | 3 elements | 234.5 | 127.0 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,429.0 | 1,315.0 | 1.85× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 374.4 | 202.4 | 1.85× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,872.5 | 1,012.0 | 1.85× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 31,466.5 | 16,998.4 | 1.85× faster |
| Output reuse: trunc | 512 × 3, float64 | 506.0 | 273.3 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 759.0 | 409.8 | 1.85× faster |
| Output reuse: floor | 512 × 3, float64 | 506.0 | 273.2 | 1.85× faster |
| Array method: astype | 3 elements | 206.6 | 111.5 | 1.85× faster |
| divide | 3 elements | 232.0 | 125.2 | 1.85× faster |
| logical xor | 3 elements | 238.6 | 128.7 | 1.85× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,315.5 | 709.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,315.5 | 709.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,315.5 | 709.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,315.0 | 708.5 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,316.0 | 709.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,316.0 | 709.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,316.0 | 709.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,316.0 | 709.0 | 1.86× faster |
| logical and | 1,024 elements | 707.2 | 381.0 | 1.86× faster |
| integer multiply | 3 elements, int64 | 234.7 | 126.4 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,315.0 | 708.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,316.0 | 708.5 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,316.0 | 708.5 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,315.5 | 708.0 | 1.86× faster |
| arcsinh | 1,024 elements | 6,381.8 | 3,434.4 | 1.86× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,316.0 | 708.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,316.0 | 708.0 | 1.86× faster |
| integer negative | 1,024 elements, int64 | 350.3 | 188.3 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,376.6 | 738.9 | 1.86× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 414.9 | 222.6 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 415.0 | 222.6 | 1.86× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,651.0 | 6,781.0 | 1.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,834.0 | 1,519.0 | 1.87× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,834.0 | 1,519.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,833.0 | 1,518.0 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 283.3 | 151.8 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,833.5 | 1,518.0 | 1.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 283.4 | 151.8 | 1.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 283.4 | 151.8 | 1.87× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,834.0 | 1,518.0 | 1.87× faster |
| log1p | 3 elements | 241.0 | 129.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,592.5 | 1,922.0 | 1.87× faster |
| random.uniform | 1,024 elements | 4,574.1 | 2,445.2 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,425.0 | 5,567.0 | 1.87× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,425.0 | 5,567.0 | 1.87× faster |
| logical or | 3 elements | 238.4 | 127.3 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,518.0 | 810.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,036.0 | 1,620.0 | 1.87× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,518.0 | 810.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,036.0 | 1,620.0 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,518.0 | 810.0 | 1.87× faster |
| integer subtract | 3 elements, int64 | 229.1 | 122.2 | 1.87× faster |
| 2D vector addition | pre-existing rows | 277.1 | 147.8 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,037.0 | 1,619.0 | 1.88× faster |
| true divide | 3 elements | 243.4 | 129.4 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,993.5 | 6,376.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 323.8 | 172.1 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 323.8 | 172.1 | 1.88× faster |
| concatenate | 3 elements | 392.9 | 208.6 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 344.1 | 182.1 | 1.89× faster |
| subtract | 1,024 elements | 451.5 | 238.6 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.5 | 470.5 | 1.89× faster |
| bitwise and | 3 elements | 229.3 | 121.1 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 364.3 | 192.2 | 1.90× faster |
| integer divmod | 3 elements, int64 | 528.0 | 278.5 | 1.90× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,623.0 | 9,818.0 | 1.90× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,923.0 | 1,012.0 | 1.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,923.0 | 1,012.0 | 1.90× faster |
| arcsin | 3 elements | 246.5 | 129.5 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,020.0 | 5,263.0 | 1.90× faster |
| square | 3 elements | 237.5 | 124.5 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,125.0 | 1,113.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,126.0 | 1,113.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,327.0 | 1,215.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,164.0 | 607.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,328.0 | 1,214.0 | 1.92× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,416.8 | 738.7 | 1.92× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,896.9 | 5,150.8 | 1.92× faster |
| 3D vector subtraction | pre-existing rows | 256.9 | 133.7 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,530.0 | 1,316.0 | 1.92× faster |
| Output reuse: ceil | 512 × 3, float64 | 506.0 | 263.1 | 1.92× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,323.5 | 5,364.5 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,892.5 | 6,174.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,732.0 | 1,417.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,733.0 | 1,417.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,733.0 | 1,417.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,733.0 | 1,417.0 | 1.93× faster |
| float64 | scalar 1,024 | 139.4 | 72.2 | 1.93× faster |
| Array method: max | 1,024 elements | 424.2 | 219.5 | 1.93× faster |
| abs | 1,024 elements | 361.8 | 187.2 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,935.5 | 1,518.5 | 1.93× faster |
| Output reuse: minimum | 512 × 3, float64 | 880.4 | 455.4 | 1.93× faster |
| Output reuse: clip | 512 × 3, float64 | 1,684.9 | 870.3 | 1.94× faster |
| bitwise or | 3 elements | 233.8 | 120.7 | 1.94× faster |
| integer operator.subtract | 3 elements, int64 | 241.3 | 124.5 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,138.0 | 1,619.0 | 1.94× faster |
| empty like | 1,024 elements | 191.2 | 98.6 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,818.0 | 5,061.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,339.0 | 1,721.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,441.5 | 1,771.5 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 354.2 | 182.2 | 1.94× faster |
| Output reuse: maximum | 512 × 3, float64 | 885.5 | 455.4 | 1.94× faster |
| right shift | 3 elements | 234.5 | 120.5 | 1.95× faster |
| Output reuse: exp | 512 × 3, float64 | 4,695.5 | 2,408.5 | 1.95× faster |
| exp | 3 elements | 241.0 | 123.5 | 1.95× faster |
| negative | 1,024 elements | 366.8 | 187.9 | 1.95× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,312.0 | 4,757.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,012.2 | 516.3 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 325.3 | 165.9 | 1.96× faster |
| log2 | 3 elements | 243.5 | 124.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,783.5 | 1,417.0 | 1.96× faster |
| integer power | 3 elements, int64 | 232.5 | 118.3 | 1.97× faster |
| integer pow | 3 elements, int64 | 233.7 | 118.9 | 1.97× faster |
| absolute | 1,024 elements | 369.6 | 187.7 | 1.97× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,188.0 | 1,619.0 | 1.97× faster |
| logical and | 3 elements | 241.5 | 122.6 | 1.97× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,345.9 | 683.1 | 1.97× faster |
| isnan | 3 elements | 206.1 | 104.6 | 1.97× faster |
| 2D vector subtraction | pre-existing rows | 256.8 | 130.2 | 1.97× faster |
| Output reuse: divide | 512 × 3, float64 | 748.8 | 379.5 | 1.97× faster |
| Output reuse: log10 | 8 × 3, float64 | 389.6 | 197.3 | 1.97× faster |
| Output reuse: log1p | 8 × 3, float64 | 419.9 | 212.5 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,805.0 | 4,453.0 | 1.98× faster |
| signbit | 3 elements | 235.5 | 119.0 | 1.98× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,143.7 | 576.9 | 1.98× faster |
| Arguments: tobytes order | 512 × 3, float64 | 723.5 | 364.3 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,070.5 | 5,060.0 | 1.99× faster |
| exp | 1,024 elements | 3,137.1 | 1,576.0 | 1.99× faster |
| Array method: min | 1,024 elements | 443.1 | 222.3 | 1.99× faster |
| unique: return counts | 512 elements | 6,625.1 | 3,320.1 | 2.00× faster |
| fmin.different | 3 elements | 240.5 | 120.5 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,214.0 | 608.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,214.0 | 608.0 | 2.00× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,449.4 | 2,727.2 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,215.0 | 608.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,417.0 | 709.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,417.0 | 709.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,417.0 | 709.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,417.0 | 709.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,619.0 | 810.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,619.0 | 810.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,429.0 | 1,215.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,429.0 | 1,215.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,631.0 | 1,316.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,619.5 | 810.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,024.0 | 1,012.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,024.0 | 1,012.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,822.0 | 911.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,822.0 | 911.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,620.0 | 810.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,214.0 | 607.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 607.2 | 303.6 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 364.3 | 182.1 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,239.0 | 1,619.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,416.5 | 708.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,631.0 | 1,315.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,429.0 | 1,214.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,417.0 | 708.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,215.0 | 607.0 | 2.00× faster |
| logical or | 1,024 elements | 728.9 | 363.8 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,969.5 | 4,960.0 | 2.01× faster |
| left shift | 3 elements | 236.6 | 117.7 | 2.01× faster |
| integer not equal | 3 elements, int64 | 223.0 | 110.9 | 2.01× faster |
| integer less equal | 3 elements, int64 | 227.1 | 112.3 | 2.02× faster |
| tan | 3 elements | 209.8 | 103.7 | 2.02× faster |
| hypot | 3 elements | 240.2 | 118.6 | 2.03× faster |
| isfinite | 3 elements | 246.5 | 121.5 | 2.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,967.0 | 6,882.0 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 698.2 | 344.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,288.5 | 1,619.0 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 637.5 | 313.7 | 2.03× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 597.0 | 293.5 | 2.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,133.0 | 5,465.5 | 2.04× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,682.0 | 1,316.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,682.0 | 1,316.0 | 2.04× faster |
| isscalar | 1,024 elements | 499.4 | 244.5 | 2.04× faster |
| column stack | 1,024 elements | 1,644.2 | 804.7 | 2.04× faster |
| integer remainder | 3 elements, int64 | 234.2 | 114.6 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,502.0 | 4,149.5 | 2.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,223.5 | 3,036.0 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,286.9 | 1,113.2 | 2.05× faster |
| integer less | 3 elements, int64 | 234.0 | 113.9 | 2.05× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,872.5 | 911.0 | 2.06× faster |
| arccos | 3 elements | 217.9 | 105.9 | 2.06× faster |
| sign | 1,024 elements | 679.3 | 330.0 | 2.06× faster |
| Arguments: reshape copy | 8 × 3, float64 | 708.4 | 344.1 | 2.06× faster |
| integer mod | 3 elements, int64 | 232.4 | 112.8 | 2.06× faster |
| Output reuse: square | 8 × 3, float64 | 334.0 | 161.9 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,238.5 | 1,569.0 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,137.0 | 1,519.0 | 2.07× faster |
| cos | 3 elements | 212.2 | 102.7 | 2.07× faster |
| Output reuse: less equal | 512 × 3, float64 | 627.4 | 303.6 | 2.07× faster |
| Output reuse: greater equal | 512 × 3, float64 | 627.4 | 303.6 | 2.07× faster |
| expm1 | 1,024 elements | 3,632.6 | 1,757.8 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,138.0 | 1,518.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,678.0 | 5,161.0 | 2.07× faster |
| 3D vector component-wise division | pre-existing rows | 252.3 | 121.9 | 2.07× faster |
| bitwise invert | 3 elements | 198.1 | 95.7 | 2.07× faster |
| logical not | 3 elements | 213.8 | 103.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,666.5 | 4,656.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,732.5 | 1,316.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,732.5 | 1,316.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,733.0 | 1,316.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,733.0 | 1,316.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,733.0 | 1,315.5 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,733.0 | 1,315.0 | 2.08× faster |
| integer true divide | 1,024 elements, int64 | 1,162.3 | 559.0 | 2.08× faster |
| log1p | 1,024 elements | 4,776.9 | 2,297.1 | 2.08× faster |
| floor | 1,024 elements | 360.7 | 173.2 | 2.08× faster |
| logical not | 1,024 elements | 659.0 | 316.4 | 2.08× faster |
| integer divide | 1,024 elements, int64 | 1,153.2 | 553.6 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,531.0 | 1,215.0 | 2.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,918.5 | 4,757.0 | 2.09× faster |
| right shift | 1,024 elements | 535.8 | 256.7 | 2.09× faster |
| sin | 3 elements | 210.9 | 101.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,328.0 | 1,113.0 | 2.09× faster |
| copy | 1,024 elements | 465.6 | 222.6 | 2.09× faster |
| integer greater | 3 elements, int64 | 234.9 | 112.3 | 2.09× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 678.0 | 323.9 | 2.09× faster |
| integer absolute | 3 elements, int64 | 196.7 | 93.9 | 2.09× faster |
| minimum | 3 elements | 227.5 | 108.6 | 2.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 15,486.0 | 7,388.5 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 425.0 | 202.4 | 2.10× faster |
| equal | 3 elements | 241.4 | 114.9 | 2.10× faster |
| integer equal | 3 elements, int64 | 245.4 | 116.8 | 2.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,024.0 | 961.5 | 2.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,024.0 | 961.5 | 2.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,024.1 | 961.5 | 2.11× faster |
| left shift | 1,024 elements | 499.9 | 237.4 | 2.11× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.8 | 192.2 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 250.6 | 118.9 | 2.11× faster |
| 2D vector component-wise division | pre-existing rows | 251.9 | 119.4 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,922.5 | 911.0 | 2.11× faster |
| integer minimum | 3 elements, int64 | 235.1 | 111.4 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,923.0 | 911.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,923.0 | 911.0 | 2.11× faster |
| Arguments: take clip | 512 × 3, float64 | 1,922.7 | 910.8 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,923.0 | 910.5 | 2.11× faster |
| integer operator.negative | 1,024 elements, int64 | 385.3 | 182.4 | 2.11× faster |
| size | 3 elements | 196.7 | 93.1 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,923.0 | 910.0 | 2.11× faster |
| less | 3 elements | 242.6 | 114.8 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,783.5 | 1,316.0 | 2.12× faster |
| Output reuse: tan | 512 × 3, float64 | 5,909.8 | 2,793.0 | 2.12× faster |
| integer operator.add | 3 elements, int64 | 269.8 | 127.2 | 2.12× faster |
| not equal | 3 elements | 243.6 | 114.8 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,463.0 | 4,454.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,441.0 | 1,619.5 | 2.12× faster |
| less equal | 3 elements | 245.0 | 115.3 | 2.12× faster |
| Arguments: full like shape | 512 × 3, float64 | 991.7 | 465.5 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,238.5 | 1,518.0 | 2.13× faster |
| Output reuse: rint | 8 × 3, float64 | 323.9 | 151.8 | 2.13× faster |
| Output reuse: invert | 8 × 3, int64 | 323.9 | 151.8 | 2.13× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,196.1 | 560.2 | 2.14× faster |
| Output reuse: fmin | 8 × 3, float64 | 475.6 | 222.6 | 2.14× faster |
| Output reuse: equal | 512 × 3, float64 | 627.4 | 293.5 | 2.14× faster |
| Array protocol: pickle | 3 int64 elements | 3,871.8 | 1,808.5 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,526.0 | 4,908.5 | 2.14× faster |
| integer positive | 1,024 elements, int64 | 393.1 | 183.2 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,425.0 | 4,858.0 | 2.15× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.4 | 409.9 | 2.15× faster |
| invert | 3 elements | 206.5 | 96.1 | 2.15× faster |
| greater | 3 elements | 243.1 | 113.1 | 2.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,176.0 | 1,012.0 | 2.15× faster |
| operator.right shift | 3 elements | 251.8 | 117.0 | 2.15× faster |
| isscalar | 3 elements | 521.9 | 242.5 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,677.5 | 4,960.0 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,678.0 | 4,960.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,834.0 | 1,316.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,834.0 | 1,316.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,834.0 | 1,316.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,833.0 | 1,315.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,159.5 | 4,251.0 | 2.15× faster |
| bitwise not | 3 elements | 207.8 | 96.3 | 2.16× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,075.0 | 961.5 | 2.16× faster |
| operator.floordiv | 3 elements | 246.1 | 114.0 | 2.16× faster |
| size | 1,024 elements | 196.7 | 91.1 | 2.16× faster |
| integer maximum | 3 elements, int64 | 237.1 | 109.8 | 2.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,732.0 | 1,265.0 | 2.16× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,316.0 | 608.0 | 2.16× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,631.0 | 1,215.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,631.5 | 1,215.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,632.0 | 1,215.0 | 2.17× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,605.5 | 2,126.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,947.0 | 1,822.0 | 2.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,631.5 | 1,214.0 | 2.17× faster |
| sign | 3 elements | 212.7 | 98.0 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,530.5 | 1,164.0 | 2.17× faster |
| integer abs | 1,024 elements, int64 | 417.4 | 191.9 | 2.18× faster |
| operator.right shift | 1,024 elements | 539.9 | 248.1 | 2.18× faster |
| radians | 1,024 elements | 1,054.8 | 484.7 | 2.18× faster |
| positive | 3 elements | 218.1 | 100.2 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,744.0 | 1,720.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,918.5 | 4,554.0 | 2.18× faster |
| integer negative | 3 elements, int64 | 212.0 | 97.2 | 2.18× faster |
| Output reuse: fmax | 8 × 3, float64 | 475.7 | 217.6 | 2.19× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,017.9 | 3,207.9 | 2.19× faster |
| maximum | 3 elements | 240.1 | 109.7 | 2.19× faster |
| integer abs | 3 elements, int64 | 207.5 | 94.5 | 2.20× faster |
| copy | 3 elements | 299.8 | 136.4 | 2.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,226.0 | 1,012.0 | 2.20× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,001.8 | 455.4 | 2.20× faster |
| Output reuse: floor divide | 8 × 3, float64 | 556.6 | 253.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,227.0 | 1,012.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,227.0 | 1,012.0 | 2.20× faster |
| Output reuse: hypot | 8 × 3, float64 | 536.3 | 242.9 | 2.21× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,072.6 | 485.7 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,682.0 | 1,214.0 | 2.21× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,753.0 | 5,769.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 20,861.2 | 9,434.7 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 255.0 | 115.2 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,137.0 | 1,417.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,137.0 | 1,417.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,137.0 | 1,417.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,137.5 | 1,417.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,138.0 | 1,417.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 29,149.0 | 13,157.5 | 2.22× faster |
| copysign | 3 elements | 254.9 | 115.0 | 2.22× faster |
| shape | 3 elements | 155.9 | 70.2 | 2.22× faster |
| tan | 1,024 elements | 4,431.4 | 1,995.1 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,023.5 | 911.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,024.0 | 911.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,024.0 | 911.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,024.0 | 911.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,024.0 | 911.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,024.0 | 911.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,024.0 | 911.0 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,025.0 | 910.9 | 2.22× faster |
| shape | 1,024 elements | 155.4 | 69.7 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,935.0 | 1,316.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,935.0 | 1,316.0 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,935.5 | 1,316.0 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 258.6 | 115.9 | 2.23× faster |
| operator.xor | 3 elements | 251.7 | 112.8 | 2.23× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,923.0 | 860.0 | 2.24× faster |
| operator.left shift | 1,024 elements | 508.0 | 227.0 | 2.24× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,424.5 | 4,655.5 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 254.1 | 113.4 | 2.24× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,745.0 | 1,669.5 | 2.24× faster |
| integer absolute | 1,024 elements, int64 | 418.6 | 186.2 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,822.0 | 810.0 | 2.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,644.0 | 1,620.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,643.0 | 1,619.5 | 2.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,375.0 | 2,834.0 | 2.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,732.0 | 1,214.5 | 2.25× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 819.7 | 364.3 | 2.25× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 819.7 | 364.3 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,643.0 | 1,619.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,643.0 | 1,619.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,733.0 | 1,214.5 | 2.25× faster |
| Output reuse: remainder | 8 × 3, float64 | 546.5 | 242.8 | 2.25× faster |
| integer operator.equal | 3 elements, int64 | 252.5 | 112.0 | 2.25× faster |
| arccos | 1,024 elements | 4,092.2 | 1,811.8 | 2.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,174.0 | 2,733.0 | 2.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,174.0 | 2,733.0 | 2.26× faster |
| sqrt | 3 elements | 202.1 | 89.4 | 2.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,632.0 | 1,163.5 | 2.26× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,176.0 | 961.5 | 2.26× faster |
| integer positive | 3 elements, int64 | 230.3 | 101.7 | 2.26× faster |
| Output reuse: negative | 8 × 3, float64 | 344.0 | 151.8 | 2.27× faster |
| Output reuse: isfinite | 8 × 3, float64 | 344.0 | 151.8 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 250.3 | 110.4 | 2.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,531.0 | 1,113.5 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,531.0 | 1,113.5 | 2.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,530.0 | 1,113.0 | 2.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,530.0 | 1,113.0 | 2.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,871.0 | 2,580.5 | 2.28× faster |
| floor | 3 elements | 185.6 | 81.4 | 2.28× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,887.5 | 8,704.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,238.0 | 1,417.0 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 257.6 | 112.7 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,620.0 | 708.0 | 2.29× faster |
| nonzero | 3 elements | 381.9 | 166.8 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,592.5 | 1,568.5 | 2.29× faster |
| integer operator.greater | 3 elements, int64 | 258.9 | 113.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,565.5 | 2,429.0 | 2.29× faster |
| integer operator.less equal | 3 elements, int64 | 258.0 | 112.6 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,947.0 | 1,721.0 | 2.29× faster |
| arange | 3 elements | 261.1 | 113.8 | 2.29× faster |
| 3D vector absolute value | pre-existing rows | 215.7 | 93.9 | 2.30× faster |
| integer greater equal | 3 elements, int64 | 249.5 | 108.6 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,492.0 | 1,519.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,327.0 | 1,012.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,327.0 | 1,012.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,327.5 | 1,012.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,328.0 | 1,012.0 | 2.30× faster |
| copysign | 1,024 elements | 681.7 | 296.3 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,328.0 | 1,011.5 | 2.30× faster |
| integer operator.positive | 3 elements, int64 | 226.9 | 98.5 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,527.5 | 2,833.0 | 2.30× faster |
| 3D vector addition | existing row, tuple as right operand | 434.6 | 188.4 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,036.0 | 1,316.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,036.0 | 1,316.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,036.0 | 1,316.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,036.0 | 1,315.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,037.0 | 1,315.0 | 2.31× faster |
| 2D vector absolute value | pre-existing rows | 213.0 | 92.2 | 2.31× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,230.3 | 3,127.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,745.0 | 1,619.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,872.0 | 809.0 | 2.31× faster |
| integer operator.not equal | 3 elements, int64 | 258.8 | 111.8 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,907.0 | 3,846.0 | 2.32× faster |
| bitwise not | 1,024 elements | 424.3 | 183.2 | 2.32× faster |
| unravel index | 3 elements | 496.0 | 214.1 | 2.32× faster |
| abs | 3 elements | 214.5 | 92.1 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,417.0 | 608.0 | 2.33× faster |
| integer operator.multiply | 3 elements, int64 | 269.6 | 115.6 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,125.0 | 911.0 | 2.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,125.0 | 911.0 | 2.33× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,417.0 | 607.0 | 2.33× faster |
| reshape | 1,024 elements | 508.4 | 217.6 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,425.0 | 4,453.0 | 2.34× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,732.5 | 1,164.0 | 2.35× faster |
| isinf | 3 elements | 241.0 | 102.6 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,377.5 | 1,012.0 | 2.35× faster |
| Output reuse: subtract | 8 × 3, float64 | 475.6 | 202.4 | 2.35× faster |
| Output reuse: multiply | 8 × 3, float64 | 475.6 | 202.4 | 2.35× faster |
| result type | 3 elements | 157.4 | 66.9 | 2.35× faster |
| ceil | 3 elements | 210.2 | 89.2 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,340.0 | 1,417.0 | 2.36× faster |
| 2D vector unary plus | pre-existing rows | 231.8 | 98.3 | 2.36× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 255.1 | 108.1 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,603.0 | 3,644.0 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,632.0 | 1,114.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,947.0 | 1,670.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,632.0 | 1,113.5 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,631.0 | 1,113.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,818.0 | 4,150.0 | 2.37× faster |
| result type | 1,024 elements | 157.8 | 66.7 | 2.37× faster |
| 3D vector unary plus | pre-existing rows | 233.0 | 98.4 | 2.37× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,238.0 | 1,366.0 | 2.37× faster |
| integer operator.invert | 3 elements, int64 | 230.3 | 97.1 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,922.5 | 810.0 | 2.37× faster |
| diag | 32 elements | 945.6 | 398.4 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,922.9 | 810.0 | 2.37× faster |
| invert | 1,024 elements | 424.7 | 178.9 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,923.0 | 810.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,923.0 | 810.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,923.0 | 810.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,923.0 | 810.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,923.0 | 810.0 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,537.2 | 2,752.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,923.0 | 809.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,923.0 | 809.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,923.0 | 809.5 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,923.0 | 809.5 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,923.0 | 809.5 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,923.0 | 809.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,923.0 | 809.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,923.0 | 809.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,923.0 | 809.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,829.5 | 4,554.0 | 2.38× faster |
| bitwise invert | 1,024 elements | 425.5 | 178.7 | 2.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,137.0 | 1,316.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,137.0 | 1,316.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,137.5 | 1,316.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,137.5 | 1,316.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,138.0 | 1,316.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,138.0 | 1,316.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,137.0 | 1,315.0 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,137.0 | 1,315.0 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,138.0 | 1,315.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,353.0 | 1,822.0 | 2.39× faster |
| greater equal | 3 elements | 243.5 | 101.9 | 2.39× faster |
| integer operator.negative | 3 elements, int64 | 236.5 | 98.9 | 2.39× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,742.4 | 1,143.5 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,428.0 | 1,012.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,429.0 | 1,012.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,502.0 | 3,542.0 | 2.40× faster |
| integer operator.positive | 1,024 elements, int64 | 443.6 | 184.8 | 2.40× faster |
| Output reuse: power | 512 × 3, float64 | 9,988.0 | 4,159.1 | 2.40× faster |
| repeat | 1,024 elements | 1,731.9 | 721.0 | 2.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,971.0 | 2,480.0 | 2.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,149.0 | 1,720.0 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,935.0 | 1,215.0 | 2.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,403.0 | 1,822.0 | 2.42× faster |
| Array method: max | 3 elements | 352.8 | 145.8 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,188.0 | 1,316.0 | 2.42× faster |
| absolute | 3 elements | 217.4 | 89.7 | 2.42× faster |
| divmod | 1,024 elements | 4,899.8 | 2,020.8 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,440.0 | 1,417.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,441.0 | 1,417.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,442.0 | 1,417.0 | 2.43× faster |
| operator.left shift | 3 elements | 264.0 | 108.6 | 2.43× faster |
| Array method: min | 3 elements | 338.4 | 139.2 | 2.43× faster |
| vstack | 3 elements | 1,201.1 | 493.5 | 2.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,973.5 | 810.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,973.5 | 810.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,973.5 | 810.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,973.5 | 810.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,973.5 | 810.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,973.0 | 809.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,973.5 | 809.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,226.0 | 911.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,226.5 | 911.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,227.0 | 911.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,227.0 | 911.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,479.0 | 1,012.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,959.0 | 2,024.0 | 2.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,578.5 | 2,682.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,732.0 | 1,113.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,732.0 | 1,113.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,732.5 | 1,113.0 | 2.46× faster |
| Output reuse: round | 8 × 3, float64 | 733.7 | 298.6 | 2.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,971.5 | 2,429.0 | 2.46× faster |
| vstack | 1,024 elements | 1,581.5 | 642.9 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,238.5 | 1,316.0 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,239.0 | 1,316.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,239.0 | 1,316.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,239.0 | 1,316.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,238.0 | 1,315.5 | 2.46× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,238.0 | 1,315.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,238.0 | 1,315.0 | 2.46× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,047.5 | 425.1 | 2.46× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,727.0 | 4,351.5 | 2.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,744.0 | 1,518.0 | 2.47× faster |
| column stack | 3 elements | 1,091.5 | 442.2 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 446.4 | 180.8 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,250.0 | 1,721.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,250.0 | 1,721.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,250.0 | 1,720.0 | 2.47× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,627.9 | 1,467.4 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,511.5 | 5,465.0 | 2.47× faster |
| Output reuse: greater equal | 8 × 3, float64 | 475.7 | 192.3 | 2.47× faster |
| Output reuse: equal | 8 × 3, float64 | 475.7 | 192.2 | 2.48× faster |
| hypot | 1,024 elements | 3,996.8 | 1,614.3 | 2.48× faster |
| around.decimals | 3 elements | 1,484.4 | 599.5 | 2.48× faster |
| frombuffer | 1,024 elements | 191.2 | 77.2 | 2.48× faster |
| integer operator.invert | 1,024 elements, int64 | 445.0 | 179.6 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,044.0 | 4,858.0 | 2.48× faster |
| negative | 3 elements | 217.5 | 87.4 | 2.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,023.5 | 810.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,024.0 | 810.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,024.0 | 810.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,024.0 | 810.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,024.0 | 810.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,024.0 | 810.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,024.0 | 810.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,024.0 | 810.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,024.0 | 810.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,024.0 | 810.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,024.0 | 810.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,024.0 | 810.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,024.5 | 810.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,024.5 | 810.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,277.0 | 911.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,530.0 | 1,012.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,530.0 | 1,012.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,530.0 | 1,012.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,024.0 | 809.5 | 2.50× faster |
| array equal | 1,024 elements | 1,005.9 | 402.3 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,783.0 | 1,113.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,036.0 | 1,214.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,036.0 | 1,214.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,036.0 | 1,214.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,024.0 | 809.0 | 2.50× faster |
| Arguments: take clip | 8 × 3, float64 | 799.5 | 318.7 | 2.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,449.0 | 4,959.0 | 2.51× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,373.5 | 2,140.3 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,665.5 | 3,846.0 | 2.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,376.0 | 2,530.0 | 2.52× faster |
| log2 | 1,024 elements | 3,544.9 | 1,406.2 | 2.52× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 485.7 | 192.3 | 2.53× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,892.9 | 749.0 | 2.53× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,633.0 | 1,437.0 | 2.53× faster |
| Output reuse: log | 512 × 3, float64 | 5,373.5 | 2,125.1 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,846.0 | 1,519.0 | 2.53× faster |
| frombuffer | 3 elements | 189.2 | 74.7 | 2.53× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,153.6 | 455.4 | 2.53× faster |
| diag | 3 elements | 742.0 | 292.8 | 2.53× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,339.0 | 1,316.0 | 2.54× faster |
| log | 1,024 elements | 3,501.1 | 1,376.8 | 2.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,834.0 | 1,113.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,576.5 | 4,150.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,327.0 | 911.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,327.0 | 911.0 | 2.55× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,327.0 | 911.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,327.5 | 911.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,328.0 | 911.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,328.0 | 911.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,328.0 | 911.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,328.0 | 911.0 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,328.0 | 911.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,328.0 | 911.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,328.0 | 911.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,328.0 | 911.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,328.0 | 911.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,328.0 | 911.0 | 2.56× faster |
| Output reuse: divide | 8 × 3, float64 | 465.5 | 182.1 | 2.56× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,975.1 | 1,163.7 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,714.5 | 5,364.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 3,598.5 | 1,407.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,327.5 | 910.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,328.0 | 910.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,074.5 | 810.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,074.5 | 810.0 | 2.56× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 18,167.5 | 7,085.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,074.5 | 809.0 | 2.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,718.5 | 2,227.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,931.0 | 4,251.0 | 2.57× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,108.0 | 3,542.0 | 2.57× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,092.9 | 425.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,644.0 | 1,417.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,643.0 | 1,416.5 | 2.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,604.4 | 622.5 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,390.5 | 1,315.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,137.0 | 1,215.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,137.0 | 1,215.0 | 2.58× faster |
| unravel index | 1,024 elements | 1,757.8 | 680.7 | 2.58× faster |
| transpose | 1 × 3 | 311.2 | 120.5 | 2.58× faster |
| Output reuse: power | 8 × 3, float64 | 627.4 | 242.9 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,137.0 | 1,214.5 | 2.58× faster |
| full | 1,024 elements | 620.0 | 240.0 | 2.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,137.0 | 1,214.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,137.0 | 1,214.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,137.0 | 1,214.0 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,137.0 | 1,214.0 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,137.0 | 1,214.0 | 2.58× faster |
| arctan2 | 1,024 elements | 7,890.3 | 3,048.9 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,453.0 | 1,720.0 | 2.59× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,031.0 | 4,250.5 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,515.5 | 2,125.0 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,631.0 | 1,012.0 | 2.60× faster |
| 3D vector negation | pre-existing rows | 233.0 | 89.6 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,632.0 | 1,012.0 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,948.0 | 1,518.0 | 2.60× faster |
| Array method: any | 3 elements | 681.2 | 261.9 | 2.60× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,660.9 | 4,093.4 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,020.0 | 3,846.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,108.0 | 3,491.5 | 2.61× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 435.4 | 166.9 | 2.61× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,378.0 | 911.0 | 2.61× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,378.0 | 911.0 | 2.61× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,378.0 | 911.0 | 2.61× faster |
| Output reuse: add | 8 × 3, float64 | 475.6 | 182.1 | 2.61× faster |
| Output reuse: copysign | 8 × 3, float64 | 475.6 | 182.1 | 2.61× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,983.9 | 759.2 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,441.0 | 1,316.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,441.0 | 1,316.0 | 2.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,441.0 | 1,316.0 | 2.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,442.0 | 1,316.0 | 2.62× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,441.0 | 1,315.0 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,070.5 | 3,846.0 | 2.62× faster |
| Array method: sum | 1,024 elements | 436.8 | 166.8 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,566.0 | 2,125.0 | 2.62× faster |
| round.decimals | 3 elements | 1,463.0 | 558.2 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,125.0 | 810.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,125.0 | 810.0 | 2.62× faster |
| in-place floor divide | 1,024 elements | 2,125.0 | 810.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,125.5 | 810.0 | 2.62× faster |
| Arguments: index range | 512 × 3, float64 | 16,945.1 | 6,456.2 | 2.62× faster |
| Output reuse: positive | 512 × 3, float64 | 850.1 | 323.8 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,562.5 | 5,161.5 | 2.63× faster |
| Output reuse: right shift | 512 × 3, int64 | 824.7 | 313.7 | 2.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,123.5 | 2,328.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,182.5 | 4,250.0 | 2.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,892.9 | 718.7 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,465.0 | 2,074.5 | 2.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,935.0 | 1,113.0 | 2.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,629.7 | 617.5 | 2.64× faster |
| sin out | 512 elements | 2,297.5 | 870.4 | 2.64× faster |
| squeeze | 1 × 3 | 206.6 | 78.2 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,744.0 | 1,417.0 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,745.0 | 1,417.0 | 2.64× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,423.6 | 915.9 | 2.65× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,179.2 | 445.3 | 2.65× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 11,536.5 | 4,352.0 | 2.65× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,209.5 | 455.5 | 2.66× faster |
| bool | scalar 3 | 193.2 | 72.7 | 2.66× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,100.4 | 789.5 | 2.66× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,428.0 | 911.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,428.5 | 911.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,428.5 | 911.0 | 2.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,477.5 | 2,429.5 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,429.0 | 911.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,429.0 | 911.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,429.0 | 911.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,429.0 | 911.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,429.0 | 911.0 | 2.67× faster |
| intp | scalar 1,024 | 191.2 | 71.7 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,955.0 | 4,858.0 | 2.67× faster |
| Array method: prod | 3 elements | 438.2 | 164.3 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,238.0 | 1,214.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,668.0 | 2,125.0 | 2.67× faster |
| ones | 1,024 elements | 643.7 | 241.0 | 2.67× faster |
| count nonzero | 3 elements | 211.6 | 79.2 | 2.67× faster |
| Output reuse: cos | 512 × 3, float64 | 5,616.4 | 2,094.7 | 2.68× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,113.3 | 415.0 | 2.68× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,175.5 | 810.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,338.0 | 2,732.0 | 2.69× faster |
| Arguments: unique equal nan | 512 elements | 6,117.2 | 2,276.9 | 2.69× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,176.5 | 810.0 | 2.69× faster |
| in-place mod | 1,024 elements | 2,175.5 | 809.0 | 2.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,542.0 | 1,316.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,542.0 | 1,315.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,542.0 | 1,315.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,732.5 | 1,012.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,733.0 | 1,012.0 | 2.70× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 875.4 | 323.8 | 2.70× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,328.0 | 860.5 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,328.0 | 860.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,923.0 | 709.0 | 2.71× faster |
| cos | 1,024 elements | 4,284.8 | 1,578.6 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,847.0 | 1,417.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,923.0 | 708.0 | 2.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,923.0 | 708.0 | 2.72× faster |
| transpose | 16 × 64 | 315.2 | 116.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,728.0 | 3,948.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,401.5 | 1,619.0 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,761.2 | 647.8 | 2.72× faster |
| sin | 1,024 elements | 3,798.5 | 1,393.7 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,036.0 | 1,113.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,036.0 | 1,113.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,037.0 | 1,113.0 | 2.73× faster |
| 2D vector negation | pre-existing rows | 232.7 | 85.2 | 2.73× faster |
| integer operator.absolute | 3 elements, int64 | 225.0 | 82.3 | 2.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,632.0 | 961.5 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,829.5 | 3,948.0 | 2.74× faster |
| searchsorted | 1,024 elements | 8,779.4 | 3,199.8 | 2.74× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,226.0 | 810.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,226.0 | 810.0 | 2.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,783.0 | 1,012.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,226.0 | 809.0 | 2.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 698.3 | 253.0 | 2.76× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,593.8 | 576.8 | 2.76× faster |
| Output reuse: maximum | 8 × 3, float64 | 475.6 | 172.1 | 2.76× faster |
| Output reuse: minimum | 8 × 3, float64 | 475.6 | 172.1 | 2.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,643.0 | 1,316.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,643.0 | 1,316.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,643.0 | 1,316.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,643.0 | 1,315.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,930.5 | 3,947.0 | 2.77× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,092.9 | 394.6 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,174.0 | 2,227.0 | 2.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,530.0 | 911.0 | 2.78× faster |
| sinh | 1,024 elements | 6,166.6 | 2,217.4 | 2.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,238.0 | 1,163.5 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,993.5 | 4,301.5 | 2.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 536.4 | 192.2 | 2.79× faster |
| stack | 1,024 elements | 1,647.9 | 590.2 | 2.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,390.5 | 1,214.0 | 2.79× faster |
| arange | 1,024 elements | 559.9 | 200.1 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,084.5 | 2,531.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,833.0 | 1,012.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,833.0 | 1,012.0 | 2.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,793.0 | 2,783.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,834.0 | 1,012.0 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,834.0 | 1,012.0 | 2.80× faster |
| Output reuse: stack | 8 × 3, float64 | 1,674.7 | 597.1 | 2.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,277.0 | 809.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,137.0 | 1,114.0 | 2.82× faster |
| all | 1,024 elements | 1,265.7 | 449.4 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,121.0 | 3,593.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,138.0 | 1,114.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,138.0 | 1,113.5 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,137.0 | 1,113.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,137.0 | 1,113.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,137.0 | 1,113.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,137.0 | 1,113.0 | 2.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,137.0 | 1,113.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,137.5 | 1,113.0 | 2.82× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,629.2 | 576.8 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,461.0 | 4,757.0 | 2.83× faster |
| divmod | 3 elements | 543.7 | 192.1 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,742.5 | 2,733.0 | 2.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,441.0 | 1,214.0 | 2.83× faster |
| array equiv | 1,024 elements | 1,270.8 | 448.2 | 2.84× faster |
| Output reuse: sin | 512 × 3, float64 | 5,970.5 | 2,099.8 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,745.0 | 1,316.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,745.0 | 1,316.0 | 2.85× faster |
| normalize | 1,024 elements | 1,696.4 | 595.1 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,024.0 | 709.0 | 2.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,024.0 | 709.0 | 2.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,024.0 | 709.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,036.0 | 1,062.5 | 2.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,049.0 | 1,417.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,024.0 | 708.0 | 2.86× faster |
| integer power | 1,024 elements, int64 | 1,307.3 | 457.2 | 2.86× faster |
| integer pow | 1,024 elements, int64 | 1,312.8 | 458.3 | 2.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,973.8 | 688.3 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,327.0 | 810.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,327.0 | 810.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,327.5 | 810.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,327.5 | 810.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,328.0 | 810.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,328.0 | 810.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,328.0 | 810.0 | 2.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,328.0 | 810.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,328.0 | 810.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,328.0 | 810.0 | 2.87× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 465.5 | 161.9 | 2.88× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 465.5 | 161.9 | 2.88× faster |
| Output reuse: left shift | 8 × 3, int64 | 465.5 | 161.9 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,328.0 | 809.5 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,328.0 | 809.5 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,328.0 | 809.5 | 2.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,327.0 | 809.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,327.0 | 809.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,328.0 | 809.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,328.0 | 809.0 | 2.88× faster |
| array equiv | 3 elements | 1,012.8 | 351.6 | 2.88× faster |
| Output reuse: std | 512 × 3, float64 | 13,221.2 | 4,579.2 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,578.5 | 2,277.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,632.0 | 911.0 | 2.89× faster |
| integer operator.power | 1,024 elements, int64 | 1,332.9 | 461.1 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,632.0 | 910.5 | 2.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,936.0 | 1,013.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,935.0 | 1,012.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,935.0 | 1,012.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,870.0 | 2,024.0 | 2.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 381.9 | 131.6 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,238.0 | 1,113.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,238.0 | 1,113.0 | 2.91× faster |
| int64 | scalar 3 | 208.6 | 71.7 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,239.0 | 1,113.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,239.0 | 1,113.0 | 2.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,543.0 | 1,215.0 | 2.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,542.5 | 1,214.0 | 2.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,845.0 | 1,316.0 | 2.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,846.0 | 1,316.0 | 2.92× faster |
| sort | 3 elements, non-monotonic | 551.2 | 188.2 | 2.93× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,604.4 | 546.6 | 2.94× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,378.0 | 810.0 | 2.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 536.3 | 182.2 | 2.94× faster |
| trace | 1 × 3 | 722.0 | 245.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,668.0 | 1,923.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,668.0 | 1,923.0 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,986.0 | 1,013.0 | 2.95× faster |
| eye | 32 × 32 | 961.5 | 325.7 | 2.95× faster |
| full like | 1,024 elements | 785.3 | 264.9 | 2.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,352.0 | 1,467.5 | 2.97× faster |
| Output reuse: less | 8 × 3, float64 | 480.7 | 161.9 | 2.97× faster |
| bool | scalar 1,024 | 186.7 | 62.7 | 2.98× faster |
| operator.divmod | 3 elements | 846.8 | 284.3 | 2.98× faster |
| Arguments: fromiter count | 512 Python integers | 6,031.3 | 2,023.9 | 2.98× faster |
| reshape | 3 elements | 505.9 | 169.3 | 2.99× faster |
| int64 | scalar 1,024 | 211.6 | 70.7 | 2.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,429.0 | 810.0 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 485.7 | 161.9 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,036.0 | 1,012.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,466.0 | 1,822.0 | 3.00× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,851.9 | 617.3 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,339.5 | 1,113.0 | 3.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 485.8 | 161.9 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 485.8 | 161.9 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,859.0 | 1,619.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,429.0 | 809.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,295.3 | 430.1 | 3.01× faster |
| random.randint | 1,024 elements | 8,180.6 | 2,708.8 | 3.02× faster |
| Array protocol: iter | 3 int64 elements | 428.1 | 141.7 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,461.0 | 4,453.0 | 3.02× faster |
| array equal | 3 elements | 804.2 | 265.9 | 3.02× faster |
| intp | scalar 3 | 217.1 | 71.7 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 75,503.5 | 24,898.0 | 3.03× faster |
| eye | 2 × 2 | 705.1 | 232.5 | 3.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,416.2 | 3,101.7 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,997.0 | 1,316.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,781.0 | 2,227.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,567.0 | 1,821.0 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,887.3 | 617.3 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,158.0 | 4,301.5 | 3.06× faster |
| matmul | 3 elements | 421.9 | 137.6 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,057.0 | 4,251.0 | 3.07× faster |
| fliplr | 3 elements | 273.9 | 89.1 | 3.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,745.0 | 1,214.5 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,744.0 | 1,214.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,744.0 | 1,214.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,745.0 | 1,214.0 | 3.08× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,966.8 | 1,285.2 | 3.09× faster |
| positive | 1,024 elements | 562.1 | 182.0 | 3.09× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,113.5 | 359.4 | 3.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,137.0 | 1,012.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,137.0 | 1,012.0 | 3.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,137.0 | 1,012.0 | 3.10× faster |
| fliplr | 1,024 elements | 277.9 | 89.6 | 3.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,555.0 | 1,467.5 | 3.10× faster |
| isneginf | 1,024 elements | 1,056.2 | 339.6 | 3.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,801.8 | 577.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,530.0 | 810.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,530.0 | 809.0 | 3.13× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,530.0 | 809.0 | 3.13× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,643.0 | 1,164.0 | 3.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,756.0 | 1,518.0 | 3.13× faster |
| Output reuse: left shift | 512 × 3, int64 | 824.7 | 263.1 | 3.13× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 471.2 | 150.2 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,983.5 | 2,226.0 | 3.14× faster |
| trace | 32 × 32 | 731.0 | 233.0 | 3.14× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.5 | 283.4 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,453.0 | 1,417.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,226.0 | 708.0 | 3.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,882.8 | 597.2 | 3.15× faster |
| Arguments: interp period | 512 elements | 9,714.8 | 3,076.4 | 3.16× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,952.5 | 5,364.0 | 3.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,846.0 | 1,215.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,542.0 | 1,113.5 | 3.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,542.0 | 1,113.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,542.0 | 1,113.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,542.0 | 1,113.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,542.5 | 1,113.0 | 3.18× faster |
| frombuffer.offset | 3 elements | 356.5 | 112.0 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,543.0 | 1,113.0 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,543.0 | 1,113.0 | 3.18× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,224.4 | 384.6 | 3.18× faster |
| Output reuse: sum | 512 × 3, float64 | 4,806.8 | 1,507.8 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,781.0 | 2,125.0 | 3.19× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,229.5 | 384.5 | 3.20× faster |
| nanmin | 1,024 elements, finite/NaN | 1,660.2 | 518.9 | 3.20× faster |
| Arguments: index tuple | 512 × 3, float64 | 971.5 | 303.6 | 3.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,781.6 | 556.7 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,239.0 | 1,012.0 | 3.20× faster |
| nonzero | 1,024 elements | 2,081.9 | 650.3 | 3.20× faster |
| Output reuse: radians | 512 × 3, float64 | 1,477.5 | 460.4 | 3.21× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 779.2 | 242.8 | 3.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,501.3 | 4,508.3 | 3.22× faster |
| stack | 3 elements | 1,248.7 | 388.2 | 3.22× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,042.3 | 323.8 | 3.22× faster |
| zeros like: dtype=int | 8 elements | 733.9 | 227.8 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,935.0 | 911.0 | 3.22× faster |
| clip | 1,024 elements | 1,595.6 | 495.2 | 3.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 9,159.5 | 2,834.0 | 3.23× faster |
| Output reuse: logical not | 512 × 3, float64 | 981.6 | 303.6 | 3.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,568.0 | 1,720.0 | 3.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,574.0 | 485.9 | 3.24× faster |
| Arguments: searchsorted right | 512 elements | 819.7 | 253.0 | 3.24× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,947.0 | 1,215.0 | 3.25× faster |
| Arguments: ones like shape | 8 × 3, float64 | 789.3 | 242.9 | 3.25× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,579.0 | 485.9 | 3.25× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 489.3 | 150.5 | 3.25× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 627.4 | 192.3 | 3.26× faster |
| outer | 1,024 elements | 6,316.5 | 1,934.6 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 16,950.2 | 5,188.0 | 3.27× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 492.6 | 150.7 | 3.27× faster |
| ix  | 1,024 elements | 1,589.1 | 486.1 | 3.27× faster |
| identity | 32 × 32 | 1,296.2 | 396.4 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,643.0 | 1,113.0 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 1,457.2 | 445.2 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,643.5 | 1,113.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,985.0 | 911.0 | 3.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,149.0 | 1,265.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,339.0 | 1,012.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,351.5 | 1,315.0 | 3.31× faster |
| broadcast arrays | 3 elements | 904.8 | 272.9 | 3.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,693.5 | 1,113.0 | 3.32× faster |
| Array method: prod | 1,024 elements | 1,410.7 | 424.3 | 3.32× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,690.9 | 2,312.4 | 3.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 500.0 | 150.3 | 3.33× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 509.4 | 153.1 | 3.33× faster |
| frombuffer.offset | 1,024 elements | 376.0 | 113.0 | 3.33× faster |
| nanmax | 1,024 elements, finite/NaN | 1,730.4 | 519.4 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,049.0 | 1,215.0 | 3.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,036.0 | 911.0 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 708.3 | 212.5 | 3.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 500.3 | 150.0 | 3.34× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,143.9 | 4,538.5 | 3.34× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 499.0 | 149.4 | 3.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,390.5 | 1,012.0 | 3.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,039.0 | 5,971.5 | 3.36× faster |
| cumprod | 1,024 elements | 3,719.7 | 1,107.2 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,745.0 | 1,113.0 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,099.5 | 1,214.0 | 3.38× faster |
| diff | 1,024 elements | 1,549.1 | 457.6 | 3.39× faster |
| 2D vector addition | indexed row, tuple as right operand | 507.9 | 150.0 | 3.39× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 514.3 | 151.8 | 3.39× faster |
| integer remainder | 1,024 elements, int64 | 1,545.0 | 455.9 | 3.39× faster |
| integer mod | 1,024 elements, int64 | 1,546.0 | 456.1 | 3.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,668.0 | 1,669.5 | 3.40× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.1 | 253.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,441.0 | 1,012.0 | 3.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,441.5 | 1,012.0 | 3.40× faster |
| Arguments: std correction | 512 × 3, float64 | 14,511.4 | 4,265.4 | 3.40× faster |
| 3D vector addition | indexed row, tuple as left operand | 515.5 | 151.0 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,579.0 | 1,923.0 | 3.42× faster |
| Array method: any | 1,024 elements | 861.5 | 251.5 | 3.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,287.0 | 2,125.0 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,429.5 | 708.0 | 3.43× faster |
| 3D vector addition | indexed row, tuple as right operand | 518.2 | 150.4 | 3.45× faster |
| Arguments: searchsorted right | 8 elements | 662.9 | 192.3 | 3.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,988.9 | 576.9 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 517.6 | 150.0 | 3.45× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,578.0 | 456.3 | 3.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,801.0 | 4,858.0 | 3.46× faster |
| Output reuse: var | 512 × 3, float64 | 12,264.9 | 3,541.8 | 3.46× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,104.9 | 607.2 | 3.47× faster |
| 2D vector addition | indexed row, tuple as left operand | 503.6 | 145.1 | 3.47× faster |
| Array method: sum | 3 elements | 348.3 | 100.3 | 3.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,048.0 | 1,164.0 | 3.48× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,588.7 | 455.4 | 3.49× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 708.4 | 202.4 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,542.0 | 1,012.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,250.0 | 1,214.0 | 3.50× faster |
| integer operator.matmul | 3 elements, int64 | 441.7 | 126.1 | 3.50× faster |
| ix  | 3 elements | 1,606.4 | 458.1 | 3.51× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,103.0 | 313.7 | 3.52× faster |
| moveaxis | 16 × 64 | 1,947.5 | 553.7 | 3.52× faster |
| matmul | 1,024 elements | 766.6 | 217.8 | 3.52× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 530.1 | 150.3 | 3.53× faster |
| log10 | 1,024 elements | 5,153.8 | 1,457.5 | 3.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,655.0 | 1,315.0 | 3.54× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,185.9 | 617.3 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,301.0 | 1,214.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,592.5 | 1,012.0 | 3.55× faster |
| where | 3 elements | 463.3 | 130.5 | 3.55× faster |
| meshgrid | two 32-element vectors | 7,461.8 | 2,100.9 | 3.55× faster |
| linalg.norm | 1,024 elements | 1,052.3 | 296.2 | 3.55× faster |
| mod | 1,024 elements | 4,460.0 | 1,253.5 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,770.0 | 1,620.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,530.0 | 709.0 | 3.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,530.5 | 708.0 | 3.57× faster |
| deg2rad | 1,024 elements | 1,053.3 | 294.1 | 3.58× faster |
| diff | 3 elements | 1,229.4 | 343.1 | 3.58× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,852.4 | 516.2 | 3.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 399.3 | 111.0 | 3.60× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 506.0 | 140.3 | 3.61× faster |
| fromiter | 1,024 elements | 13,237.9 | 3,664.8 | 3.61× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,133.4 | 313.7 | 3.61× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,778.3 | 1,598.9 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,573.9 | 435.2 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,845.5 | 1,062.5 | 3.62× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,558.7 | 430.1 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,049.0 | 1,113.0 | 3.64× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,988.8 | 546.5 | 3.64× faster |
| take | 3 elements | 656.8 | 180.3 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 492.7 | 135.2 | 3.64× faster |
| linspace: dtype=float64 | 512 samples | 3,330.2 | 911.0 | 3.66× faster |
| argmax | 1,024 elements | 1,065.1 | 291.3 | 3.66× faster |
| broadcast shapes | 1,024 elements | 864.9 | 236.0 | 3.66× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,567.0 | 1,518.0 | 3.67× faster |
| linspace: retstep=True | 512 samples | 2,677.4 | 728.8 | 3.67× faster |
| flatnonzero | 3 elements | 721.5 | 196.2 | 3.68× faster |
| 2D vector addition | existing row, tuple as left operand | 368.3 | 100.1 | 3.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 961.0 | 3.69× faster |
| 2D vector subtraction | existing row, tuple as left operand | 405.1 | 109.8 | 3.69× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,120.5 | 1,386.4 | 3.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 415.8 | 112.4 | 3.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,631.0 | 708.0 | 3.72× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,653.5 | 2,328.0 | 3.72× faster |
| where | 1,024 elements | 1,029.5 | 276.9 | 3.72× faster |
| moveaxis | 1 × 3 | 1,973.4 | 530.3 | 3.72× faster |
| zeros like: dtype=int | 512 elements | 870.5 | 232.8 | 3.74× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,704.0 | 2,327.5 | 3.74× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,477.4 | 394.7 | 3.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,277.5 | 608.0 | 3.75× faster |
| around | 1,024 elements | 777.8 | 207.6 | 3.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,554.0 | 1,215.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,553.5 | 1,214.5 | 3.75× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,134.3 | 1,897.4 | 3.76× faster |
| flatnonzero | 1,024 elements | 2,453.9 | 650.3 | 3.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,441.0 | 911.0 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,441.0 | 910.9 | 3.78× faster |
| 2D vector addition | existing row, tuple as right operand | 415.8 | 110.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,365.0 | 1,418.0 | 3.78× faster |
| vecdot | 3 elements | 361.0 | 95.1 | 3.80× faster |
| integer true divide | 3 elements, int64 | 496.1 | 130.6 | 3.80× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 426.5 | 112.0 | 3.81× faster |
| rollaxis | 1 × 3 | 501.4 | 131.5 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 46,709.0 | 12,247.0 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,424.0 | 2,733.0 | 3.81× faster |
| random.rand | 3 elements | 434.4 | 113.6 | 3.82× faster |
| ravel multi index | 3 elements | 560.2 | 146.4 | 3.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,492.5 | 911.0 | 3.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 429.2 | 111.9 | 3.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,321.0 | 344.1 | 3.84× faster |
| rollaxis | 16 × 64 | 494.5 | 128.5 | 3.85× faster |
| Output reuse: mean | 512 × 3, float64 | 5,960.4 | 1,548.3 | 3.85× faster |
| hstack | 1,024 elements | 1,302.7 | 338.2 | 3.85× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 413.8 | 107.3 | 3.86× faster |
| integer divide | 3 elements, int64 | 499.6 | 129.4 | 3.86× faster |
| 3D vector subtraction | existing row, tuple as right operand | 436.8 | 112.9 | 3.87× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,412.1 | 1,138.4 | 3.88× faster |
| 3D vector subtraction | existing row, tuple as left operand | 430.2 | 110.9 | 3.88× faster |
| broadcast arrays | 1,024 elements | 919.7 | 237.0 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,947.0 | 1,012.0 | 3.90× faster |
| squared distance | 1,024 elements | 1,241.7 | 317.1 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,728.0 | 2,733.0 | 3.93× faster |
| integer operator.true divide | 3 elements, int64 | 516.0 | 130.4 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,425.0 | 2,632.0 | 3.96× faster |
| Array method: all | 3 elements | 567.5 | 143.0 | 3.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,429.0 | 608.0 | 4.00× faster |
| ptp | 1,024 elements | 1,444.6 | 361.5 | 4.00× faster |
| expand dims | 1,024 elements | 1,160.2 | 290.3 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,643.0 | 910.9 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,250.0 | 1,062.5 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,048.0 | 1,012.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,644.0 | 911.0 | 4.00× faster |
| 3D vector addition | existing row, tuple as left operand | 420.6 | 104.8 | 4.01× faster |
| expand dims | 3 elements | 1,167.7 | 290.3 | 4.02× faster |
| zeros like: dtype=bool | 512 elements | 4,322.2 | 1,073.0 | 4.03× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,165.6 | 536.4 | 4.04× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,627.0 | 2,632.0 | 4.04× faster |
| identity | 2 × 2 | 1,074.6 | 265.9 | 4.04× faster |
| Output reuse: amax | 512 × 3, float64 | 8,181.6 | 2,023.9 | 4.04× faster |
| broadcast to | 1,024 elements | 1,570.5 | 386.9 | 4.06× faster |
| broadcast shapes | 3 elements | 898.8 | 220.6 | 4.07× faster |
| unique: return index | 512 elements | 7,378.3 | 1,806.6 | 4.08× faster |
| linspace: dtype=bool | 512 samples | 3,477.0 | 850.3 | 4.09× faster |
| full like | 3 elements | 521.9 | 126.0 | 4.14× faster |
| linspace: dtype=int64 | 512 samples | 4,069.1 | 981.8 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,934.5 | 708.0 | 4.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 424.6 | 102.3 | 4.15× faster |
| remainder | 1,024 elements | 4,962.1 | 1,194.9 | 4.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 20,947.9 | 5,009.0 | 4.18× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,533.6 | 1,082.8 | 4.19× faster |
| bincount | 1,024 elements | 1,205.0 | 286.8 | 4.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 414.8 | 98.6 | 4.21× faster |
| rad2deg | 1,024 elements | 1,046.0 | 248.6 | 4.21× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,664.7 | 394.6 | 4.22× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,728.7 | 6,806.5 | 4.22× faster |
| broadcast to | 3 elements | 1,570.5 | 371.5 | 4.23× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,756.2 | 1,123.3 | 4.23× faster |
| ones like | 1,024 elements | 1,028.3 | 242.5 | 4.24× faster |
| degrees | 1,024 elements | 1,062.5 | 249.8 | 4.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,592.3 | 3,430.5 | 4.25× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,335.8 | 313.7 | 4.26× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,541.7 | 5,045.1 | 4.27× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,688.5 | 2,732.0 | 4.28× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,115.4 | 1,194.1 | 4.28× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,431.9 | 333.9 | 4.29× faster |
| Array protocol: iter | 1,024 int64 elements | 21,434.9 | 4,995.1 | 4.29× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,477.5 | 344.1 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 415.6 | 96.6 | 4.30× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,654.9 | 384.6 | 4.30× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,442.5 | 1,032.1 | 4.30× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,149.0 | 961.5 | 4.32× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,789.5 | 2,732.0 | 4.32× faster |
| linspace: endpoint=False | 512 samples | 2,490.1 | 577.0 | 4.32× faster |
| cumsum | 1,024 elements | 3,749.6 | 861.5 | 4.35× faster |
| Output reuse: prod | 512 × 3, float64 | 4,361.5 | 1,001.8 | 4.35× faster |
| Output reuse: take | 512 × 3, float64 | 2,029.0 | 465.5 | 4.36× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 911.0 | 207.5 | 4.39× faster |
| full | 3 elements | 430.7 | 98.1 | 4.39× faster |
| round | 1,024 elements | 815.9 | 185.6 | 4.40× faster |
| ceil | 1,024 elements | 739.3 | 168.0 | 4.40× faster |
| operator.matmul | 3 elements | 375.5 | 85.1 | 4.41× faster |
| dot | 1,024 elements | 674.4 | 152.8 | 4.41× faster |
| Arguments: var correction | 512 × 3, float64 | 14,212.9 | 3,218.0 | 4.42× faster |
| Output reuse: prod | 8 × 3, float64 | 1,123.3 | 253.0 | 4.44× faster |
| vecdot | 1,024 elements | 713.6 | 159.8 | 4.47× faster |
| isposinf | 1,024 elements | 1,369.4 | 306.2 | 4.47× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,130.4 | 475.7 | 4.48× faster |
| repeat | 3 elements | 628.9 | 140.4 | 4.48× faster |
| interp | 1,024 elements | 3,127.1 | 697.1 | 4.49× faster |
| distance | 1,024 elements | 1,617.2 | 359.4 | 4.50× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,730.7 | 384.6 | 4.50× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,121.9 | 3,132.0 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,796.6 | 1,062.5 | 4.51× faster |
| interp.unordered | 3 elements | 477.0 | 105.6 | 4.52× faster |
| zeros like: dtype=float | 512 elements | 870.5 | 192.3 | 4.53× faster |
| inner | 3 elements | 419.8 | 92.6 | 4.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 27,478.8 | 6,052.4 | 4.54× faster |
| 2D vector cross product | pre-existing rows | 323.1 | 71.1 | 4.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,149.0 | 911.0 | 4.55× faster |
| meshgrid | two 3-element vectors | 6,762.7 | 1,483.4 | 4.56× faster |
| Output reuse: all | 8 × 3, float64 | 1,153.6 | 252.9 | 4.56× faster |
| dot | 3 elements | 326.2 | 71.2 | 4.58× faster |
| zeros like: dtype=float | 8 elements | 835.1 | 182.2 | 4.58× faster |
| 3D vector dot product | pre-existing rows | 338.1 | 73.5 | 4.60× faster |
| Output reuse: take | 8 × 3, float64 | 981.6 | 212.5 | 4.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,982.9 | 5,834.8 | 4.62× faster |
| 2D vector dot product | pre-existing rows | 335.4 | 72.4 | 4.63× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,896.0 | 839.9 | 4.64× faster |
| squared length | 1,024 elements | 690.5 | 148.3 | 4.66× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,649.5 | 354.2 | 4.66× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,879.4 | 617.4 | 4.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,250.0 | 911.0 | 4.67× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,039.4 | 435.3 | 4.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,953.4 | 414.9 | 4.71× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,143.5 | 242.8 | 4.71× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,957.2 | 1,457.2 | 4.77× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,548.3 | 323.8 | 4.78× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,073.2 | 850.1 | 4.79× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,022.1 | 212.5 | 4.81× faster |
| operator.matmul | 1,024 elements | 741.5 | 153.9 | 4.82× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,512.8 | 313.7 | 4.82× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,839.0 | 587.0 | 4.84× faster |
| Output reuse: amin | 8 × 3, float64 | 1,224.4 | 253.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,441.0 | 708.0 | 4.86× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,627.0 | 2,176.5 | 4.88× faster |
| array split | 3 elements | 3,817.3 | 780.8 | 4.89× faster |
| prod | 1,024 elements | 1,863.3 | 380.9 | 4.89× faster |
| array | 1,024 elements | 18,192.1 | 3,706.6 | 4.91× faster |
| Array method: mean | 1,024 elements | 1,464.5 | 296.3 | 4.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,211.4 | 445.3 | 4.97× faster |
| interp | 3 elements | 535.3 | 107.1 | 5.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,624.2 | 323.8 | 5.02× faster |
| argwhere | 1,024 elements | 3,319.1 | 661.4 | 5.02× faster |
| Output reuse: amax | 8 × 3, float64 | 1,224.5 | 242.9 | 5.04× faster |
| Output reuse: sum | 8 × 3, float64 | 1,173.9 | 232.7 | 5.04× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,353.2 | 465.6 | 5.05× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,942.0 | 1,366.2 | 5.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,655.0 | 911.0 | 5.11× faster |
| Output reuse: stack | 512 × 3, float64 | 4,867.5 | 951.2 | 5.12× faster |
| zeros like | 1,024 elements | 855.1 | 166.7 | 5.13× faster |
| Output reuse: isneginf | 8 × 3, float64 | 779.2 | 151.8 | 5.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,794.3 | 1,123.4 | 5.16× faster |
| vector norm: ord=1, axis=0 | 8 elements | 941.4 | 182.2 | 5.17× faster |
| std | 1,024 elements | 5,667.2 | 1,087.5 | 5.21× faster |
| amin | 1,024 elements | 1,000.9 | 191.2 | 5.23× faster |
| amax | 1,024 elements | 1,005.9 | 191.3 | 5.26× faster |
| determinant | 32 × 32 | 5,409.4 | 1,028.2 | 5.26× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,740.5 | 2,226.5 | 5.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,870.0 | 1,113.0 | 5.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,871.0 | 1,113.0 | 5.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,287.0 | 1,366.5 | 5.33× faster |
| squared length | 3 elements | 357.6 | 66.2 | 5.40× faster |
| inner | 1,024 elements | 845.0 | 156.4 | 5.40× faster |
| diagflat | 32 elements | 2,380.2 | 440.2 | 5.41× faster |
| 3D vector squared length | pre-existing rows | 368.0 | 67.7 | 5.44× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,046.0 | 556.5 | 5.47× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,494.9 | 455.5 | 5.48× faster |
| linalg.det | 32 × 32 | 5,612.8 | 1,019.3 | 5.51× faster |
| ones like | 3 elements | 654.3 | 118.5 | 5.52× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,459.1 | 445.3 | 5.52× faster |
| hstack | 3 elements | 869.9 | 157.3 | 5.53× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,816.9 | 870.3 | 5.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,174.0 | 1,114.0 | 5.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,174.0 | 1,113.5 | 5.54× faster |
| 2D vector squared length | pre-existing rows | 373.0 | 67.2 | 5.55× faster |
| Array method: mean | 3 elements | 1,349.0 | 243.0 | 5.55× faster |
| argmin | 1,024 elements | 1,043.7 | 187.7 | 5.56× faster |
| Output reuse: any | 8 × 3, float64 | 1,184.0 | 212.5 | 5.57× faster |
| Arguments: index memoryview | 8 × 3, float64 | 961.3 | 172.1 | 5.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,275.0 | 1,113.5 | 5.64× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,353.2 | 414.9 | 5.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,325.5 | 1,114.0 | 5.68× faster |
| split | 3 elements | 4,658.3 | 818.1 | 5.69× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,214.4 | 212.5 | 5.71× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,042.4 | 182.1 | 5.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,376.0 | 1,113.0 | 5.73× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,393.7 | 415.0 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 8,449.9 | 1,462.3 | 5.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,228.9 | 2,631.8 | 5.79× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,806.8 | 829.8 | 5.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,477.5 | 1,114.0 | 5.81× faster |
| split | 1,024 elements | 6,341.9 | 1,090.5 | 5.82× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 31,653.7 | 5,419.9 | 5.84× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,123.6 | 192.3 | 5.84× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,543.2 | 263.2 | 5.86× faster |
| ones | 3 elements | 518.6 | 88.4 | 5.87× faster |
| around | 3 elements | 699.6 | 119.0 | 5.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,042.3 | 177.1 | 5.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,059.4 | 1,538.6 | 5.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,887.3 | 1,508.2 | 5.89× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,836.7 | 1,498.1 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,971.0 | 1,012.0 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,579.0 | 1,113.0 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,793.0 | 1,316.0 | 5.92× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,006.4 | 1,507.8 | 5.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 34,867.0 | 5,769.0 | 6.04× faster |
| unique: return index | 8 elements | 2,464.5 | 404.9 | 6.09× faster |
| linspace: dtype=int64 | 8 samples | 3,269.5 | 536.5 | 6.09× faster |
| Arguments: unique options | 512 elements | 16,717.5 | 2,712.0 | 6.16× faster |
| random.uniform | 3 elements | 1,104.5 | 178.9 | 6.17× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,315.6 | 212.5 | 6.19× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,012.8 | 1,123.3 | 6.24× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,650.0 | 2,024.0 | 6.25× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,138.8 | 182.2 | 6.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,591.0 | 1,214.5 | 6.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,983.0 | 1,113.0 | 6.27× faster |
| searchsorted | 3 elements | 614.5 | 97.1 | 6.33× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,823.7 | 445.4 | 6.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,477.0 | 1,012.0 | 6.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,948.0 | 303.6 | 6.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,869.0 | 911.0 | 6.44× faster |
| sum | 1,024 elements | 1,071.5 | 166.3 | 6.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,871.0 | 910.0 | 6.45× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,113.1 | 172.1 | 6.47× faster |
| isclose | 1,024 elements | 9,693.7 | 1,495.4 | 6.48× faster |
| round | 3 elements | 601.0 | 92.6 | 6.49× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,498.0 | 1,923.0 | 6.50× faster |
| argmax | 3 elements | 738.0 | 111.5 | 6.62× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,745.7 | 263.1 | 6.64× faster |
| ravel multi index | 1,024 elements | 3,649.0 | 547.8 | 6.66× faster |
| tile | 1,024 elements | 2,122.3 | 317.2 | 6.69× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,563.4 | 232.7 | 6.72× faster |
| Array protocol: contains | 1,024 int64 elements | 1,191.6 | 176.7 | 6.74× faster |
| diagflat | 3 elements | 2,165.6 | 319.2 | 6.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,567.0 | 809.5 | 6.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,088.1 | 1,903.0 | 6.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,275.0 | 911.0 | 6.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,781.0 | 258.1 | 6.90× faster |
| array split | 1,024 elements | 5,992.4 | 865.9 | 6.92× faster |
| linspace: dtype=bool | 8 samples | 2,874.8 | 415.0 | 6.93× faster |
| linspace | 1,024 elements | 2,900.0 | 418.2 | 6.93× faster |
| linspace: endpoint=False | 8 samples | 2,176.3 | 313.8 | 6.94× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,684.9 | 242.8 | 6.94× faster |
| any | 3 elements | 1,143.8 | 164.8 | 6.94× faster |
| linspace: dtype=float64 | 8 samples | 2,884.9 | 410.0 | 7.04× faster |
| zeros like | 3 elements | 627.2 | 89.1 | 7.04× faster |
| argmin | 3 elements | 744.9 | 105.1 | 7.09× faster |
| linspace: retstep=True | 8 samples | 2,550.8 | 359.4 | 7.10× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,030.3 | 1,675.2 | 7.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,819.5 | 810.0 | 7.18× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,388.0 | 1,012.0 | 7.30× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,679.5 | 911.0 | 7.33× faster |
| argsort | 3 elements, non-monotonic | 859.5 | 114.0 | 7.54× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,881.0 | 911.0 | 7.55× faster |
| Arguments: interp period | 8 elements | 5,494.9 | 718.5 | 7.65× faster |
| ptp | 3 elements | 1,279.7 | 167.3 | 7.65× faster |
| indices | 2 × 2 | 1,611.4 | 210.1 | 7.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,205.5 | 3,532.3 | 7.70× faster |
| outer | 3 elements | 1,137.8 | 146.9 | 7.75× faster |
| allclose | 1,024 elements | 10,963.9 | 1,398.7 | 7.84× faster |
| nansum | 1,024 elements, finite/NaN | 4,104.1 | 521.9 | 7.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,279.2 | 415.0 | 7.90× faster |
| cumprod | 3 elements | 891.5 | 112.3 | 7.94× faster |
| squared distance | 3 elements | 573.0 | 71.7 | 7.99× faster |
| isneginf | 3 elements | 820.1 | 102.6 | 7.99× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,700.0 | 212.5 | 8.00× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,024.4 | 253.0 | 8.00× faster |
| mean | 1,024 elements | 1,754.3 | 218.1 | 8.04× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,337.0 | 911.0 | 8.05× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,811.4 | 222.6 | 8.14× faster |
| interp.unordered | 1,024 elements | 40,332.2 | 4,924.8 | 8.19× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,004.2 | 242.9 | 8.25× faster |
| 3D vector squared distance | pre-existing rows | 590.2 | 71.4 | 8.27× faster |
| isposinf | 3 elements | 996.4 | 120.5 | 8.27× faster |
| 2D vector squared distance | pre-existing rows | 595.5 | 72.0 | 8.27× faster |
| amax | 3 elements | 879.1 | 105.4 | 8.34× faster |
| interp.periodic | 3 elements | 4,764.9 | 571.2 | 8.34× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,437.4 | 172.1 | 8.35× faster |
| cumsum | 3 elements | 979.5 | 116.5 | 8.41× faster |
| amin | 3 elements | 889.8 | 105.6 | 8.43× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,297.7 | 2,975.6 | 8.50× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,326.9 | 3,213.4 | 8.50× faster |
| prod | 3 elements | 965.5 | 113.0 | 8.54× faster |
| sum | 3 elements | 895.2 | 103.7 | 8.63× faster |
| any | 1,024 elements | 1,272.3 | 146.4 | 8.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,137.7 | 2,985.8 | 8.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,942.4 | 3,041.4 | 8.86× faster |
| clip | 3 elements | 1,280.9 | 144.2 | 8.88× faster |
| Output reuse: mean | 8 × 3, float64 | 2,069.5 | 232.8 | 8.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 18,015.0 | 2,024.0 | 8.90× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,079.0 | 3,036.3 | 8.92× faster |
| fabs | 1,024 elements | 1,851.4 | 202.7 | 9.13× faster |
| roll | 1,024 elements | 4,257.5 | 466.1 | 9.13× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,011.8 | 870.5 | 9.20× faster |
| 3D vector distance | pre-existing rows | 953.3 | 102.8 | 9.27× faster |
| linalg.norm | 3 elements | 705.6 | 75.2 | 9.38× faster |
| 3D vector length (norm) | pre-existing rows | 721.0 | 76.4 | 9.44× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,830.3 | 1,781.2 | 9.45× faster |
| 2D vector length (norm) | pre-existing rows | 728.5 | 77.0 | 9.46× faster |
| distance | 3 elements | 974.2 | 102.1 | 9.54× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,741.0 | 182.2 | 9.56× faster |
| cross | 1,024 × 3 | 15,176.3 | 1,583.0 | 9.59× faster |
| all | 3 elements | 1,083.2 | 109.3 | 9.91× faster |
| Output reuse: any | 512 × 3, float64 | 4,801.8 | 475.6 | 10.10× faster |
| Output reuse: var | 8 × 3, float64 | 4,700.6 | 465.5 | 10.10× faster |
| 2D vector distance | pre-existing rows | 1,040.6 | 102.8 | 10.12× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,671.6 | 263.1 | 10.15× faster |
| Output reuse: std | 8 × 3, float64 | 5,166.0 | 506.0 | 10.21× faster |
| nansum | 3 elements, finite/NaN | 2,224.9 | 217.1 | 10.25× faster |
| mean | 3 elements | 1,594.0 | 154.4 | 10.32× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,408.4 | 232.7 | 10.35× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,961.9 | 1,508.8 | 10.58× faster |
| Output reuse: all | 512 × 3, float64 | 5,095.1 | 450.3 | 11.31× faster |
| determinant | 3 × 3 | 1,478.4 | 127.6 | 11.59× faster |
| linalg.det | 3 × 3 | 1,362.0 | 117.2 | 11.62× faster |
| unique: return counts | 8 elements | 4,458.3 | 379.5 | 11.75× faster |
| linspace | 3 elements | 2,265.9 | 189.2 | 11.98× faster |
| Arguments: unique equal nan | 8 elements | 4,381.8 | 364.3 | 12.03× faster |
| normalize | 3 elements | 1,090.4 | 88.4 | 12.33× faster |
| 2D vector normalization | pre-existing rows | 1,146.6 | 91.3 | 12.56× faster |
| 3D vector normalization | pre-existing rows | 1,147.3 | 91.0 | 12.61× faster |
| random.randint | 3 elements | 2,512.0 | 197.3 | 12.73× faster |
| argwhere | 3 elements | 1,521.7 | 116.9 | 13.02× faster |
| Arguments: var correction | 8 × 3, float64 | 4,953.6 | 379.5 | 13.05× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,718.6 | 2,196.3 | 13.08× faster |
| roll | 3 elements | 3,997.6 | 304.2 | 13.14× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,994.5 | 526.3 | 13.29× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,413.9 | 394.7 | 13.72× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,555.6 | 2,226.6 | 13.72× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,867.5 | 354.2 | 13.74× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,737.8 | 414.9 | 13.83× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,306.8 | 1,968.5 | 13.87× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,651.7 | 2,196.2 | 13.96× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,956.1 | 556.8 | 14.29× faster |
| Array protocol: contains | 3 int64 elements | 959.4 | 65.3 | 14.69× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,716.6 | 1,882.5 | 14.72× faster |
| nanmax | 3 elements, finite/NaN | 1,609.9 | 109.1 | 14.76× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 33,561.5 | 2,226.7 | 15.07× faster |
| Arguments: unique options | 8 elements | 8,176.6 | 536.3 | 15.25× faster |
| nanmin | 3 elements, finite/NaN | 1,626.3 | 106.6 | 15.26× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,261.2 | 1,781.3 | 15.30× faster |
| tile | 3 elements | 1,891.7 | 123.0 | 15.38× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,387.7 | 1,680.1 | 16.30× faster |
| Output reuse: nanmax | 512 × 3, float64 | 33,313.6 | 2,023.9 | 16.46× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,049.7 | 298.5 | 16.92× faster |
| Arguments: std correction | 8 × 3, float64 | 5,651.8 | 333.9 | 16.93× faster |
| unique | 1,024 elements | 7,352.0 | 427.2 | 17.21× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,629.7 | 850.1 | 18.39× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,365.4 | 1,255.1 | 21.01× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,188.4 | 1,244.9 | 21.04× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 30,297.5 | 1,376.5 | 22.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 69,046.1 | 3,016.1 | 22.89× faster |
| std | 3 elements | 4,845.6 | 209.1 | 23.17× faster |
| sum method: out | 512 × 4 × 3, float64 | 30,019.1 | 1,285.3 | 23.36× faster |
| unique | 3 elements | 5,237.0 | 211.5 | 24.76× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,930.0 | 617.3 | 27.43× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,279.9 | 728.8 | 27.83× faster |
| unique: axis=0, return index | 8 × 2 | 15,021.5 | 475.7 | 31.58× faster |
| isclose | 3 elements | 7,890.1 | 242.5 | 32.54× faster |
| unique: axis=0, return counts | 8 × 2 | 16,954.7 | 485.8 | 34.90× faster |
| unique: axis=0, return counts | 512 × 2 | 131,842.2 | 3,730.1 | 35.35× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 145,684.3 | 3,988.1 | 36.53× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 183,619.1 | 4,968.7 | 36.96× faster |
| unique: axis=0, return index | 512 × 2 | 137,986.4 | 3,370.7 | 40.94× faster |
| allclose | 3 elements | 9,026.4 | 152.9 | 59.03× faster |
| 3D vector cross product | pre-existing rows | 10,999.2 | 93.8 | 117.26× faster |
| cross | 3 elements | 10,744.1 | 89.0 | 120.72× faster |
| Array protocol: repr | 3 int64 elements | 12,484.8 | 103.0 | 121.21× faster |
| coplanar | 4 points | 12,464.7 | 45.3 | 275.16× faster |
| coplanar | 1,024 points | 656,136.0 | 881.2 | 744.59× faster |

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

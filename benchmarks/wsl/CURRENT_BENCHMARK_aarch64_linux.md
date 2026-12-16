# nvarray full benchmark (aarch64, linux)

**2026-12-16 06:23 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.39× faster** · Average nvarray vs NumPy: **3.97× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 149.2 | 164.2 | 1.10× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 181.0 | 189.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.8 | 60.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 60.8 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 57.8 | 59.8 | 1.03× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 154.2 | 159.2 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 58.8 | 59.3 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.4 | 52.5 | 1.00× slower |
| Array method: tolist | 3 elements | 108.5 | 107.7 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 52.2 | 51.8 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,944.0 | 66,473.4 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 169.1 | 159.2 | 1.06× faster |
| Arguments: astype copy | 512 × 3, float64 | 169.2 | 159.2 | 1.06× faster |
| nvarray | 1,024 elements | 182.6 | 170.7 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 149.3 | 139.3 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 83,210.4 | 77,305.4 | 1.08× faster |
| Array method: tobytes | 3 elements | 91.0 | 82.8 | 1.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 187.9 | 167.0 | 1.13× faster |
| Array method: transpose | 1,024 elements | 184.9 | 162.5 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,036.0 | 909.7 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,955.6 | 49,079.1 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 1,000.0 | 1.15× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,432.9 | 61,132.2 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 253.7 | 217.9 | 1.16× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 700.0 | 600.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,221.8 | 1,042.5 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 123.2 | 103.8 | 1.19× faster |
| Array method: tolist | 1,024 elements | 16,138.0 | 13,590.9 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 750.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 999.9 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,099.5 | 900.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,500.0 | 6,900.0 | 1.23× faster |
| Array method: transpose | 3 elements | 196.9 | 159.5 | 1.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,200.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,000.0 | 800.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,000.0 | 800.0 | 1.25× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 800.0 | 1.25× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,200.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 750.0 | 600.0 | 1.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,900.0 | 1.26× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 700.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| in-place bitwise xor | 3 elements | 896.0 | 696.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 2,400.0 | 1.29× faster |
| Array method: reshape | 3 elements | 140.3 | 108.3 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 825.7 | 636.7 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 1,000.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 107.1 | 81.5 | 1.31× faster |
| zeros | 1,024 elements | 184.0 | 139.7 | 1.32× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,257.9 | 3,213.3 | 1.33× faster |
| Arguments: empty like shape | 8 × 3, float64 | 318.3 | 238.8 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| in-place bitwise or | 1,024 elements | 1,194.0 | 895.0 | 1.33× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,700.0 | 9,500.0 | 1.34× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,249.5 | 2,400.0 | 1.35× faster |
| in-place bitwise or | 3 elements | 945.0 | 696.5 | 1.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 950.0 | 700.0 | 1.36× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 700.0 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 189.0 | 139.2 | 1.36× faster |
| Arguments: bincount weights | 512 elements | 825.7 | 606.8 | 1.36× faster |
| empty | 3 elements | 109.7 | 80.6 | 1.36× faster |
| Array method: ravel | 3 elements | 117.8 | 85.8 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 799.9 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 650.0 | 1.38× faster |
| integer subtract | 1,024 elements, int64 | 401.1 | 289.2 | 1.39× faster |
| Output reuse: abs | 512 × 3, float64 | 427.8 | 308.4 | 1.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 348.2 | 248.8 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 999.9 | 1.40× faster |
| Array method: reshape | 1,024 elements | 168.1 | 119.5 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,300.0 | 5,900.0 | 1.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 850.0 | 1.41× faster |
| Output reuse: maximum | 512 × 3, float64 | 746.1 | 527.2 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 2,250.0 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,250.0 | 5,800.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 999.9 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 999.9 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| in-place bitwise and | 3 elements | 995.0 | 696.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,500.0 | 1.43× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 328.3 | 228.8 | 1.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| iterable | 3 elements | 94.7 | 65.8 | 1.44× faster |
| nvarray | 3 elements | 121.1 | 83.9 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 900.0 | 1.44× faster |
| random.seed | seed value | 1,171.2 | 809.6 | 1.45× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,431.5 | 5,133.4 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,450.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,450.0 | 1,000.0 | 1.45× faster |
| empty | 1,024 elements | 137.3 | 94.4 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,617.5 | 1,791.7 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 467.5 | 318.3 | 1.47× faster |
| isnan | 1,024 elements | 313.6 | 213.4 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 850.0 | 1.47× faster |
| bincount | 3 elements | 238.3 | 162.0 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 950.0 | 1.47× faster |
| Output reuse: arctan | 8 × 3, float64 | 338.2 | 228.8 | 1.48× faster |
| Output reuse: log1p | 8 × 3, float64 | 353.2 | 238.8 | 1.48× faster |
| maximum | 1,024 elements | 418.5 | 282.6 | 1.48× faster |
| fmin | 3 elements | 233.3 | 157.5 | 1.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,229.9 | 8,255.0 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 288.5 | 194.0 | 1.49× faster |
| add | 1,024 elements | 410.0 | 275.7 | 1.49× faster |
| zeros | 3 elements | 122.8 | 82.2 | 1.49× faster |
| minimum | 1,024 elements | 423.3 | 282.7 | 1.50× faster |
| in-place power | 3 elements | 895.0 | 597.0 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 358.1 | 238.8 | 1.50× faster |
| Output reuse: concatenate | 8 × 3, float64 | 507.4 | 338.3 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 900.0 | 600.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,650.0 | 1,100.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,350.0 | 900.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| in-place left shift | 1,024 elements | 1,194.0 | 796.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 799.9 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 799.5 | 1.50× faster |
| in-place right shift | 1,024 elements | 1,194.0 | 795.5 | 1.50× faster |
| float64 | scalar 3 | 124.6 | 82.8 | 1.50× faster |
| rint | 3 elements | 196.9 | 130.6 | 1.51× faster |
| sqrt | 1,024 elements | 495.3 | 328.3 | 1.51× faster |
| var | 1,024 elements | 5,249.9 | 3,472.7 | 1.51× faster |
| Arguments: fromiter count | 8 Python integers | 497.5 | 328.3 | 1.52× faster |
| float64 | scalar 1,024 | 107.7 | 70.8 | 1.52× faster |
| fmax | 1,024 elements | 443.7 | 290.6 | 1.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 850.0 | 1.53× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 850.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,157.9 | 4,655.9 | 1.54× faster |
| multiply | 1,024 elements | 418.7 | 272.2 | 1.54× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 795.9 | 517.3 | 1.54× faster |
| var | 3 elements | 4,451.3 | 2,892.4 | 1.54× faster |
| Output reuse: greater | 512 × 3, float64 | 537.2 | 348.2 | 1.54× faster |
| iterable | 1,024 elements | 111.7 | 72.3 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,400.0 | 5,400.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 278.6 | 179.1 | 1.56× faster |
| Output reuse: isfinite | 8 × 3, float64 | 278.6 | 179.0 | 1.56× faster |
| ndim | 3 elements | 138.1 | 88.7 | 1.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,534.9 | 8,050.0 | 1.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,500.0 | 5,450.0 | 1.56× faster |
| fabs | 3 elements | 220.3 | 141.1 | 1.56× faster |
| floor divide | 1,024 elements | 4,293.3 | 2,749.6 | 1.56× faster |
| Output reuse: negative | 512 × 3, float64 | 442.7 | 283.5 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,250.0 | 800.0 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 497.5 | 318.3 | 1.56× faster |
| Output reuse: divmod | 8 × 3, float64 | 731.2 | 467.6 | 1.56× faster |
| Output reuse: isinf | 512 × 3, float64 | 482.5 | 308.4 | 1.56× faster |
| Output reuse: degrees | 8 × 3, float64 | 288.5 | 184.0 | 1.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 686.4 | 437.7 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| sqrt out | 512 elements | 440.0 | 280.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,635.0 | 8,040.0 | 1.57× faster |
| Output reuse: signbit | 512 × 3, float64 | 437.7 | 278.5 | 1.57× faster |
| in-place left shift | 3 elements | 1,094.0 | 696.0 | 1.57× faster |
| in-place right shift | 3 elements | 1,095.0 | 696.0 | 1.57× faster |
| random.rand | 1,024 elements | 3,768.4 | 2,395.2 | 1.57× faster |
| sin out | 8 elements | 300.0 | 190.0 | 1.58× faster |
| Output reuse: multiply | 512 × 3, float64 | 676.5 | 427.8 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,449.5 | 2,800.0 | 1.59× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 616.8 | 388.0 | 1.59× faster |
| integer less | 1,024 elements, int64 | 391.0 | 245.9 | 1.59× faster |
| Output reuse: expm1 | 8 × 3, float64 | 348.1 | 218.9 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,200.0 | 1.59× faster |
| Output reuse: fmin | 512 × 3, float64 | 746.2 | 467.5 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 369.7 | 231.3 | 1.60× faster |
| in-place bitwise xor | 1,024 elements | 1,194.0 | 746.5 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,500.0 | 1.60× faster |
| count nonzero | 1,024 elements | 497.5 | 310.6 | 1.60× faster |
| fmin | 1,024 elements | 449.2 | 279.7 | 1.61× faster |
| integer equal | 1,024 elements, int64 | 365.0 | 226.8 | 1.61× faster |
| array | 3 elements | 203.8 | 126.6 | 1.61× faster |
| Array method: flatten | 1,024 elements | 308.4 | 190.9 | 1.62× faster |
| arcsin | 1,024 elements | 3,982.2 | 2,462.2 | 1.62× faster |
| frombuffer.writable | 3 elements | 156.5 | 96.7 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 696.4 | 428.4 | 1.63× faster |
| Array method: copy | 1,024 elements | 300.1 | 184.3 | 1.63× faster |
| greater | 1,024 elements | 376.3 | 230.6 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,344.5 | 1,435.3 | 1.63× faster |
| take | 1,024 elements | 1,341.5 | 821.1 | 1.63× faster |
| Array method: flatten | 3 elements | 161.5 | 98.8 | 1.63× faster |
| radians | 3 elements | 201.1 | 123.0 | 1.63× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 716.3 | 437.7 | 1.64× faster |
| isfinite | 1,024 elements | 342.0 | 208.9 | 1.64× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,049.5 | 7,350.0 | 1.64× faster |
| equal | 1,024 elements | 378.8 | 230.9 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 378.7 | 230.8 | 1.64× faster |
| less | 1,024 elements | 384.0 | 233.8 | 1.64× faster |
| less equal | 1,024 elements | 377.0 | 229.5 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,100.0 | 1.65× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,655.0 | 3,435.0 | 1.65× faster |
| integer multiply | 1,024 elements, int64 | 580.7 | 352.6 | 1.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 850.0 | 1.65× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 850.0 | 1.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| Output reuse: isinf | 8 × 3, float64 | 278.6 | 169.1 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,500.0 | 5,150.0 | 1.65× faster |
| deg2rad | 3 elements | 201.9 | 122.3 | 1.65× faster |
| frombuffer.writable | 1,024 elements | 158.0 | 95.7 | 1.65× faster |
| Arguments: empty like shape | 512 × 3, float64 | 378.0 | 228.8 | 1.65× faster |
| operator.xor | 1,024 elements | 459.1 | 277.6 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,600.0 | 5,800.0 | 1.66× faster |
| greater equal | 1,024 elements | 378.4 | 228.5 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,300.0 | 5,000.0 | 1.66× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 412.9 | 248.7 | 1.66× faster |
| arctan | 1,024 elements | 3,307.7 | 1,989.6 | 1.66× faster |
| fromiter | 3 elements | 406.5 | 244.4 | 1.66× faster |
| integer operator.multiply | 1,024 elements, int64 | 601.5 | 361.2 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 746.1 | 447.7 | 1.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 746.2 | 447.7 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,904.2 | 4,138.6 | 1.67× faster |
| integer greater | 1,024 elements, int64 | 384.2 | 229.8 | 1.67× faster |
| power | 1,024 elements | 6,322.4 | 3,777.6 | 1.67× faster |
| isinf | 3 elements | 206.9 | 123.1 | 1.68× faster |
| pow | 1,024 elements | 6,449.4 | 3,834.4 | 1.68× faster |
| signbit | 1,024 elements | 335.5 | 198.9 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,350.0 | 800.0 | 1.69× faster |
| mod | 3 elements | 233.6 | 138.2 | 1.69× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 353.2 | 208.9 | 1.69× faster |
| isinf | 1,024 elements | 361.9 | 213.9 | 1.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| where(condition): 1d | 8 elements | 330.0 | 195.0 | 1.69× faster |
| fmin.different | 3 elements | 210.9 | 124.6 | 1.69× faster |
| where(condition): 1d | 512 elements | 1,000.0 | 590.0 | 1.69× faster |
| Array method: copy | 3 elements | 162.9 | 96.1 | 1.70× faster |
| Output reuse: square | 8 × 3, float64 | 278.6 | 164.2 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 389.6 | 229.0 | 1.70× faster |
| integer operator.equal | 1,024 elements, int64 | 396.5 | 232.8 | 1.70× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,350.0 | 1.70× faster |
| trunc | 3 elements | 248.3 | 145.6 | 1.71× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,974.3 | 2,914.9 | 1.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 398.9 | 233.6 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,500.0 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,193.5 | 697.0 | 1.71× faster |
| bitwise and | 1,024 elements | 446.1 | 260.5 | 1.71× faster |
| integer add | 3 elements, int64 | 227.7 | 132.9 | 1.71× faster |
| arcsinh | 3 elements | 239.3 | 139.6 | 1.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,750.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| rint | 1,024 elements | 382.9 | 222.3 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,100.0 | 4,700.0 | 1.72× faster |
| remainder | 3 elements | 237.7 | 137.9 | 1.72× faster |
| signbit | 3 elements | 208.9 | 121.1 | 1.73× faster |
| bitwise xor | 1,024 elements | 442.1 | 256.1 | 1.73× faster |
| integer operator.less | 1,024 elements, int64 | 398.1 | 230.6 | 1.73× faster |
| fmax | 3 elements | 267.7 | 155.0 | 1.73× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 636.7 | 368.1 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 5,600.0 | 1.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 517.3 | 298.5 | 1.73× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| integer operator.subtract | 1,024 elements, int64 | 473.4 | 272.5 | 1.74× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,207.8 | 3,566.5 | 1.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 460.8 | 264.7 | 1.74× faster |
| integer operator.greater equal | 1,024 elements, int64 | 404.4 | 231.4 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 461.0 | 263.6 | 1.75× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 417.8 | 238.8 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: logical not | 8 × 3, float64 | 278.6 | 159.2 | 1.75× faster |
| bitwise or | 1,024 elements | 480.5 | 274.5 | 1.75× faster |
| Output reuse: sign | 8 × 3, float64 | 278.6 | 159.1 | 1.75× faster |
| integer add | 1,024 elements, int64 | 408.3 | 232.7 | 1.75× faster |
| Output reuse: ceil | 512 × 3, float64 | 507.3 | 288.5 | 1.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,250.0 | 1.76× faster |
| divide | 1,024 elements | 435.9 | 247.6 | 1.76× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,750.0 | 6,100.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,400.0 | 5,900.0 | 1.76× faster |
| integer not equal | 1,024 elements, int64 | 406.4 | 230.0 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 547.2 | 308.4 | 1.77× faster |
| trunc | 1,024 elements | 399.8 | 225.3 | 1.77× faster |
| Output reuse: isnan | 512 × 3, float64 | 477.5 | 268.6 | 1.78× faster |
| arcsin | 3 elements | 244.3 | 137.1 | 1.78× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,950.0 | 6,700.0 | 1.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,600.0 | 3,700.0 | 1.78× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,160.0 | 650.0 | 1.78× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.7 | 139.3 | 1.79× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: log2 | 8 × 3, float64 | 338.2 | 189.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,700.0 | 950.0 | 1.79× faster |
| Array method: all | 1,024 elements | 729.7 | 406.9 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,978.6 | 2,215.9 | 1.80× faster |
| not equal | 1,024 elements | 410.7 | 228.7 | 1.80× faster |
| divide | 3 elements | 219.8 | 122.3 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,500.0 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,791.0 | 994.5 | 1.80× faster |
| subtract | 1,024 elements | 409.7 | 227.4 | 1.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,550.0 | 1.81× faster |
| integer multiply | 3 elements, int64 | 220.5 | 121.8 | 1.81× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,450.0 | 800.0 | 1.81× faster |
| Output reuse: less equal | 512 × 3, float64 | 532.3 | 293.5 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 5,400.0 | 1.81× faster |
| ndim | 1,024 elements | 161.0 | 88.7 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,450.0 | 3,000.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,550.0 | 3,049.5 | 1.82× faster |
| true divide | 1,024 elements | 439.8 | 241.6 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 408.6 | 224.4 | 1.82× faster |
| arcsinh | 1,024 elements | 6,295.3 | 3,454.7 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,800.0 | 1.82× faster |
| rad2deg | 3 elements | 203.5 | 111.4 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,616.1 | 2,526.9 | 1.83× faster |
| sinh | 3 elements | 253.2 | 138.6 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 636.7 | 348.2 | 1.83× faster |
| in-place mod | 3 elements | 1,094.0 | 597.0 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 409.5 | 223.4 | 1.83× faster |
| Output reuse: abs | 8 × 3, float64 | 328.3 | 179.1 | 1.83× faster |
| Output reuse: exp | 8 × 3, float64 | 328.3 | 179.1 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.0 | 5,400.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| true divide | 3 elements | 226.8 | 123.4 | 1.84× faster |
| degrees | 3 elements | 204.1 | 110.9 | 1.84× faster |
| log10 | 3 elements | 246.8 | 134.1 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 348.2 | 189.0 | 1.84× faster |
| Output reuse: tan | 8 × 3, float64 | 348.2 | 189.0 | 1.84× faster |
| Output reuse: log | 8 × 3, float64 | 348.2 | 189.0 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 348.2 | 189.0 | 1.84× faster |
| Output reuse: fmax | 512 × 3, float64 | 761.1 | 412.8 | 1.84× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,358.0 | 736.1 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,850.0 | 1,000.0 | 1.85× faster |
| Output reuse: trunc | 512 × 3, float64 | 497.5 | 268.6 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 426.6 | 230.0 | 1.85× faster |
| in-place power | 1,024 elements | 1,293.0 | 697.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 3,130.0 | 1.86× faster |
| Output reuse: add | 512 × 3, float64 | 686.4 | 368.1 | 1.86× faster |
| Output reuse: ceil | 8 × 3, float64 | 278.5 | 149.3 | 1.87× faster |
| empty like | 3 elements | 180.5 | 96.7 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 278.5 | 149.2 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| Output reuse: floor | 8 × 3, float64 | 278.6 | 149.2 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 278.6 | 149.2 | 1.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 278.6 | 149.2 | 1.87× faster |
| log1p | 3 elements | 243.3 | 130.1 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| exp | 1,024 elements | 3,159.1 | 1,683.5 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,948.8 | 4,218.2 | 1.88× faster |
| integer subtract | 3 elements, int64 | 216.0 | 114.6 | 1.88× faster |
| Output reuse: sign | 512 × 3, float64 | 994.8 | 527.2 | 1.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,450.0 | 5,000.0 | 1.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 527.2 | 278.5 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 885.4 | 467.5 | 1.89× faster |
| fmin.different | 1,024 elements | 421.7 | 222.3 | 1.90× faster |
| concatenate | 1,024 elements | 672.0 | 354.0 | 1.90× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,850.0 | 1,500.0 | 1.90× faster |
| size | 1,024 elements | 175.5 | 92.2 | 1.90× faster |
| Output reuse: sinh | 8 × 3, float64 | 397.9 | 208.9 | 1.90× faster |
| Arguments: take clip | 512 × 3, float64 | 1,905.1 | 999.7 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 1,100.0 | 1.91× faster |
| integer negative | 1,024 elements, int64 | 344.3 | 180.3 | 1.91× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 895.3 | 467.6 | 1.91× faster |
| Arguments: reshape copy | 512 × 3, float64 | 895.4 | 467.6 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Arguments: transpose axes | 512 × 3, float64 | 457.6 | 238.7 | 1.92× faster |
| in-place floor divide | 3 elements | 1,144.0 | 596.5 | 1.92× faster |
| unique: return counts | 512 elements | 6,335.0 | 3,300.0 | 1.92× faster |
| Output reuse: rint | 512 × 3, float64 | 497.4 | 258.7 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 199.4 | 103.7 | 1.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| floor divide | 3 elements | 235.2 | 122.3 | 1.92× faster |
| Output reuse: floor | 512 × 3, float64 | 497.4 | 258.6 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,700.0 | 6,600.0 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,400.0 | 8,000.0 | 1.93× faster |
| Output reuse: clip | 512 × 3, float64 | 1,840.5 | 955.0 | 1.93× faster |
| indices | 32 × 32 | 2,209.4 | 1,146.1 | 1.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,400.0 | 1.93× faster |
| square | 3 elements | 240.3 | 124.6 | 1.93× faster |
| copysign | 3 elements | 229.8 | 119.1 | 1.93× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,390.0 | 720.0 | 1.93× faster |
| expm1 | 3 elements | 215.9 | 111.7 | 1.93× faster |
| Output reuse: signbit | 8 × 3, float64 | 288.5 | 149.2 | 1.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 577.0 | 298.4 | 1.93× faster |
| random.uniform | 1,024 elements | 4,754.1 | 2,455.6 | 1.94× faster |
| log | 3 elements | 240.3 | 124.1 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 308.4 | 159.2 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,099.5 | 1,600.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,600.0 | 1.94× faster |
| atleast 1d | 1,024 elements | 176.0 | 90.7 | 1.94× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 696.4 | 358.7 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| arctan2 | 3 elements | 241.9 | 124.3 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 368.1 | 189.0 | 1.95× faster |
| copy | 1,024 elements | 470.1 | 241.3 | 1.95× faster |
| Output reuse: floor divide | 8 × 3, float64 | 467.6 | 238.8 | 1.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 1,200.0 | 1.96× faster |
| Output reuse: hypot | 8 × 3, float64 | 467.6 | 238.7 | 1.96× faster |
| exp | 3 elements | 240.3 | 122.6 | 1.96× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 507.3 | 258.6 | 1.96× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,699.5 | 10,550.0 | 1.96× faster |
| logical xor | 3 elements | 229.1 | 116.7 | 1.96× faster |
| log2 | 3 elements | 242.8 | 123.6 | 1.96× faster |
| logical and | 1,024 elements | 714.8 | 363.1 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,203.5 | 1,119.3 | 1.97× faster |
| integer operator.add | 1,024 elements, int64 | 463.9 | 235.4 | 1.97× faster |
| integer divmod | 3 elements, int64 | 513.0 | 260.3 | 1.97× faster |
| Array method: max | 1,024 elements | 432.8 | 219.1 | 1.98× faster |
| isfinite | 3 elements | 240.3 | 121.6 | 1.98× faster |
| operator.divmod | 3 elements | 537.5 | 271.7 | 1.98× faster |
| abs | 1,024 elements | 357.2 | 180.5 | 1.98× faster |
| Array method: astype | 3 elements | 211.7 | 106.7 | 1.98× faster |
| empty like | 1,024 elements | 199.9 | 100.7 | 1.99× faster |
| expm1 | 1,024 elements | 3,629.7 | 1,822.6 | 1.99× faster |
| Output reuse: fabs | 8 × 3, float64 | 298.4 | 149.3 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 378.0 | 189.1 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,999.5 | 1,000.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 900.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 950.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,600.0 | 4,800.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 650.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 650.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,600.0 | 800.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 457.6 | 228.8 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 1,299.5 | 2.00× faster |
| logical or | 3 elements | 229.7 | 114.8 | 2.00× faster |
| frombuffer | 1,024 elements | 198.9 | 99.2 | 2.01× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,250.0 | 4,600.0 | 2.01× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,502.2 | 746.1 | 2.01× faster |
| isnan | 3 elements | 210.9 | 104.7 | 2.01× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,263.4 | 626.8 | 2.02× faster |
| Output reuse: invert | 512 × 3, int64 | 522.3 | 258.7 | 2.02× faster |
| negative | 1,024 elements | 359.7 | 178.1 | 2.02× faster |
| logical or | 1,024 elements | 698.8 | 345.7 | 2.02× faster |
| log1p | 1,024 elements | 4,699.5 | 2,321.1 | 2.02× faster |
| Array method: min | 1,024 elements | 438.1 | 216.2 | 2.03× faster |
| absolute | 1,024 elements | 366.5 | 180.8 | 2.03× faster |
| right shift | 3 elements | 227.4 | 112.0 | 2.03× faster |
| integer power | 3 elements, int64 | 227.9 | 112.2 | 2.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,550.0 | 2.03× faster |
| size | 3 elements | 190.9 | 93.7 | 2.04× faster |
| column stack | 1,024 elements | 1,634.6 | 802.1 | 2.04× faster |
| left shift | 3 elements | 225.4 | 110.6 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,649.5 | 1,300.0 | 2.04× faster |
| integer floor divide | 3 elements, int64 | 230.1 | 112.9 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| integer pow | 3 elements, int64 | 228.0 | 111.8 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,300.0 | 4,550.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,589.3 | 1,754.7 | 2.05× faster |
| integer true divide | 1,024 elements, int64 | 1,133.3 | 553.9 | 2.05× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 332.7 | 162.6 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,800.0 | 4,300.0 | 2.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,945.0 | 950.0 | 2.05× faster |
| Output reuse: maximum | 8 × 3, float64 | 407.8 | 198.9 | 2.05× faster |
| concatenate | 3 elements | 373.4 | 182.0 | 2.05× faster |
| Output reuse: copysign | 8 × 3, float64 | 388.0 | 189.0 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.1 | 179.1 | 2.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,100.0 | 5,400.0 | 2.06× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,090.0 | 530.0 | 2.06× faster |
| floor | 1,024 elements | 359.7 | 174.6 | 2.06× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,650.0 | 800.0 | 2.06× faster |
| square | 1,024 elements | 388.8 | 188.4 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,700.0 | 4,700.0 | 2.06× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: less | 512 × 3, float64 | 616.8 | 298.4 | 2.07× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,505.6 | 5,073.8 | 2.07× faster |
| integer divide | 1,024 elements, int64 | 1,142.9 | 551.9 | 2.07× faster |
| Array method: astype | 1,024 elements | 422.0 | 203.7 | 2.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,000.0 | 5,300.0 | 2.08× faster |
| integer operator.add | 3 elements, int64 | 250.6 | 120.7 | 2.08× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 805.8 | 388.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 925.0 | 445.0 | 2.08× faster |
| 3D vector component-wise division | pre-existing rows | 252.2 | 121.2 | 2.08× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| hypot | 3 elements | 229.4 | 110.0 | 2.09× faster |
| 2D vector component-wise division | pre-existing rows | 250.1 | 119.7 | 2.09× faster |
| isscalar | 1,024 elements | 516.5 | 246.8 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| sign | 1,024 elements | 656.1 | 311.9 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,829.8 | 2,770.6 | 2.10× faster |
| Output reuse: greater | 8 × 3, float64 | 398.0 | 189.1 | 2.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 397.9 | 189.0 | 2.11× faster |
| Output reuse: subtract | 8 × 3, float64 | 397.9 | 189.0 | 2.11× faster |
| Output reuse: fmin | 8 × 3, float64 | 397.9 | 189.0 | 2.11× faster |
| Output reuse: less | 8 × 3, float64 | 398.0 | 189.0 | 2.11× faster |
| isscalar | 3 elements | 521.0 | 247.3 | 2.11× faster |
| invert | 3 elements | 192.8 | 91.5 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,850.0 | 4,200.0 | 2.11× faster |
| bitwise or | 3 elements | 229.2 | 108.6 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 899.9 | 2.11× faster |
| atleast 1d | 3 elements | 189.4 | 89.7 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,750.0 | 1,300.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,900.0 | 4,200.0 | 2.12× faster |
| Output reuse: power | 512 × 3, float64 | 8,630.3 | 4,068.9 | 2.12× faster |
| integer operator.multiply | 3 elements, int64 | 253.9 | 119.6 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,599.5 | 4,050.0 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| logical not | 1,024 elements | 628.4 | 295.5 | 2.13× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,500.0 | 2.13× faster |
| integer operator.negative | 1,024 elements, int64 | 377.9 | 177.6 | 2.13× faster |
| ceil | 1,024 elements | 353.6 | 166.0 | 2.13× faster |
| Output reuse: sqrt | 8 × 3, float64 | 318.3 | 149.3 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 750.0 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| logical and | 3 elements | 232.1 | 108.7 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,100.0 | 2.14× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,165.8 | 545.4 | 2.14× faster |
| integer less equal | 3 elements, int64 | 217.4 | 101.6 | 2.14× faster |
| integer maximum | 3 elements, int64 | 229.4 | 107.2 | 2.14× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| integer operator.subtract | 3 elements, int64 | 251.5 | 117.3 | 2.14× faster |
| logical not | 3 elements | 205.1 | 95.3 | 2.15× faster |
| bitwise and | 3 elements | 231.5 | 107.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 649.5 | 2.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,600.0 | 2.16× faster |
| Output reuse: greater equal | 8 × 3, float64 | 407.8 | 189.0 | 2.16× faster |
| tan | 3 elements | 208.6 | 96.4 | 2.16× faster |
| sin | 3 elements | 209.8 | 96.9 | 2.17× faster |
| left shift | 1,024 elements | 480.5 | 221.8 | 2.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 900.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 900.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| integer remainder | 3 elements, int64 | 230.0 | 106.1 | 2.17× faster |
| integer mod | 3 elements, int64 | 229.8 | 106.0 | 2.17× faster |
| minimum | 3 elements | 234.2 | 107.9 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,900.0 | 4,100.0 | 2.17× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 2,671.1 | 2.17× faster |
| Output reuse: equal | 512 × 3, float64 | 626.8 | 288.5 | 2.17× faster |
| cos | 3 elements | 209.0 | 96.1 | 2.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 447.6 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,499.9 | 3,900.0 | 2.18× faster |
| tan | 1,024 elements | 4,160.2 | 1,908.1 | 2.18× faster |
| bitwise not | 3 elements | 206.7 | 94.8 | 2.18× faster |
| integer minimum | 3 elements, int64 | 238.4 | 109.3 | 2.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| nonzero | 3 elements | 369.9 | 169.5 | 2.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.3 | 101.4 | 2.18× faster |
| arccos | 3 elements | 213.6 | 97.8 | 2.18× faster |
| integer less | 3 elements, int64 | 231.1 | 105.7 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,600.0 | 2.19× faster |
| operator.left shift | 1,024 elements | 485.0 | 221.7 | 2.19× faster |
| maximum | 3 elements | 233.7 | 106.5 | 2.19× faster |
| shape | 3 elements | 156.5 | 71.3 | 2.19× faster |
| Output reuse: negative | 8 × 3, float64 | 328.3 | 149.3 | 2.20× faster |
| Output reuse: right shift | 512 × 3, int64 | 701.3 | 318.8 | 2.20× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| integer equal | 3 elements, int64 | 230.6 | 104.8 | 2.20× faster |
| Output reuse: positive | 8 × 3, float64 | 328.3 | 149.2 | 2.20× faster |
| integer negative | 3 elements, int64 | 207.2 | 94.1 | 2.20× faster |
| bitwise invert | 3 elements | 208.6 | 94.7 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,400.0 | 2.20× faster |
| integer positive | 3 elements, int64 | 206.2 | 93.4 | 2.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 1,200.0 | 2.21× faster |
| less | 3 elements | 233.2 | 105.6 | 2.21× faster |
| integer not equal | 3 elements, int64 | 230.1 | 104.1 | 2.21× faster |
| Output reuse: power | 8 × 3, float64 | 517.3 | 233.8 | 2.21× faster |
| integer greater | 3 elements, int64 | 231.5 | 104.3 | 2.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 397.9 | 179.1 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 232.4 | 104.6 | 2.22× faster |
| equal | 3 elements | 229.3 | 103.2 | 2.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 899.9 | 2.22× faster |
| operator.right shift | 1,024 elements | 535.6 | 240.6 | 2.23× faster |
| interp.periodic | 1,024 elements | 21,626.3 | 9,713.2 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,800.0 | 4,850.0 | 2.23× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,924.9 | 1,313.2 | 2.23× faster |
| sign | 3 elements | 207.7 | 93.2 | 2.23× faster |
| Arguments: tobytes order | 512 × 3, float64 | 820.8 | 368.1 | 2.23× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 5,000.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| operator.floordiv | 3 elements | 246.3 | 110.4 | 2.23× faster |
| copy | 3 elements | 308.1 | 138.1 | 2.23× faster |
| greater equal | 3 elements | 233.2 | 104.5 | 2.23× faster |
| greater | 3 elements | 230.6 | 103.3 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,950.0 | 5,350.0 | 2.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 850.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 4,200.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,500.0 | 8,250.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,000.0 | 4,900.0 | 2.24× faster |
| positive | 3 elements | 204.6 | 91.1 | 2.25× faster |
| integer operator.power | 3 elements, int64 | 250.2 | 111.3 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 984.9 | 437.7 | 2.25× faster |
| not equal | 3 elements | 232.1 | 103.1 | 2.25× faster |
| less equal | 3 elements | 233.1 | 103.3 | 2.26× faster |
| arctan | 3 elements | 242.3 | 107.2 | 2.26× faster |
| operator.right shift | 3 elements | 251.8 | 111.3 | 2.26× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,750.0 | 4,300.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,450.0 | 4,599.5 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 815.8 | 358.7 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,700.0 | 4,700.0 | 2.28× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,050.0 | 900.0 | 2.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 999.9 | 437.7 | 2.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 1,400.0 | 2.29× faster |
| bitwise xor | 3 elements | 234.3 | 102.5 | 2.29× faster |
| Arguments: astype dtype | 512 × 3, float64 | 591.9 | 258.7 | 2.29× faster |
| shape | 1,024 elements | 165.5 | 72.3 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 388.0 | 169.2 | 2.29× faster |
| Output reuse: minimum | 8 × 3, float64 | 388.0 | 169.1 | 2.29× faster |
| right shift | 1,024 elements | 533.6 | 232.5 | 2.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 965.0 | 420.0 | 2.30× faster |
| Arguments: transpose axes | 8 × 3, float64 | 457.6 | 199.0 | 2.30× faster |
| integer absolute | 3 elements, int64 | 206.5 | 89.8 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,449.5 | 1,500.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,449.5 | 1,500.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 999.9 | 2.30× faster |
| operator.left shift | 3 elements | 265.4 | 115.2 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 410.7 | 178.2 | 2.30× faster |
| integer abs | 3 elements, int64 | 207.0 | 89.8 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,150.0 | 4,400.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,999.5 | 1,300.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| copysign | 1,024 elements | 690.0 | 298.6 | 2.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 18,950.0 | 8,200.0 | 2.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 437.7 | 189.0 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,050.0 | 2.32× faster |
| operator.xor | 3 elements | 251.5 | 108.5 | 2.32× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,322.1 | 3,153.7 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,350.0 | 2.32× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,034.5 | 875.5 | 2.32× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,366.5 | 4,019.2 | 2.33× faster |
| Output reuse: sin | 8 × 3, float64 | 417.8 | 179.1 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,099.5 | 900.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,099.5 | 900.0 | 2.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,099.5 | 900.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,799.5 | 1,200.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,610.0 | 690.0 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,392.6 | 1,024.7 | 2.33× faster |
| sqrt | 3 elements | 200.9 | 85.9 | 2.34× faster |
| sum method: out | 8 × 4 × 3, float64 | 890.0 | 380.0 | 2.34× faster |
| atleast 2d | 1,024 elements | 381.9 | 163.0 | 2.34× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,770.0 | 755.0 | 2.34× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,300.0 | 2.35× faster |
| integer abs | 1,024 elements, int64 | 413.5 | 176.2 | 2.35× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,144.1 | 487.5 | 2.35× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 4,600.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| result type | 1,024 elements | 156.0 | 66.3 | 2.35× faster |
| integer operator.remainder | 3 elements, int64 | 247.6 | 105.2 | 2.35× faster |
| arccos | 1,024 elements | 4,118.3 | 1,748.1 | 2.36× faster |
| result type | 3 elements | 156.2 | 66.3 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,500.0 | 3,600.0 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: take clip | 8 × 3, float64 | 706.3 | 298.5 | 2.37× faster |
| integer operator.bitwise or | 3 elements, int64 | 258.3 | 109.1 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,250.0 | 950.0 | 2.37× faster |
| integer operator.greater | 3 elements, int64 | 253.1 | 106.8 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,426.7 | 2,706.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 422.8 | 177.9 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,800.0 | 3,700.0 | 2.38× faster |
| Output reuse: add | 8 × 3, float64 | 402.9 | 169.1 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,850.0 | 4,550.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,550.0 | 2.39× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,800.0 | 2.39× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 250.4 | 104.7 | 2.39× faster |
| integer operator.bitwise and | 3 elements, int64 | 260.6 | 108.9 | 2.39× faster |
| round.decimals | 3 elements | 1,481.6 | 618.7 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 408.8 | 170.6 | 2.40× faster |
| integer operator.less | 3 elements, int64 | 251.7 | 105.0 | 2.40× faster |
| diag | 32 elements | 924.3 | 385.4 | 2.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,750.0 | 7,400.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 211.1 | 87.9 | 2.40× faster |
| negative | 3 elements | 207.9 | 86.3 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,600.0 | 4,400.0 | 2.41× faster |
| Output reuse: multiply | 8 × 3, float64 | 407.9 | 169.1 | 2.41× faster |
| integer operator.less equal | 3 elements, int64 | 252.9 | 104.7 | 2.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 600.0 | 2.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.not equal | 3 elements, int64 | 252.4 | 104.4 | 2.42× faster |
| invert | 1,024 elements | 407.1 | 168.2 | 2.42× faster |
| unravel index | 3 elements | 510.5 | 210.9 | 2.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| column stack | 3 elements | 1,127.7 | 465.6 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| Array method: any | 3 elements | 642.1 | 264.7 | 2.43× faster |
| vstack | 1,024 elements | 1,539.9 | 634.6 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,950.0 | 4,100.0 | 2.43× faster |
| integer operator.greater equal | 3 elements, int64 | 252.7 | 104.1 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,400.0 | 2.43× faster |
| bitwise not | 1,024 elements | 422.4 | 173.9 | 2.43× faster |
| divmod | 1,024 elements | 4,662.4 | 1,919.3 | 2.43× faster |
| bitwise invert | 1,024 elements | 422.7 | 173.7 | 2.43× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 751.1 | 308.4 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,500.0 | 3,900.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,550.0 | 3,500.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,199.5 | 900.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,199.5 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Array method: prod | 3 elements | 448.2 | 183.0 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 428.5 | 174.9 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,450.0 | 1,000.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.negative | 3 elements, int64 | 223.9 | 91.2 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 3D vector absolute value | pre-existing rows | 214.9 | 87.3 | 2.46× faster |
| integer operator.invert | 3 elements, int64 | 224.3 | 91.1 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 223.7 | 90.8 | 2.46× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,850.0 | 4,400.0 | 2.47× faster |
| log | 1,024 elements | 3,471.2 | 1,406.8 | 2.47× faster |
| absolute | 3 elements | 215.5 | 87.3 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,950.0 | 1,600.0 | 2.47× faster |
| power | 3 elements | 245.6 | 99.4 | 2.47× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,900.0 | 3,600.0 | 2.47× faster |
| count nonzero | 3 elements | 199.9 | 80.8 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 467.6 | 189.0 | 2.47× faster |
| abs | 3 elements | 215.6 | 87.1 | 2.48× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,250.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,550.0 | 3,850.0 | 2.48× faster |
| pow | 3 elements | 243.8 | 98.2 | 2.48× faster |
| operator.floordiv | 1,024 elements | 1,110.8 | 446.7 | 2.49× faster |
| Array method: max | 3 elements | 337.2 | 135.5 | 2.49× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,561.6 | 1,429.8 | 2.49× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.0 | 750.0 | 2.49× faster |
| arange | 3 elements | 249.9 | 100.1 | 2.50× faster |
| around.decimals | 3 elements | 1,569.3 | 628.1 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 999.9 | 2.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,110.9 | 444.1 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,300.0 | 5,300.0 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| 2D vector unary plus | pre-existing rows | 227.9 | 90.5 | 2.52× faster |
| bool | scalar 1,024 | 185.9 | 73.8 | 2.52× faster |
| floor | 3 elements | 206.7 | 82.0 | 2.52× faster |
| Array method: min | 3 elements | 340.3 | 134.9 | 2.52× faster |
| Arguments: reshape copy | 8 × 3, float64 | 815.8 | 323.3 | 2.52× faster |
| operator.divmod | 1,024 elements | 1,800.2 | 712.5 | 2.53× faster |
| log2 | 1,024 elements | 3,519.1 | 1,388.9 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,299.5 | 1,300.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 1,200.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,282.6 | 2,074.2 | 2.55× faster |
| add | 3 elements | 226.5 | 88.8 | 2.55× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 970.0 | 380.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,300.0 | 900.0 | 2.56× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 899.9 | 2.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 407.8 | 159.2 | 2.56× faster |
| Output reuse: equal | 8 × 3, float64 | 407.9 | 159.2 | 2.56× faster |
| Output reuse: not equal | 8 × 3, float64 | 407.9 | 159.2 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| integer operator.absolute | 3 elements, int64 | 224.4 | 87.5 | 2.56× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 5,300.0 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 231.3 | 90.0 | 2.57× faster |
| bool | scalar 3 | 185.9 | 72.3 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,300.0 | 4,000.0 | 2.58× faster |
| diag | 3 elements | 747.3 | 290.1 | 2.58× faster |
| integer operator.equal | 3 elements, int64 | 263.4 | 102.2 | 2.58× faster |
| Output reuse: log | 512 × 3, float64 | 5,282.6 | 2,049.4 | 2.58× faster |
| ceil | 3 elements | 210.5 | 81.6 | 2.58× faster |
| integer operator.invert | 1,024 elements, int64 | 437.3 | 169.4 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,950.0 | 3,850.0 | 2.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 1,350.0 | 2.59× faster |
| int64 | scalar 1,024 | 186.5 | 71.8 | 2.60× faster |
| unravel index | 1,024 elements | 1,785.2 | 687.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,500.0 | 2.60× faster |
| integer divmod | 1,024 elements, int64 | 1,809.1 | 693.6 | 2.61× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,150.0 | 2.61× faster |
| Arguments: unique equal nan | 512 elements | 5,999.0 | 2,298.1 | 2.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: index range | 512 × 3, float64 | 16,549.3 | 6,327.2 | 2.62× faster |
| arctan2 | 1,024 elements | 7,513.3 | 2,871.8 | 2.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| array equiv | 1,024 elements | 1,249.3 | 476.6 | 2.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,600.0 | 2.62× faster |
| Output reuse: cos | 512 × 3, float64 | 5,511.4 | 2,099.1 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,900.0 | 1,100.0 | 2.64× faster |
| around.decimals | 1,024 elements | 2,037.0 | 772.2 | 2.64× faster |
| cos | 1,024 elements | 4,014.0 | 1,520.5 | 2.64× faster |
| Output reuse: left shift | 512 × 3, int64 | 815.8 | 308.8 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,700.0 | 1,400.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,700.0 | 1,400.0 | 2.64× faster |
| reshape | 3 elements | 502.5 | 189.9 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,000.0 | 4,900.0 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 2,749.5 | 2.66× faster |
| sin out | 512 elements | 1,940.0 | 730.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,900.0 | 4,100.0 | 2.66× faster |
| transpose | 1 × 3 | 307.6 | 115.7 | 2.66× faster |
| diagonal | 1 × 3 | 501.5 | 188.4 | 2.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 1,200.0 | 2.67× faster |
| subtract | 3 elements | 224.8 | 84.3 | 2.67× faster |
| diagonal | 32 × 32 | 501.5 | 187.4 | 2.68× faster |
| full | 1,024 elements | 643.1 | 240.3 | 2.68× faster |
| frombuffer | 3 elements | 204.9 | 76.3 | 2.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,300.0 | 1,600.0 | 2.69× faster |
| multiply | 3 elements | 229.8 | 85.5 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,500.0 | 3,900.0 | 2.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,590.0 | 590.0 | 2.69× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,105.0 | 410.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,150.0 | 2.70× faster |
| int64 | scalar 3 | 194.9 | 72.3 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| searchsorted | 1,024 elements | 8,643.3 | 3,199.0 | 2.70× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,300.0 | 3,800.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D vector negation | pre-existing rows | 233.2 | 85.9 | 2.71× faster |
| round.decimals | 1,024 elements | 2,007.0 | 738.3 | 2.72× faster |
| Output reuse: logical not | 512 × 3, float64 | 974.9 | 358.1 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| trace | 32 × 32 | 705.9 | 258.7 | 2.73× faster |
| 3D vector negation | pre-existing rows | 232.7 | 85.1 | 2.73× faster |
| Output reuse: positive | 512 × 3, float64 | 845.6 | 308.4 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,054.5 | 383.0 | 2.75× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 780.0 | 2.76× faster |
| flip | 1,024 elements | 332.0 | 120.1 | 2.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,074.5 | 388.0 | 2.77× faster |
| sin | 1,024 elements | 3,776.7 | 1,362.1 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| hypot | 1,024 elements | 4,139.0 | 1,482.4 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| reshape | 1,024 elements | 520.0 | 186.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,750.0 | 2.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,800.0 | 6,000.0 | 2.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,000.0 | 2.80× faster |
| sinh | 1,024 elements | 6,041.6 | 2,157.1 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| trace | 1 × 3 | 704.9 | 250.8 | 2.81× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 800.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| sort | 3 elements, non-monotonic | 549.9 | 194.4 | 2.83× faster |
| array equal | 1,024 elements | 1,054.9 | 372.4 | 2.83× faster |
| normalize | 1,024 elements | 1,655.3 | 584.3 | 2.83× faster |
| vstack | 3 elements | 1,223.4 | 431.7 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,250.0 | 2,200.0 | 2.84× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,686.1 | 945.1 | 2.84× faster |
| Output reuse: left shift | 8 × 3, int64 | 452.7 | 159.2 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,349.5 | 2.85× faster |
| Arguments: interp period | 512 elements | 8,938.7 | 3,128.9 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,230.0 | 780.0 | 2.86× faster |
| integer power | 1,024 elements, int64 | 1,254.8 | 438.0 | 2.86× faster |
| array equiv | 3 elements | 1,058.4 | 368.9 | 2.87× faster |
| Output reuse: argmax | 8 × 3, float64 | 686.4 | 238.8 | 2.87× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 457.6 | 159.2 | 2.87× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 457.6 | 159.2 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: right shift | 8 × 3, int64 | 457.7 | 159.2 | 2.88× faster |
| array equal | 3 elements | 775.7 | 269.7 | 2.88× faster |
| integer pow | 1,024 elements, int64 | 1,270.0 | 441.4 | 2.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,250.0 | 2.88× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,576.9 | 547.2 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,400.0 | 2.89× faster |
| Array method: any | 1,024 elements | 781.7 | 270.7 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 1,100.0 | 2.91× faster |
| eye | 32 × 32 | 926.3 | 318.1 | 2.91× faster |
| arange | 1,024 elements | 533.2 | 183.1 | 2.91× faster |
| Output reuse: argmin | 8 × 3, float64 | 696.4 | 238.8 | 2.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 3D vector addition | pre-existing rows | 253.3 | 86.8 | 2.92× faster |
| 2D vector addition | pre-existing rows | 253.6 | 86.8 | 2.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| flip | 3 elements | 350.0 | 119.6 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,350.0 | 800.0 | 2.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 1,000.0 | 2.95× faster |
| Output reuse: clip | 8 × 3, float64 | 1,233.6 | 417.8 | 2.95× faster |
| Output reuse: sum | 512 × 3, float64 | 4,730.5 | 1,601.7 | 2.95× faster |
| integer operator.power | 1,024 elements, int64 | 1,284.2 | 434.6 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,150.0 | 2.96× faster |
| atleast 2d | 3 elements | 416.3 | 140.6 | 2.96× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,532.1 | 517.3 | 2.96× faster |
| full like | 1,024 elements | 787.7 | 264.7 | 2.98× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,835.6 | 616.8 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,250.0 | 2,100.0 | 2.98× faster |
| random.randint | 1,024 elements | 8,258.2 | 2,770.3 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,450.0 | 4,500.0 | 2.99× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 537.2 | 179.1 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,949.5 | 1,650.0 | 3.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 537.3 | 179.1 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| intp | scalar 3 | 215.4 | 71.8 | 3.00× faster |
| fliplr | 3 elements | 274.2 | 91.2 | 3.01× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,850.0 | 3,600.0 | 3.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,960.0 | 650.0 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,550.0 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 2,500.0 | 3.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 368.6 | 122.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,300.0 | 4,400.0 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,350.0 | 2,100.0 | 3.02× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,049.4 | 676.5 | 3.03× faster |
| outer | 1,024 elements | 6,231.5 | 2,055.9 | 3.03× faster |
| eye | 2 × 2 | 720.9 | 237.8 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,349.5 | 4,400.0 | 3.03× faster |
| frombuffer.offset | 3 elements | 390.3 | 128.6 | 3.03× faster |
| where(condition): 2d | 512 × 2 | 4,129.9 | 1,360.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,950.0 | 1,300.0 | 3.04× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,150.0 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,100.0 | 4,300.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,050.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,050.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,820.6 | 596.9 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| divmod | 3 elements | 509.2 | 166.8 | 3.05× faster |
| logical xor | 1,024 elements | 819.4 | 267.8 | 3.06× faster |
| Array method: sum | 1,024 elements | 500.4 | 163.2 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| Arguments: std correction | 512 × 3, float64 | 14,485.0 | 4,705.6 | 3.08× faster |
| fliplr | 1,024 elements | 276.2 | 89.7 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,500.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,700.0 | 1,200.0 | 3.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,080.0 | 350.0 | 3.09× faster |
| 2D vector subtraction | pre-existing rows | 253.7 | 82.2 | 3.09× faster |
| 2D vector component-wise multiplication | pre-existing rows | 255.0 | 82.6 | 3.09× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,524.8 | 4,700.7 | 3.09× faster |
| 3D vector component-wise multiplication | pre-existing rows | 255.3 | 82.6 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 3D vector subtraction | pre-existing rows | 255.3 | 82.5 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| ones | 1,024 elements | 718.2 | 230.5 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,000.0 | 4,150.0 | 3.13× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,100.0 | 3.14× faster |
| in-place mod | 1,024 elements | 2,188.0 | 697.0 | 3.14× faster |
| argmax | 1,024 elements | 1,016.5 | 323.5 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 1,050.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 699.9 | 3.14× faster |
| intp | scalar 1,024 | 216.4 | 68.8 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| positive | 1,024 elements | 555.4 | 176.0 | 3.16× faster |
| Output reuse: round | 512 × 3, float64 | 975.0 | 308.4 | 3.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 720.0 | 3.17× faster |
| transpose | 16 × 64 | 311.6 | 98.2 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 1,400.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 950.1 | 298.5 | 3.18× faster |
| stack | 1,024 elements | 1,715.5 | 538.2 | 3.19× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,238.6 | 387.9 | 3.19× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,939.6 | 1,233.7 | 3.19× faster |
| Output reuse: sin | 512 × 3, float64 | 5,849.7 | 1,830.5 | 3.20× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,729.6 | 3,044.2 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,200.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 3,800.0 | 3.24× faster |
| broadcast arrays | 3 elements | 895.8 | 275.7 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,594.5 | 4,476.9 | 3.26× faster |
| all | 1,024 elements | 1,209.4 | 370.3 | 3.27× faster |
| nanmax | 1,024 elements, finite/NaN | 1,704.9 | 521.5 | 3.27× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,700.0 | 520.0 | 3.27× faster |
| Array method: sum | 3 elements | 331.7 | 101.4 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| identity | 32 × 32 | 1,301.1 | 397.3 | 3.27× faster |
| Arguments: index tuple | 8 × 3, float64 | 915.3 | 278.6 | 3.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 16,718.9 | 5,084.5 | 3.29× faster |
| diff | 1,024 elements | 1,588.8 | 483.1 | 3.29× faster |
| rollaxis | 16 × 64 | 430.2 | 130.6 | 3.29× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,114.3 | 338.2 | 3.29× faster |
| matmul | 3 elements | 424.8 | 128.9 | 3.30× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,192.0 | 361.6 | 3.30× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,084.4 | 328.3 | 3.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 756.1 | 228.9 | 3.30× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,023.8 | 1,820.6 | 3.31× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,600.0 | 3.31× faster |
| nanmin | 1,024 elements, finite/NaN | 1,741.8 | 523.4 | 3.33× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,555.9 | 2,268.2 | 3.33× faster |
| linspace: dtype=float64 | 512 samples | 2,864.9 | 860.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,200.0 | 3.33× faster |
| Arguments: searchsorted right | 512 elements | 815.7 | 243.7 | 3.35× faster |
| Array method: prod | 1,024 elements | 1,418.8 | 423.7 | 3.35× faster |
| cumprod | 1,024 elements | 3,684.2 | 1,098.0 | 3.36× faster |
| Array protocol: iter | 3 int64 elements | 444.9 | 132.3 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 540.0 | 3.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,050.0 | 1,200.0 | 3.38× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,335.0 | 395.0 | 3.38× faster |
| Arguments: take wrap | 8 × 3, float64 | 840.6 | 248.7 | 3.38× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 706.4 | 208.9 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,560.0 | 460.0 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: fromiter count | 512 Python integers | 6,939.0 | 2,039.4 | 3.40× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,014.6 | 592.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 4,800.0 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: std | 512 × 3, float64 | 14,345.7 | 4,153.6 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| integer remainder | 1,024 elements, int64 | 1,504.1 | 435.1 | 3.46× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 519.9 | 3.46× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,069.3 | 596.9 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 1,700.0 | 3.47× faster |
| Arguments: searchsorted right | 8 elements | 656.6 | 189.0 | 3.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,299.5 | 4,400.0 | 3.48× faster |
| integer mod | 1,024 elements, int64 | 1,512.1 | 433.7 | 3.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,999.5 | 2,000.0 | 3.50× faster |
| Output reuse: stack | 8 × 3, float64 | 1,636.5 | 467.6 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,600.0 | 3.50× faster |
| isneginf | 1,024 elements | 1,080.3 | 307.1 | 3.52× faster |
| ix  | 1,024 elements | 1,561.9 | 441.3 | 3.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 7,364.6 | 2,075.8 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| Arguments: index range | 8 × 3, float64 | 1,382.8 | 388.0 | 3.56× faster |
| matmul | 1,024 elements | 752.4 | 210.9 | 3.57× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,550.7 | 434.4 | 3.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| mod | 1,024 elements | 4,249.4 | 1,189.8 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 483.7 | 134.9 | 3.59× faster |
| frombuffer.offset | 1,024 elements | 407.8 | 113.7 | 3.59× faster |
| ones like | 1,024 elements | 880.4 | 245.3 | 3.59× faster |
| remainder | 1,024 elements | 4,239.3 | 1,181.0 | 3.59× faster |
| moveaxis | 16 × 64 | 1,940.2 | 540.4 | 3.59× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| broadcast arrays | 1,024 elements | 914.3 | 254.2 | 3.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| log10 | 1,024 elements | 5,159.7 | 1,432.2 | 3.60× faster |
| stack | 3 elements | 1,230.5 | 341.4 | 3.60× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 477.9 | 132.5 | 3.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,150.0 | 1,150.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| linalg.norm | 1,024 elements | 1,046.9 | 289.9 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 484.3 | 133.8 | 3.62× faster |
| where | 3 elements | 455.2 | 125.6 | 3.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,350.0 | 1,200.0 | 3.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,442.5 | 397.9 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 484.4 | 133.6 | 3.63× faster |
| 3D vector addition | indexed row, tuple as right operand | 489.4 | 134.7 | 3.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,000.0 | 3,300.0 | 3.64× faster |
| Output reuse: var | 512 × 3, float64 | 13,833.3 | 3,800.3 | 3.64× faster |
| 3D vector addition | indexed row, tuple as left operand | 492.4 | 135.1 | 3.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,000.0 | 3.65× faster |
| integer operator.matmul | 3 elements, int64 | 430.5 | 117.9 | 3.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,750.0 | 1,300.0 | 3.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,854.7 | 1,601.7 | 3.66× faster |
| full | 3 elements | 419.8 | 114.7 | 3.66× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 503.4 | 137.5 | 3.66× faster |
| diff | 3 elements | 1,353.5 | 369.4 | 3.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,616.0 | 1,532.1 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,835.0 | 500.0 | 3.67× faster |
| flatnonzero | 3 elements | 726.3 | 197.9 | 3.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 494.0 | 134.4 | 3.68× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 493.6 | 134.1 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,510.0 | 410.0 | 3.68× faster |
| ix  | 3 elements | 1,541.4 | 418.4 | 3.68× faster |
| fromiter | 1,024 elements | 13,153.4 | 3,568.4 | 3.69× faster |
| take | 3 elements | 672.5 | 182.0 | 3.70× faster |
| moveaxis | 1 × 3 | 2,022.0 | 544.9 | 3.71× faster |
| flatnonzero | 1,024 elements | 2,421.3 | 652.1 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 502.4 | 135.3 | 3.71× faster |
| squared distance | 1,024 elements | 1,155.3 | 311.1 | 3.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 1,950.0 | 3.72× faster |
| broadcast shapes | 1,024 elements | 871.4 | 234.3 | 3.72× faster |
| nonzero | 1,024 elements | 2,071.8 | 556.3 | 3.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| ravel multi index | 3 elements | 599.2 | 160.5 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 485.0 | 129.9 | 3.73× faster |
| Output reuse: radians | 512 × 3, float64 | 1,711.1 | 457.6 | 3.74× faster |
| deg2rad | 1,024 elements | 1,012.3 | 270.2 | 3.75× faster |
| radians | 1,024 elements | 1,021.4 | 272.5 | 3.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 509.3 | 135.4 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 504.5 | 134.1 | 3.76× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 220.0 | 3.77× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,999.5 | 2,650.0 | 3.77× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.5 | 134.7 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D vector addition | indexed row, tuple as right operand | 507.6 | 133.9 | 3.79× faster |
| Arguments: var correction | 512 × 3, float64 | 14,007.4 | 3,681.0 | 3.81× faster |
| vecdot | 3 elements | 360.9 | 94.7 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 506.9 | 132.6 | 3.82× faster |
| rad2deg | 1,024 elements | 1,008.9 | 263.7 | 3.83× faster |
| Array protocol: iter | 1,024 int64 elements | 20,545.9 | 5,368.1 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,200.0 | 3.83× faster |
| isposinf | 1,024 elements | 1,339.5 | 348.0 | 3.85× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,193.9 | 308.4 | 3.87× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 399.6 | 103.1 | 3.88× faster |
| random.rand | 3 elements | 433.0 | 111.7 | 3.88× faster |
| where | 1,024 elements | 1,029.8 | 265.6 | 3.88× faster |
| degrees | 1,024 elements | 1,017.8 | 262.5 | 3.88× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,082.1 | 3,631.2 | 3.88× faster |
| integer true divide | 3 elements, int64 | 496.5 | 128.0 | 3.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,988.8 | 1,800.7 | 3.88× faster |
| integer divide | 3 elements, int64 | 495.5 | 127.6 | 3.88× faster |
| rollaxis | 1 × 3 | 507.5 | 130.6 | 3.89× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,550.0 | 2,200.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,100.0 | 1,050.0 | 3.90× faster |
| 2D vector subtraction | existing row, tuple as left operand | 409.3 | 104.7 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,150.0 | 3,100.0 | 3.92× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,014.7 | 258.7 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,530.0 | 390.0 | 3.92× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 405.5 | 103.3 | 3.93× faster |
| 2D vector addition | existing row, tuple as left operand | 407.0 | 103.6 | 3.93× faster |
| 2D vector addition | existing row, tuple as right operand | 408.9 | 104.0 | 3.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,949.5 | 750.0 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 1,500.0 | 3.93× faster |
| linspace: dtype=int64 | 512 samples | 3,560.0 | 905.0 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 409.7 | 104.1 | 3.94× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 550.0 | 3.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 410.2 | 103.9 | 3.95× faster |
| Arguments: ones like shape | 8 × 3, float64 | 865.5 | 218.9 | 3.95× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,009.0 | 1,263.5 | 3.96× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,825.0 | 460.0 | 3.97× faster |
| 2D vector subtraction | existing row, tuple as right operand | 413.2 | 104.0 | 3.97× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,024.0 | 1,263.4 | 3.98× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 415.6 | 103.4 | 4.02× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 880.4 | 218.9 | 4.02× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.7 | 447.7 | 4.02× faster |
| broadcast to | 1,024 elements | 1,545.4 | 383.9 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 425.3 | 105.1 | 4.05× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 422.3 | 104.0 | 4.06× faster |
| identity | 2 × 2 | 1,065.8 | 262.2 | 4.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,100.0 | 1,500.0 | 4.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,755.3 | 1,163.9 | 4.09× faster |
| 3D vector addition | existing row, tuple as right operand | 428.5 | 104.8 | 4.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| zeros like: dtype=float | 8 elements | 820.0 | 200.0 | 4.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 424.2 | 103.2 | 4.11× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,480.0 | 360.0 | 4.11× faster |
| 3D vector addition | existing row, tuple as left operand | 428.8 | 104.3 | 4.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 430.2 | 104.3 | 4.12× faster |
| Array method: all | 3 elements | 578.5 | 140.2 | 4.13× faster |
| integer operator.true divide | 3 elements, int64 | 496.9 | 120.2 | 4.13× faster |
| 3D vector subtraction | existing row, tuple as right operand | 431.2 | 103.9 | 4.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,701.2 | 407.9 | 4.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,721.9 | 4,956.4 | 4.18× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,124.2 | 268.6 | 4.19× faster |
| broadcast shapes | 3 elements | 864.9 | 206.4 | 4.19× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 490.0 | 4.20× faster |
| zeros like: dtype=int | 8 elements | 715.0 | 170.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| linspace: dtype=bool | 512 samples | 3,510.0 | 830.0 | 4.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 850.0 | 4.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,750.0 | 2,300.0 | 4.24× faster |
| expand dims | 3 elements | 1,156.6 | 271.7 | 4.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,300.0 | 4.26× faster |
| unique: return index | 512 elements | 7,355.0 | 1,725.0 | 4.26× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,476.1 | 1,979.7 | 4.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,924.6 | 915.3 | 4.29× faster |
| zeros like: dtype=int | 512 elements | 860.0 | 200.0 | 4.30× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,669.9 | 6,650.0 | 4.31× faster |
| array split | 1,024 elements | 4,202.5 | 973.6 | 4.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,990.0 | 460.0 | 4.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 900.0 | 4.33× faster |
| expand dims | 1,024 elements | 1,157.1 | 266.7 | 4.34× faster |
| operator.matmul | 3 elements | 369.9 | 85.2 | 4.34× faster |
| linspace: retstep=True | 512 samples | 3,095.0 | 710.0 | 4.36× faster |
| cumsum | 1,024 elements | 3,764.8 | 862.9 | 4.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| dot | 1,024 elements | 677.8 | 155.3 | 4.36× faster |
| ptp | 1,024 elements | 1,455.7 | 333.5 | 4.36× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 2,300.0 | 4.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,765.3 | 1,084.3 | 4.39× faster |
| meshgrid | two 3-element vectors | 6,702.1 | 1,522.5 | 4.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,535.0 | 575.0 | 4.41× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,340.7 | 3,248.1 | 4.42× faster |
| repeat | 1,024 elements | 1,740.8 | 393.3 | 4.43× faster |
| array split | 3 elements | 3,637.7 | 819.6 | 4.44× faster |
| Output reuse: logical or | 8 × 3, float64 | 885.4 | 199.0 | 4.45× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,369.9 | 6,354.9 | 4.46× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,288.4 | 288.5 | 4.47× faster |
| Output reuse: round | 8 × 3, float64 | 666.5 | 149.2 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 318.4 | 71.0 | 4.48× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,570.0 | 350.0 | 4.49× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 1,850.0 | 4.49× faster |
| repeat | 3 elements | 622.2 | 138.6 | 4.49× faster |
| hstack | 1,024 elements | 1,399.8 | 311.6 | 4.49× faster |
| interp | 1,024 elements | 3,127.7 | 695.9 | 4.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,049.5 | 900.0 | 4.50× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,720.0 | 380.0 | 4.53× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,000.0 | 2,200.0 | 4.55× faster |
| Output reuse: take | 512 × 3, float64 | 2,039.5 | 448.4 | 4.55× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.6 | 398.0 | 4.55× faster |
| interp.unordered | 3 elements | 472.1 | 103.7 | 4.55× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 180.0 | 4.56× faster |
| distance | 1,024 elements | 1,579.5 | 344.0 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,400.0 | 2,700.0 | 4.59× faster |
| round | 1,024 elements | 811.2 | 176.6 | 4.59× faster |
| full like | 3 elements | 579.8 | 126.1 | 4.60× faster |
| vecdot | 1,024 elements | 718.4 | 156.0 | 4.61× faster |
| Array method: mean | 1,024 elements | 1,502.5 | 326.0 | 4.61× faster |
| split | 1,024 elements | 4,695.1 | 1,015.5 | 4.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,387.8 | 298.5 | 4.65× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 930.0 | 200.0 | 4.65× faster |
| Output reuse: amax | 512 × 3, float64 | 8,053.2 | 1,731.1 | 4.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| clip | 1,024 elements | 1,606.1 | 343.6 | 4.67× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.5 | 1,004.8 | 4.70× faster |
| split | 3 elements | 4,134.2 | 877.9 | 4.71× faster |
| dot | 3 elements | 327.1 | 69.3 | 4.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,150.0 | 1,300.0 | 4.73× faster |
| 3D vector dot product | pre-existing rows | 332.7 | 70.3 | 4.73× faster |
| bincount | 1,024 elements | 1,210.4 | 254.7 | 4.75× faster |
| inner | 3 elements | 436.7 | 91.7 | 4.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| operator.matmul | 1,024 elements | 739.3 | 155.0 | 4.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| broadcast to | 3 elements | 1,589.8 | 331.0 | 4.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,250.0 | 1,300.0 | 4.81× faster |
| array | 1,024 elements | 17,432.6 | 3,623.8 | 4.81× faster |
| Output reuse: logical xor | 8 × 3, float64 | 865.5 | 179.1 | 4.83× faster |
| prod | 1,024 elements | 1,878.4 | 388.3 | 4.84× faster |
| linspace: endpoint=False | 512 samples | 2,710.0 | 560.0 | 4.84× faster |
| Output reuse: take | 8 × 3, float64 | 989.9 | 203.9 | 4.85× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,825.2 | 786.0 | 4.87× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,372.4 | 885.4 | 4.94× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,586.4 | 726.2 | 4.94× faster |
| Output reuse: logical and | 8 × 3, float64 | 885.4 | 179.1 | 4.94× faster |
| around | 1,024 elements | 890.4 | 179.5 | 4.96× faster |
| Output reuse: all | 8 × 3, float64 | 1,139.0 | 228.8 | 4.98× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,014.9 | 5,225.0 | 4.98× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,144.9 | 430.0 | 4.99× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,646.5 | 328.3 | 5.02× faster |
| argwhere | 1,024 elements | 3,143.6 | 626.4 | 5.02× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,705.6 | 935.1 | 5.03× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,561.9 | 308.4 | 5.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| Output reuse: prod | 512 × 3, float64 | 4,307.7 | 845.6 | 5.09× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,095.0 | 410.0 | 5.11× faster |
| 2D vector dot product | pre-existing rows | 354.6 | 69.3 | 5.12× faster |
| Output reuse: isneginf | 8 × 3, float64 | 766.0 | 149.2 | 5.13× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,124.2 | 218.8 | 5.14× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,689.9 | 5,189.9 | 5.14× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,900.0 | 2,300.0 | 5.17× faster |
| 3D vector squared length | pre-existing rows | 367.4 | 71.0 | 5.17× faster |
| inner | 1,024 elements | 806.1 | 155.0 | 5.20× faster |
| vector norm: ord=1, axis=0 | 8 elements | 940.0 | 180.0 | 5.22× faster |
| Array method: mean | 3 elements | 1,358.0 | 259.7 | 5.23× faster |
| zeros like: dtype=float | 512 elements | 1,000.0 | 190.0 | 5.26× faster |
| Output reuse: sum | 8 × 3, float64 | 1,154.0 | 218.9 | 5.27× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,576.9 | 298.5 | 5.28× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,790.7 | 338.2 | 5.29× faster |
| Arguments: unique options | 512 elements | 14,400.4 | 2,710.9 | 5.31× faster |
| Output reuse: stack | 512 × 3, float64 | 4,745.4 | 891.8 | 5.32× faster |
| std | 1,024 elements | 5,601.9 | 1,051.4 | 5.33× faster |
| amax | 1,024 elements | 966.6 | 179.7 | 5.38× faster |
| Output reuse: prod | 8 × 3, float64 | 1,124.2 | 208.9 | 5.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,300.0 | 5.38× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,203.0 | 965.0 | 5.39× faster |
| amin | 1,024 elements | 966.9 | 179.1 | 5.40× faster |
| squared length | 3 elements | 363.3 | 66.8 | 5.44× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,200.0 | 5.45× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,195.0 | 400.0 | 5.49× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,364.9 | 430.0 | 5.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| Output reuse: isposinf | 8 × 3, float64 | 935.1 | 169.2 | 5.53× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,626.6 | 293.5 | 5.54× faster |
| Output reuse: amax | 8 × 3, float64 | 1,213.7 | 218.9 | 5.54× faster |
| interp | 3 elements | 566.3 | 101.2 | 5.60× faster |
| squared length | 1,024 elements | 811.0 | 144.9 | 5.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,100.0 | 5.64× faster |
| Output reuse: any | 8 × 3, float64 | 1,154.1 | 203.9 | 5.66× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,085.0 | 540.0 | 5.71× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,537.0 | 268.6 | 5.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,100.0 | 5.73× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,515.9 | 1,482.3 | 5.75× faster |
| determinant | 32 × 32 | 5,656.4 | 981.0 | 5.77× faster |
| 2D vector squared length | pre-existing rows | 387.8 | 67.2 | 5.77× faster |
| linalg.det | 32 × 32 | 5,701.7 | 987.5 | 5.77× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,130.0 | 195.0 | 5.79× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,770.6 | 477.5 | 5.80× faster |
| Arguments: index memoryview | 8 × 3, float64 | 925.2 | 159.2 | 5.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,755.3 | 817.0 | 5.82× faster |
| Output reuse: amin | 8 × 3, float64 | 1,228.7 | 209.0 | 5.88× faster |
| argmin | 3 elements | 739.3 | 123.6 | 5.98× faster |
| diagflat | 32 elements | 2,485.6 | 415.3 | 5.99× faster |
| Array protocol: contains | 1,024 int64 elements | 1,095.5 | 180.3 | 6.08× faster |
| hstack | 3 elements | 855.2 | 140.4 | 6.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,369.9 | 2,520.0 | 6.10× faster |
| outer | 3 elements | 1,054.4 | 172.5 | 6.11× faster |
| argmax | 3 elements | 746.3 | 121.6 | 6.14× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,099.3 | 179.1 | 6.14× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,611.3 | 586.9 | 6.15× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,400.0 | 390.0 | 6.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,700.0 | 1,900.0 | 6.16× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,695.4 | 1,084.4 | 6.17× faster |
| zeros like | 1,024 elements | 853.1 | 137.8 | 6.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,900.0 | 950.0 | 6.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| ones | 3 elements | 514.1 | 82.6 | 6.22× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,490.0 | 400.0 | 6.22× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,600.0 | 1,700.0 | 6.24× faster |
| argmin | 1,024 elements | 1,016.5 | 162.0 | 6.27× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,385.0 | 380.0 | 6.28× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,103.2 | 1,124.2 | 6.32× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,581.6 | 407.9 | 6.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 900.0 | 6.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,200.0 | 6.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,144.9 | 1,440.0 | 6.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,100.0 | 6.36× faster |
| tile | 1,024 elements | 2,111.2 | 331.0 | 6.38× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,621.7 | 253.7 | 6.39× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,027.2 | 2,347.8 | 6.40× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,640.0 | 410.0 | 6.44× faster |
| isclose | 1,024 elements | 9,690.7 | 1,504.0 | 6.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,165.0 | 180.0 | 6.47× faster |
| unique: return index | 8 elements | 2,430.0 | 375.0 | 6.48× faster |
| diagflat | 3 elements | 2,151.1 | 331.5 | 6.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| ones like | 3 elements | 669.0 | 102.2 | 6.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 900.0 | 6.56× faster |
| Output reuse: amin | 512 × 3, float64 | 8,048.3 | 1,223.7 | 6.58× faster |
| ravel multi index | 1,024 elements | 3,622.7 | 550.4 | 6.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,750.0 | 1,480.0 | 6.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,440.0 | 1,430.0 | 6.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 440.0 | 6.61× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,600.0 | 1,600.0 | 6.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,100.0 | 6.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 900.0 | 6.67× faster |
| argsort | 3 elements, non-monotonic | 762.7 | 113.7 | 6.71× faster |
| random.uniform | 3 elements | 1,041.5 | 153.1 | 6.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,850.0 | 1,000.0 | 6.85× faster |
| cumsum | 3 elements | 951.7 | 138.1 | 6.89× faster |
| any | 3 elements | 1,151.1 | 167.0 | 6.89× faster |
| sum | 1,024 elements | 1,107.5 | 159.4 | 6.95× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 800.0 | 7.00× faster |
| searchsorted | 3 elements | 583.8 | 83.3 | 7.01× faster |
| around | 3 elements | 713.4 | 101.7 | 7.01× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,542.0 | 218.9 | 7.04× faster |
| linspace: dtype=float64 | 8 samples | 2,615.0 | 370.0 | 7.07× faster |
| linspace: retstep=True | 8 samples | 2,345.0 | 330.0 | 7.11× faster |
| round | 3 elements | 635.5 | 89.3 | 7.12× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 800.0 | 7.12× faster |
| linspace | 1,024 elements | 2,891.2 | 400.4 | 7.22× faster |
| linspace: endpoint=False | 8 samples | 2,170.0 | 300.0 | 7.23× faster |
| ptp | 3 elements | 1,269.7 | 174.5 | 7.28× faster |
| isneginf | 3 elements | 796.1 | 106.7 | 7.46× faster |
| zeros like | 3 elements | 644.2 | 85.1 | 7.57× faster |
| squeeze | 1 × 3 | 507.0 | 66.3 | 7.65× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,676.3 | 218.9 | 7.66× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,150.0 | 800.0 | 7.69× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,719.9 | 3,470.0 | 7.70× faster |
| allclose | 1,024 elements | 10,842.8 | 1,403.8 | 7.72× faster |
| linspace: dtype=int64 | 8 samples | 3,300.0 | 420.0 | 7.86× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,300.0 | 800.0 | 7.88× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,651.5 | 208.9 | 7.91× faster |
| linspace: dtype=bool | 8 samples | 3,070.0 | 380.0 | 8.08× faster |
| nansum | 1,024 elements, finite/NaN | 4,016.1 | 492.0 | 8.16× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,721.0 | 209.0 | 8.23× faster |
| 3D vector squared distance | pre-existing rows | 582.2 | 70.5 | 8.26× faster |
| squared distance | 3 elements | 576.7 | 69.7 | 8.27× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,407.7 | 169.1 | 8.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,304.9 | 2,910.0 | 8.35× faster |
| 2D vector squared distance | pre-existing rows | 585.1 | 70.0 | 8.36× faster |
| interp.periodic | 3 elements | 5,110.3 | 610.7 | 8.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,919.9 | 1,540.0 | 8.39× faster |
| Arguments: interp period | 8 elements | 5,456.7 | 646.6 | 8.44× faster |
| amax | 3 elements | 854.0 | 101.1 | 8.45× faster |
| amin | 3 elements | 849.6 | 100.5 | 8.45× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,440.0 | 170.0 | 8.47× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,035.0 | 240.0 | 8.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,199.9 | 2,970.0 | 8.48× faster |
| cumprod | 3 elements | 889.9 | 104.7 | 8.50× faster |
| prod | 3 elements | 918.3 | 107.2 | 8.57× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,424.9 | 2,950.0 | 8.62× faster |
| mean | 1,024 elements | 1,783.2 | 204.4 | 8.72× faster |
| any | 1,024 elements | 1,250.3 | 142.6 | 8.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,939.9 | 2,930.0 | 8.85× faster |
| sum | 3 elements | 905.8 | 102.2 | 8.86× faster |
| indices | 2 × 2 | 1,575.8 | 177.5 | 8.88× faster |
| roll | 1,024 elements | 4,138.7 | 465.1 | 8.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,524.9 | 2,975.0 | 8.92× faster |
| interp.unordered | 1,024 elements | 40,311.8 | 4,520.1 | 8.92× faster |
| 3D vector length (norm) | pre-existing rows | 717.2 | 79.8 | 8.99× faster |
| clip | 3 elements | 1,227.6 | 136.0 | 9.03× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,994.9 | 2,960.0 | 9.12× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,280.0 | 250.0 | 9.12× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,139.9 | 2,970.0 | 9.14× faster |
| Output reuse: mean | 8 × 3, float64 | 2,019.5 | 218.9 | 9.23× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,709.4 | 1,801.7 | 9.27× faster |
| fabs | 1,024 elements | 1,848.5 | 198.4 | 9.32× faster |
| linalg.norm | 3 elements | 701.0 | 75.2 | 9.32× faster |
| Output reuse: any | 512 × 3, float64 | 4,765.3 | 502.3 | 9.49× faster |
| cross | 1,024 × 3 | 15,135.4 | 1,576.2 | 9.60× faster |
| 2D vector length (norm) | pre-existing rows | 716.6 | 74.3 | 9.64× faster |
| isposinf | 3 elements | 1,028.9 | 106.2 | 9.69× faster |
| 3D vector distance | pre-existing rows | 985.9 | 99.7 | 9.89× faster |
| all | 3 elements | 1,049.1 | 105.5 | 9.94× faster |
| 2D vector distance | pre-existing rows | 996.4 | 99.8 | 9.98× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,093.9 | 308.4 | 10.03× faster |
| distance | 3 elements | 988.4 | 98.3 | 10.05× faster |
| mean | 3 elements | 1,578.8 | 155.5 | 10.15× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,835.0 | 180.0 | 10.19× faster |
| Output reuse: all | 512 × 3, float64 | 4,611.1 | 427.8 | 10.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,595.0 | 700.0 | 10.85× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,014.4 | 1,460.2 | 10.97× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,407.5 | 218.8 | 11.00× faster |
| random.randint | 3 elements | 2,527.4 | 224.0 | 11.28× faster |
| Output reuse: var | 8 × 3, float64 | 4,526.5 | 397.9 | 11.38× faster |
| nansum | 3 elements, finite/NaN | 2,237.9 | 190.4 | 11.75× faster |
| Output reuse: std | 8 × 3, float64 | 4,745.4 | 402.9 | 11.78× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,760.4 | 398.0 | 11.96× faster |
| normalize | 3 elements | 1,080.8 | 89.5 | 12.08× faster |
| linalg.det | 3 × 3 | 1,451.9 | 116.1 | 12.51× faster |
| determinant | 3 × 3 | 1,375.5 | 109.6 | 12.55× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,729.9 | 2,180.0 | 12.72× faster |
| 3D vector normalization | pre-existing rows | 1,134.2 | 88.6 | 12.80× faster |
| 2D vector normalization | pre-existing rows | 1,137.1 | 88.8 | 12.81× faster |
| unique: return counts | 8 elements | 4,380.0 | 340.0 | 12.88× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,050.0 | 935.0 | 12.89× faster |
| linspace | 3 elements | 2,231.9 | 173.0 | 12.90× faster |
| tile | 3 elements | 1,837.0 | 141.1 | 13.02× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,685.0 | 590.0 | 13.03× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,514.9 | 2,120.0 | 13.45× faster |
| roll | 3 elements | 3,903.9 | 290.1 | 13.46× faster |
| Arguments: unique equal nan | 8 elements | 4,521.6 | 328.3 | 13.77× faster |
| argwhere | 3 elements | 1,437.9 | 104.1 | 13.81× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,214.8 | 2,180.0 | 13.86× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,940.0 | 495.0 | 14.02× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,169.9 | 2,140.0 | 14.10× faster |
| nanmin | 3 elements, finite/NaN | 1,596.3 | 110.7 | 14.42× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,579.8 | 1,885.0 | 14.63× faster |
| Arguments: std correction | 8 × 3, float64 | 4,844.9 | 328.3 | 14.76× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,934.9 | 1,820.0 | 14.80× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,829.9 | 1,810.0 | 14.82× faster |
| Array protocol: contains | 3 int64 elements | 937.5 | 62.0 | 15.12× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,634.9 | 1,790.0 | 15.44× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,516.0 | 467.6 | 16.07× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,451.7 | 338.3 | 16.11× faster |
| Arguments: var correction | 8 × 3, float64 | 5,302.6 | 328.3 | 16.15× faster |
| nanmax | 3 elements, finite/NaN | 1,590.8 | 96.7 | 16.45× faster |
| Arguments: unique options | 8 elements | 8,157.7 | 477.6 | 17.08× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,267.7 | 308.4 | 17.08× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,113.6 | 298.4 | 17.14× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,209.9 | 1,420.0 | 17.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,284.9 | 1,390.0 | 18.19× faster |
| unique | 1,024 elements | 7,410.8 | 404.6 | 18.32× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,370.4 | 825.8 | 18.61× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,854.9 | 1,340.0 | 19.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,334.9 | 1,345.0 | 19.58× faster |
| unique | 3 elements | 4,490.5 | 188.7 | 23.80× faster |
| std | 3 elements | 4,917.9 | 203.9 | 24.12× faster |
| isclose | 3 elements | 7,947.9 | 269.2 | 29.52× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,214.9 | 660.0 | 30.63× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,220.6 | 557.1 | 32.71× faster |
| unique: axis=0, return counts | 512 × 2 | 130,619.5 | 3,685.0 | 35.45× faster |
| unique: axis=0, return index | 8 × 2 | 14,895.0 | 420.0 | 35.46× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 182,405.0 | 5,014.0 | 36.38× faster |
| unique: axis=0, return counts | 8 × 2 | 16,410.0 | 440.0 | 37.30× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,229.5 | 3,805.0 | 37.91× faster |
| unique: axis=0, return index | 512 × 2 | 136,189.4 | 3,310.0 | 41.14× faster |
| allclose | 3 elements | 8,989.8 | 151.1 | 59.50× faster |
| 3D vector cross product | pre-existing rows | 10,343.9 | 90.1 | 114.80× faster |
| cross | 3 elements | 10,288.9 | 88.3 | 116.52× faster |
| Array protocol: repr | 3 int64 elements | 12,229.0 | 100.0 | 122.29× faster |
| coplanar | 4 points | 12,455.1 | 45.4 | 274.34× faster |
| coplanar | 1,024 points | 654,839.5 | 876.8 | 746.85× faster |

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

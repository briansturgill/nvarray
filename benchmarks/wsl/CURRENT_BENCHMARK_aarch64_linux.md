# nvarray full benchmark (aarch64, linux)

**2026-12-16 04:43 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1983/1997**
Median nvarray vs NumPy: **2.38× faster** · Average nvarray vs NumPy: **3.91× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D where with reversed rows **NumPy wins** | 8 × 12 source, int64, reversed | 1,200.0 | 4,600.0 | 3.83× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 2,100.0 | 6,900.0 | 3.29× slower |
| 2D Boolean mask selection **NumPy wins** | 48 × 64 source, float64, contiguous | 5,400.0 | 7,800.0 | 1.44× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.4 | 63.9 | 1.09× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 159.8 | 169.8 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.9 | 62.4 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 58.9 | 60.9 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 59.9 | 60.9 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 49.9 | 50.4 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 49.7 | 49.8 | 1.00× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 159.7 | 159.8 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 700.0 | 700.0 | same speed |
| Array method: tolist.rows.int | 3 × 3 int64 | 128.0 | 128.0 | same speed |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,077.0 | 1,071.6 | 1.01× faster |
| Output reuse: square | 512 × 3, float64 | 429.4 | 419.3 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 70,137.5 | 66,609.3 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 83,275.1 | 79,030.2 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 201.2 | 190.5 | 1.06× faster |
| Array method: tolist | 3 elements | 126.6 | 119.4 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,313.2 | 14,322.7 | 1.07× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: transpose | 1,024 elements | 182.4 | 164.9 | 1.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 899.9 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 899.9 | 1.11× faster |
| Array method: tobytes | 3 elements | 92.4 | 83.1 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 192.9 | 171.9 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,779.5 | 60,798.9 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,021.2 | 49,213.7 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 159.7 | 139.8 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 159.7 | 139.8 | 1.14× faster |
| in-place power | 3 elements | 799.0 | 699.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,208.6 | 1,056.8 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 700.0 | 600.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 258.1 | 219.9 | 1.17× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 649.0 | 549.2 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,300.0 | 7,000.0 | 1.19× faster |
| Array method: reshape | 1,024 elements | 166.8 | 140.5 | 1.19× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| atleast 1d | 3 elements | 178.3 | 145.9 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: ravel | 1,024 elements | 107.4 | 86.8 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,050.0 | 1.24× faster |
| count nonzero | 1,024 elements | 483.1 | 387.6 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 174.7 | 139.8 | 1.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,500.0 | 1,200.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 750.0 | 600.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 750.0 | 600.0 | 1.25× faster |
| Array method: ravel | 3 elements | 112.1 | 89.6 | 1.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 950.0 | 1.26× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| square | 1,024 elements | 374.7 | 294.2 | 1.27× faster |
| Array method: transpose | 3 elements | 185.9 | 145.4 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| frombuffer.writable | 1,024 elements | 158.9 | 121.5 | 1.31× faster |
| Output reuse: isfinite | 512 × 3, float64 | 419.3 | 319.5 | 1.31× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,050.0 | 800.0 | 1.31× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,000.0 | 750.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,000.0 | 750.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| zeros | 1,024 elements | 195.3 | 146.0 | 1.34× faster |
| isinf | 1,024 elements | 340.7 | 251.3 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 189.7 | 139.8 | 1.36× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,450.0 | 3,250.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 800.0 | 1.38× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,182.9 | 857.7 | 1.38× faster |
| Array method: reshape | 3 elements | 167.1 | 121.0 | 1.38× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,300.0 | 7,400.0 | 1.39× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,158.2 | 828.7 | 1.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 850.0 | 1.41× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 5,100.0 | 3,600.0 | 1.42× faster |
| true divide | 1,024 elements | 457.1 | 321.7 | 1.42× faster |
| divide | 1,024 elements | 452.0 | 317.8 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,483.5 | 5,257.0 | 1.42× faster |
| in-place bitwise and | 3 elements | 998.0 | 699.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 999.9 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 299.5 | 209.6 | 1.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,660.1 | 8,140.0 | 1.43× faster |
| empty | 1,024 elements | 149.5 | 104.2 | 1.43× faster |
| isnan | 1,024 elements | 308.2 | 214.8 | 1.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,200.0 | 7,100.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: abs | 512 × 3, float64 | 439.3 | 304.5 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| nvarray | 3 elements | 131.6 | 90.9 | 1.45× faster |
| random.seed | seed value | 1,175.6 | 811.7 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,586.1 | 1,782.8 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 639.0 | 439.3 | 1.45× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,600.0 | 1.47× faster |
| Arguments: transpose axes | 512 × 3, float64 | 469.3 | 319.5 | 1.47× faster |
| flip | 3 elements | 356.7 | 242.8 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,700.0 | 1.47× faster |
| sqrt out | 8 elements | 280.0 | 190.0 | 1.47× faster |
| Arguments: tobytes order | 8 × 3, float64 | 279.6 | 189.7 | 1.47× faster |
| atleast 1d | 1,024 elements | 204.8 | 138.4 | 1.48× faster |
| minimum | 1,024 elements | 449.4 | 302.7 | 1.48× faster |
| Arguments: astype dtype | 512 × 3, float64 | 609.1 | 409.3 | 1.49× faster |
| bincount | 3 elements | 243.3 | 162.8 | 1.49× faster |
| var | 3 elements | 4,147.7 | 2,773.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,198.0 | 799.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 299.5 | 199.7 | 1.50× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 389.4 | 259.6 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 800.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 700.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 799.9 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 799.9 | 1.50× faster |
| var | 1,024 elements | 5,120.8 | 3,412.4 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 1,198.0 | 798.0 | 1.50× faster |
| maximum | 1,024 elements | 454.1 | 302.1 | 1.50× faster |
| float64 | scalar 1,024 | 107.4 | 71.4 | 1.50× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 828.8 | 549.2 | 1.51× faster |
| Output reuse: sqrt | 512 × 3, float64 | 828.7 | 549.1 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,744.3 | 2,476.2 | 1.51× faster |
| integer true divide | 1,024 elements, int64 | 1,183.8 | 782.7 | 1.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 409.3 | 269.6 | 1.52× faster |
| float64 | scalar 3 | 107.9 | 70.9 | 1.52× faster |
| empty | 3 elements | 128.4 | 84.1 | 1.53× faster |
| Arguments: astype dtype | 8 × 3, float64 | 259.6 | 169.8 | 1.53× faster |
| sqrt out | 512 elements | 520.0 | 340.0 | 1.53× faster |
| ndim | 1,024 elements | 138.4 | 90.4 | 1.53× faster |
| frombuffer.writable | 3 elements | 159.4 | 104.0 | 1.53× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 750.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,184.1 | 4,672.9 | 1.54× faster |
| zeros | 3 elements | 133.3 | 86.7 | 1.54× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,355.1 | 8,035.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,000.0 | 1,300.0 | 1.54× faster |
| add | 1,024 elements | 437.8 | 284.1 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 2,400.0 | 1.54× faster |
| take | 1,024 elements | 1,241.9 | 805.3 | 1.54× faster |
| integer floor divide | 1,024 elements, int64 | 1,125.8 | 729.1 | 1.54× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 339.5 | 219.7 | 1.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: isinf | 512 × 3, float64 | 479.3 | 309.5 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| where(condition): 1d | 8 elements | 310.0 | 200.0 | 1.55× faster |
| nvarray | 1,024 elements | 197.7 | 127.4 | 1.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,260.0 | 7,900.1 | 1.55× faster |
| concatenate | 1,024 elements | 619.9 | 399.1 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: signbit | 8 × 3, float64 | 279.6 | 179.7 | 1.56× faster |
| ndim | 3 elements | 139.9 | 89.9 | 1.56× faster |
| sqrt | 1,024 elements | 512.8 | 329.3 | 1.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,250.0 | 800.0 | 1.56× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,600.0 | 5,500.0 | 1.56× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,224.1 | 781.2 | 1.57× faster |
| in-place power | 1,024 elements | 1,098.0 | 699.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,100.0 | 1.57× faster |
| in-place bitwise xor | 3 elements | 1,098.0 | 698.5 | 1.57× faster |
| in-place floor divide | 3 elements | 1,099.0 | 699.0 | 1.57× faster |
| Arguments: bincount weights | 512 elements | 848.7 | 539.2 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 2,000.0 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 9,500.0 | 1.58× faster |
| sin out | 8 elements | 300.0 | 190.0 | 1.58× faster |
| Output reuse: square | 8 × 3, float64 | 299.6 | 189.7 | 1.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 489.3 | 309.6 | 1.58× faster |
| Output reuse: rint | 512 × 3, float64 | 489.2 | 309.5 | 1.58× faster |
| flip | 1,024 elements | 351.7 | 222.3 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| integer divide | 1,024 elements, int64 | 1,240.3 | 782.8 | 1.58× faster |
| Output reuse: cos | 8 × 3, float64 | 349.5 | 219.7 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 349.5 | 219.6 | 1.59× faster |
| indices | 32 × 32 | 2,151.0 | 1,349.3 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,700.0 | 6,700.0 | 1.60× faster |
| Output reuse: floor | 8 × 3, float64 | 279.6 | 174.8 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 750.0 | 1.60× faster |
| Output reuse: add | 512 × 3, float64 | 703.9 | 439.3 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 449.3 | 279.6 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| operator.floordiv | 1,024 elements | 1,159.1 | 721.1 | 1.61× faster |
| iterable | 1,024 elements | 116.4 | 72.4 | 1.61× faster |
| fromiter | 3 elements | 401.8 | 249.9 | 1.61× faster |
| integer less | 1,024 elements, int64 | 398.0 | 247.1 | 1.61× faster |
| Output reuse: isnan | 8 × 3, float64 | 289.5 | 179.7 | 1.61× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 900.0 | 1.61× faster |
| Output reuse: sign | 512 × 3, float64 | 853.7 | 529.2 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| multiply | 1,024 elements | 453.0 | 280.2 | 1.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,700.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,389.9 | 2,713.2 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| degrees | 3 elements | 216.5 | 133.7 | 1.62× faster |
| fmin | 1,024 elements | 456.6 | 281.7 | 1.62× faster |
| rad2deg | 3 elements | 216.7 | 133.6 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 5,050.0 | 1.62× faster |
| integer equal | 1,024 elements, int64 | 397.1 | 244.4 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| Array method: copy | 3 elements | 170.3 | 104.8 | 1.63× faster |
| operator.divmod | 1,024 elements | 1,847.8 | 1,137.0 | 1.63× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 799.9 | 1.63× faster |
| array | 3 elements | 220.3 | 135.5 | 1.63× faster |
| fmax | 1,024 elements | 459.1 | 282.2 | 1.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,900.0 | 1.63× faster |
| random.rand | 1,024 elements | 3,843.6 | 2,359.1 | 1.63× faster |
| pow | 3 elements | 255.9 | 157.0 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,318.9 | 1,422.6 | 1.63× faster |
| power | 3 elements | 258.1 | 158.2 | 1.63× faster |
| integer greater equal | 1,024 elements, int64 | 394.5 | 241.8 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 457.1 | 279.4 | 1.64× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 359.5 | 219.7 | 1.64× faster |
| Output reuse: sin | 8 × 3, float64 | 359.4 | 219.6 | 1.64× faster |
| arcsin | 1,024 elements | 4,013.3 | 2,451.8 | 1.64× faster |
| integer divmod | 1,024 elements, int64 | 1,842.0 | 1,124.9 | 1.64× faster |
| less equal | 1,024 elements | 385.9 | 235.5 | 1.64× faster |
| integer less equal | 1,024 elements, int64 | 401.5 | 245.0 | 1.64× faster |
| add | 3 elements | 242.4 | 147.9 | 1.64× faster |
| rint | 3 elements | 207.3 | 126.4 | 1.64× faster |
| deg2rad | 3 elements | 216.9 | 132.0 | 1.64× faster |
| radians | 3 elements | 217.5 | 132.3 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| Array method: astype | 1,024 elements | 441.4 | 268.1 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| greater equal | 1,024 elements | 397.5 | 241.3 | 1.65× faster |
| integer greater | 1,024 elements, int64 | 398.0 | 241.6 | 1.65× faster |
| arctan | 1,024 elements | 3,349.0 | 2,032.1 | 1.65× faster |
| remainder | 3 elements | 253.5 | 153.7 | 1.65× faster |
| Array method: flatten | 3 elements | 175.5 | 106.4 | 1.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,200.0 | 8,000.0 | 1.65× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 379.5 | 229.6 | 1.65× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,884.5 | 4,163.7 | 1.65× faster |
| around.decimals | 1,024 elements | 1,999.8 | 1,209.0 | 1.65× faster |
| signbit | 1,024 elements | 329.2 | 198.8 | 1.66× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,340.1 | 3,220.0 | 1.66× faster |
| trunc | 3 elements | 243.8 | 146.9 | 1.66× faster |
| integer multiply | 1,024 elements, int64 | 589.4 | 355.1 | 1.66× faster |
| Output reuse: log10 | 8 × 3, float64 | 389.4 | 234.6 | 1.66× faster |
| Array method: copy | 1,024 elements | 317.9 | 191.4 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,900.0 | 1.66× faster |
| mod | 3 elements | 255.9 | 154.0 | 1.66× faster |
| pow | 1,024 elements | 6,496.3 | 3,901.0 | 1.67× faster |
| in-place mod | 3 elements | 998.0 | 599.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| logical xor | 1,024 elements | 840.7 | 503.6 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,850.0 | 5,900.0 | 1.67× faster |
| arctan | 3 elements | 210.3 | 125.9 | 1.67× faster |
| power | 1,024 elements | 6,496.8 | 3,885.8 | 1.67× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,068.4 | 639.0 | 1.67× faster |
| greater | 1,024 elements | 396.1 | 236.9 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.0 | 6,100.0 | 1.67× faster |
| equal | 1,024 elements | 395.5 | 236.4 | 1.67× faster |
| isfinite | 1,024 elements | 358.2 | 213.8 | 1.68× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 1,400.0 | 1.68× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 280.0 | 1.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.5 | 1,400.0 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 419.4 | 249.6 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 369.4 | 219.7 | 1.68× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,865.0 | 3,485.0 | 1.68× faster |
| where(condition): 1d | 512 elements | 1,010.0 | 600.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 2,400.0 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| less | 1,024 elements | 402.3 | 238.1 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| diagonal | 1 × 3 | 489.6 | 289.2 | 1.69× faster |
| Output reuse: floor | 512 × 3, float64 | 509.2 | 299.6 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| subtract | 3 elements | 242.3 | 142.5 | 1.70× faster |
| Array method: flatten | 1,024 elements | 324.7 | 190.9 | 1.70× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,700.0 | 5,700.0 | 1.70× faster |
| multiply | 3 elements | 244.2 | 143.3 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 868.6 | 509.3 | 1.71× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,950.0 | 10,500.0 | 1.71× faster |
| fabs | 3 elements | 242.8 | 141.9 | 1.71× faster |
| integer operator.multiply | 1,024 elements, int64 | 612.8 | 357.6 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,198.0 | 699.0 | 1.71× faster |
| in-place right shift | 3 elements | 1,198.0 | 699.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,198.0 | 699.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 700.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 1,600.0 | 1.72× faster |
| round.decimals | 1,024 elements | 2,053.7 | 1,192.6 | 1.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,550.0 | 900.0 | 1.72× faster |
| Output reuse: floor divide | 8 × 3, float64 | 499.2 | 289.6 | 1.72× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,992.3 | 2,895.6 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 421.1 | 243.5 | 1.73× faster |
| integer operator.subtract | 1,024 elements, int64 | 485.4 | 280.1 | 1.73× faster |
| atleast 2d | 1,024 elements | 366.2 | 211.3 | 1.73× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 750.0 | 1.73× faster |
| trunc | 1,024 elements | 394.1 | 227.3 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 5,900.0 | 3,400.0 | 1.74× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 728.9 | 419.4 | 1.74× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 5,800.0 | 1.74× faster |
| Output reuse: concatenate | 8 × 3, float64 | 539.2 | 309.6 | 1.74× faster |
| integer operator.less | 1,024 elements, int64 | 418.9 | 240.5 | 1.74× faster |
| fmax | 3 elements | 274.2 | 157.4 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 421.7 | 241.4 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| fmin.different | 1,024 elements | 433.1 | 246.8 | 1.75× faster |
| not equal | 1,024 elements | 409.0 | 232.8 | 1.76× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,950.5 | 6,800.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,650.0 | 1.76× faster |
| integer operator.greater | 1,024 elements, int64 | 421.4 | 239.6 | 1.76× faster |
| integer operator.equal | 1,024 elements, int64 | 423.6 | 240.8 | 1.76× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| Arguments: bincount weights | 8 elements | 439.3 | 249.6 | 1.76× faster |
| integer operator.greater equal | 1,024 elements, int64 | 423.9 | 240.3 | 1.76× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,201.8 | 8,611.8 | 1.77× faster |
| Output reuse: negative | 512 × 3, float64 | 529.2 | 299.6 | 1.77× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,052.3 | 2,855.7 | 1.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,881.8 | 2,193.8 | 1.77× faster |
| bitwise and | 1,024 elements | 471.4 | 265.6 | 1.77× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,346.5 | 1,318.0 | 1.78× faster |
| bitwise or | 1,024 elements | 475.7 | 266.9 | 1.78× faster |
| Output reuse: invert | 8 × 3, int64 | 329.5 | 184.8 | 1.78× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 486.0 | 272.2 | 1.79× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: log1p | 8 × 3, float64 | 374.4 | 209.6 | 1.79× faster |
| diagonal | 32 × 32 | 515.0 | 288.2 | 1.79× faster |
| arcsinh | 3 elements | 251.8 | 140.9 | 1.79× faster |
| Array method: all | 1,024 elements | 756.1 | 422.6 | 1.79× faster |
| Output reuse: log | 8 × 3, float64 | 339.5 | 189.7 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,775.0 | 990.0 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,450.0 | 1.79× faster |
| operator.xor | 1,024 elements | 485.2 | 270.2 | 1.80× faster |
| Arguments: empty like shape | 8 × 3, float64 | 394.4 | 219.6 | 1.80× faster |
| fmin | 3 elements | 278.2 | 154.9 | 1.80× faster |
| Output reuse: expm1 | 8 × 3, float64 | 359.4 | 199.7 | 1.80× faster |
| rint | 1,024 elements | 363.2 | 201.8 | 1.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,500.0 | 1.80× faster |
| floor divide | 3 elements | 249.9 | 138.5 | 1.80× faster |
| Arguments: fromiter count | 8 Python integers | 559.2 | 309.5 | 1.81× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,950.0 | 5,500.0 | 1.81× faster |
| bitwise xor | 1,024 elements | 482.6 | 266.7 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: logical not | 8 × 3, float64 | 289.5 | 159.7 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,500.0 | 1.82× faster |
| Output reuse: maximum | 512 × 3, float64 | 898.6 | 494.2 | 1.82× faster |
| iterable | 3 elements | 114.4 | 62.9 | 1.82× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,230.4 | 3,419.8 | 1.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 226.1 | 123.5 | 1.83× faster |
| Arguments: take clip | 512 × 3, float64 | 1,922.0 | 1,048.4 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 3 elements | 1,099.0 | 599.0 | 1.83× faster |
| in-place left shift | 3 elements | 1,099.0 | 599.0 | 1.83× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 679.0 | 369.4 | 1.84× faster |
| arcsinh | 1,024 elements | 6,358.2 | 3,456.4 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: multiply | 512 × 3, float64 | 698.9 | 379.4 | 1.84× faster |
| Output reuse: log2 | 8 × 3, float64 | 349.5 | 189.7 | 1.84× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 500.8 | 271.6 | 1.84× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,900.0 | 5,900.0 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,500.0 | 4,600.0 | 1.85× faster |
| Output reuse: vecdot | 8 × 3, float64 | 609.1 | 329.5 | 1.85× faster |
| sinh | 3 elements | 256.8 | 138.9 | 1.85× faster |
| 2D vector addition | pre-existing rows | 267.9 | 144.9 | 1.85× faster |
| empty like | 3 elements | 184.8 | 99.9 | 1.85× faster |
| log10 | 3 elements | 244.3 | 131.9 | 1.85× faster |
| Output reuse: arctan | 8 × 3, float64 | 389.4 | 209.7 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,455.5 | 5,082.2 | 1.86× faster |
| integer add | 1,024 elements, int64 | 453.2 | 243.3 | 1.86× faster |
| Output reuse: sinh | 8 × 3, float64 | 409.4 | 219.7 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,050.0 | 1,100.0 | 1.86× faster |
| 2D vector component-wise multiplication | pre-existing rows | 267.7 | 143.5 | 1.87× faster |
| copy | 3 elements | 300.2 | 160.9 | 1.87× faster |
| Output reuse: negative | 8 × 3, float64 | 279.6 | 149.8 | 1.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 279.6 | 149.8 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 279.6 | 149.8 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,900.0 | 5,300.0 | 1.87× faster |
| Output reuse: tan | 8 × 3, float64 | 354.5 | 189.7 | 1.87× faster |
| integer add | 3 elements, int64 | 241.0 | 128.9 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,957.9 | 4,253.5 | 1.87× faster |
| 3D vector addition | pre-existing rows | 268.3 | 143.3 | 1.87× faster |
| Output reuse: sign | 8 × 3, float64 | 299.5 | 159.8 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 800.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 5,050.0 | 1.88× faster |
| Array method: astype | 3 elements | 209.3 | 111.2 | 1.88× faster |
| Output reuse: clip | 512 × 3, float64 | 1,637.5 | 868.7 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,450.0 | 6,600.0 | 1.89× faster |
| integer maximum | 1,024 elements, int64 | 426.9 | 226.3 | 1.89× faster |
| Output reuse: trunc | 512 × 3, float64 | 509.2 | 269.6 | 1.89× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,700.0 | 900.0 | 1.89× faster |
| isfinite | 3 elements | 239.8 | 126.9 | 1.89× faster |
| integer operator.not equal | 1,024 elements, int64 | 454.4 | 240.4 | 1.89× faster |
| Output reuse: subtract | 512 × 3, float64 | 698.9 | 369.5 | 1.89× faster |
| 2D vector subtraction | pre-existing rows | 268.3 | 141.7 | 1.89× faster |
| integer minimum | 1,024 elements, int64 | 428.3 | 226.2 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| log2 | 3 elements | 235.8 | 124.4 | 1.90× faster |
| isnan | 3 elements | 209.3 | 110.4 | 1.90× faster |
| 3D vector component-wise multiplication | pre-existing rows | 270.9 | 142.7 | 1.90× faster |
| Output reuse: rint | 8 × 3, float64 | 284.6 | 149.8 | 1.90× faster |
| Output reuse: fmax | 512 × 3, float64 | 893.7 | 469.3 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,050.0 | 1,600.0 | 1.91× faster |
| true divide | 3 elements | 230.3 | 120.8 | 1.91× faster |
| subtract | 1,024 elements | 433.4 | 227.1 | 1.91× faster |
| 3D vector subtraction | pre-existing rows | 269.6 | 141.0 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 898.6 | 469.3 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,200.0 | 4,800.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,400.0 | 730.0 | 1.92× faster |
| log1p | 3 elements | 247.3 | 128.9 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 768.8 | 399.4 | 1.92× faster |
| arcsin | 3 elements | 245.3 | 127.4 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,600.0 | 5,500.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| Output reuse: abs | 8 × 3, float64 | 289.5 | 149.8 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 289.5 | 149.8 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 289.6 | 149.8 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 289.6 | 149.8 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 908.6 | 469.3 | 1.94× faster |
| expm1 | 3 elements | 245.3 | 126.4 | 1.94× faster |
| arctan2 | 3 elements | 257.9 | 132.7 | 1.94× faster |
| Output reuse: exp | 512 × 3, float64 | 4,642.9 | 2,386.3 | 1.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,110.0 | 570.0 | 1.95× faster |
| Output reuse: exp | 8 × 3, float64 | 389.4 | 199.7 | 1.95× faster |
| divide | 3 elements | 236.5 | 121.2 | 1.95× faster |
| Output reuse: multiply | 8 × 3, float64 | 409.4 | 209.7 | 1.95× faster |
| integer multiply | 3 elements, int64 | 243.3 | 124.5 | 1.95× faster |
| square | 3 elements | 207.3 | 105.9 | 1.96× faster |
| logical xor | 3 elements | 243.6 | 124.4 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,800.0 | 5,000.0 | 1.96× faster |
| Output reuse: ceil | 512 × 3, float64 | 509.2 | 259.6 | 1.96× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,550.0 | 1,300.0 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,550.0 | 1,300.0 | 1.96× faster |
| exp | 3 elements | 239.3 | 121.9 | 1.96× faster |
| Output reuse: power | 8 × 3, float64 | 549.2 | 279.5 | 1.96× faster |
| copy | 1,024 elements | 476.6 | 241.8 | 1.97× faster |
| operator.divmod | 3 elements | 569.0 | 288.5 | 1.97× faster |
| exp | 1,024 elements | 3,134.2 | 1,586.6 | 1.98× faster |
| Output reuse: minimum | 512 × 3, float64 | 888.7 | 449.3 | 1.98× faster |
| integer subtract | 3 elements, int64 | 242.4 | 122.5 | 1.98× faster |
| logical and | 1,024 elements | 738.5 | 373.2 | 1.98× faster |
| logical or | 3 elements | 245.5 | 123.9 | 1.98× faster |
| random.uniform | 1,024 elements | 4,762.7 | 2,402.1 | 1.98× faster |
| signbit | 3 elements | 242.3 | 121.9 | 1.99× faster |
| integer divmod | 3 elements, int64 | 546.4 | 274.3 | 1.99× faster |
| log | 3 elements | 248.3 | 124.4 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 639.0 | 319.6 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 938.5 | 469.3 | 2.00× faster |
| unique: return counts | 512 elements | 6,510.1 | 3,255.1 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,398.0 | 699.0 | 2.00× faster |
| Output reuse: divide | 512 × 3, float64 | 758.8 | 379.4 | 2.00× faster |
| empty like | 1,024 elements | 203.8 | 101.9 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 999.9 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 899.9 | 2.00× faster |
| fmin.different | 3 elements | 241.3 | 120.4 | 2.00× faster |
| integer negative | 1,024 elements, int64 | 365.6 | 182.3 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 3,535.4 | 1,753.2 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,900.0 | 2.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 8,200.0 | 2.02× faster |
| integer power | 3 elements, int64 | 221.3 | 109.3 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,450.0 | 9,100.0 | 2.03× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 728.9 | 359.5 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 708.9 | 349.5 | 2.03× faster |
| isinf | 3 elements | 214.8 | 105.9 | 2.03× faster |
| integer operator.add | 1,024 elements, int64 | 489.3 | 241.1 | 2.03× faster |
| size | 1,024 elements | 188.8 | 92.9 | 2.03× faster |
| Output reuse: invert | 512 × 3, int64 | 609.1 | 299.6 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,000.0 | 5,900.0 | 2.03× faster |
| abs | 1,024 elements | 364.3 | 179.1 | 2.03× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,600.0 | 5,200.0 | 2.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,600.0 | 4,700.0 | 2.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,506.6 | 2,695.8 | 2.04× faster |
| column stack | 1,024 elements | 1,659.5 | 811.3 | 2.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,050.0 | 5,400.0 | 2.05× faster |
| integer mod | 3 elements, int64 | 243.8 | 118.9 | 2.05× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 950.0 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 379.5 | 184.8 | 2.05× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 738.9 | 359.5 | 2.06× faster |
| logical or | 1,024 elements | 722.8 | 351.6 | 2.06× faster |
| negative | 1,024 elements | 373.9 | 181.8 | 2.06× faster |
| Output reuse: less equal | 512 × 3, float64 | 668.9 | 324.5 | 2.06× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,550.0 | 2.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 950.0 | 460.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 241.9 | 116.6 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| integer pow | 3 elements, int64 | 242.2 | 116.5 | 2.08× faster |
| size | 3 elements | 196.3 | 94.4 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,076.8 | 998.5 | 2.08× faster |
| absolute | 1,024 elements | 375.0 | 180.2 | 2.08× faster |
| right shift | 3 elements | 243.5 | 117.0 | 2.08× faster |
| floor | 1,024 elements | 371.1 | 178.2 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| left shift | 3 elements | 242.6 | 116.3 | 2.09× faster |
| Array method: min | 1,024 elements | 470.2 | 224.7 | 2.09× faster |
| isscalar | 1,024 elements | 536.5 | 256.3 | 2.09× faster |
| log1p | 1,024 elements | 4,696.2 | 2,241.5 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,800.0 | 4,200.0 | 2.10× faster |
| bitwise or | 3 elements | 237.9 | 113.5 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,500.0 | 2.10× faster |
| integer remainder | 3 elements, int64 | 235.9 | 112.1 | 2.10× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 950.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 950.0 | 2.11× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,390.0 | 660.0 | 2.11× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,547.7 | 733.9 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,650.0 | 4,100.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 900.0 | 2.11× faster |
| sign | 1,024 elements | 673.1 | 318.8 | 2.11× faster |
| hypot | 3 elements | 248.7 | 117.7 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,300.0 | 2.12× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 349.9 | 165.4 | 2.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,950.0 | 4,700.0 | 2.12× faster |
| logical and | 3 elements | 245.4 | 115.9 | 2.12× faster |
| ceil | 1,024 elements | 366.8 | 173.0 | 2.12× faster |
| bitwise xor | 3 elements | 240.0 | 113.0 | 2.12× faster |
| Array method: max | 1,024 elements | 472.8 | 222.5 | 2.12× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 1,600.0 | 2.12× faster |
| atleast 2d | 3 elements | 386.6 | 181.8 | 2.13× faster |
| bitwise and | 3 elements | 239.9 | 112.7 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.5 | 1,500.0 | 2.13× faster |
| isscalar | 3 elements | 536.0 | 250.8 | 2.14× faster |
| expm1 | 1,024 elements | 3,627.7 | 1,696.0 | 2.14× faster |
| frombuffer | 3 elements | 190.4 | 89.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| integer not equal | 3 elements, int64 | 233.4 | 108.7 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,550.0 | 4,900.0 | 2.15× faster |
| concatenate | 3 elements | 385.1 | 178.8 | 2.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 960.0 | 445.0 | 2.16× faster |
| integer equal | 3 elements, int64 | 241.0 | 111.7 | 2.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 409.4 | 189.7 | 2.16× faster |
| not equal | 3 elements | 246.4 | 114.0 | 2.16× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 659.0 | 304.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 900.0 | 2.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.0 | 900.0 | 2.17× faster |
| Output reuse: greater equal | 512 × 3, float64 | 649.0 | 299.5 | 2.17× faster |
| copysign | 1,024 elements | 705.9 | 325.7 | 2.17× faster |
| integer operator.add | 3 elements, int64 | 272.2 | 125.5 | 2.17× faster |
| unravel index | 3 elements | 474.6 | 218.8 | 2.17× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 629.0 | 289.5 | 2.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,650.0 | 2,600.0 | 2.17× faster |
| Output reuse: tan | 512 × 3, float64 | 5,841.0 | 2,685.9 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,700.0 | 1,700.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,700.0 | 1,700.0 | 2.18× faster |
| right shift | 1,024 elements | 537.9 | 247.1 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,900.0 | 5,000.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| equal | 3 elements | 244.8 | 112.1 | 2.18× faster |
| cos | 3 elements | 221.3 | 101.3 | 2.18× faster |
| tan | 1,024 elements | 4,161.3 | 1,901.9 | 2.19× faster |
| greater | 3 elements | 245.1 | 111.9 | 2.19× faster |
| integer operator.multiply | 3 elements, int64 | 270.9 | 123.6 | 2.19× faster |
| logical not | 3 elements | 219.2 | 100.0 | 2.19× faster |
| integer less equal | 3 elements, int64 | 244.9 | 111.7 | 2.19× faster |
| greater equal | 3 elements | 248.0 | 113.1 | 2.19× faster |
| tan | 3 elements | 226.4 | 103.2 | 2.19× faster |
| integer operator.subtract | 3 elements, int64 | 270.5 | 123.2 | 2.20× faster |
| integer greater | 3 elements, int64 | 246.3 | 112.1 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,450.5 | 4,300.0 | 2.20× faster |
| integer less | 3 elements, int64 | 245.2 | 111.5 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: less | 512 × 3, float64 | 659.0 | 299.5 | 2.20× faster |
| Output reuse: greater | 512 × 3, float64 | 659.0 | 299.5 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 4,900.0 | 2.20× faster |
| logical not | 1,024 elements | 667.0 | 302.3 | 2.21× faster |
| Output reuse: arccos | 8 × 3, float64 | 419.3 | 189.7 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 5,700.0 | 2.21× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 419.4 | 189.7 | 2.21× faster |
| interp.periodic | 1,024 elements | 21,736.4 | 9,825.4 | 2.21× faster |
| 3D vector component-wise division | pre-existing rows | 265.1 | 119.8 | 2.21× faster |
| left shift | 1,024 elements | 503.5 | 227.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.5 | 1,400.0 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 266.0 | 120.1 | 2.21× faster |
| Output reuse: equal | 512 × 3, float64 | 664.0 | 299.5 | 2.22× faster |
| less equal | 3 elements | 223.7 | 100.9 | 2.22× faster |
| invert | 3 elements | 210.2 | 94.8 | 2.22× faster |
| bitwise not | 3 elements | 213.8 | 96.4 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,600.0 | 2.22× faster |
| less | 3 elements | 250.0 | 112.6 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 236.3 | 106.4 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,900.0 | 1,300.0 | 2.23× faster |
| integer operator.negative | 1,024 elements, int64 | 404.7 | 181.4 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 5,600.0 | 2.23× faster |
| sin | 3 elements | 224.4 | 100.5 | 2.23× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,134.1 | 3,190.1 | 2.24× faster |
| arccos | 3 elements | 221.9 | 99.0 | 2.24× faster |
| integer minimum | 3 elements, int64 | 244.1 | 108.9 | 2.24× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,432.8 | 639.1 | 2.24× faster |
| sum method: out | 8 × 4 × 3, float64 | 920.0 | 410.0 | 2.24× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,098.3 | 489.3 | 2.24× faster |
| reshape | 1,024 elements | 503.5 | 224.3 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 5,100.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,600.0 | 4,700.0 | 2.26× faster |
| integer operator.power | 3 elements, int64 | 264.1 | 116.9 | 2.26× faster |
| copysign | 3 elements | 258.8 | 114.4 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,300.0 | 1,900.0 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,108.3 | 489.3 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,100.0 | 4,900.0 | 2.27× faster |
| bitwise invert | 3 elements | 213.7 | 94.3 | 2.27× faster |
| Output reuse: positive | 8 × 3, float64 | 339.5 | 149.8 | 2.27× faster |
| integer greater equal | 3 elements, int64 | 249.2 | 109.9 | 2.27× faster |
| minimum | 3 elements | 244.4 | 107.7 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 413.3 | 181.6 | 2.28× faster |
| Output reuse: divide | 8 × 3, float64 | 409.3 | 179.7 | 2.28× faster |
| nonzero | 3 elements | 368.7 | 161.8 | 2.28× faster |
| Output reuse: add | 8 × 3, float64 | 489.3 | 214.7 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| integer positive | 3 elements, int64 | 225.4 | 98.4 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,750.0 | 1,200.0 | 2.29× faster |
| operator.right shift | 1,024 elements | 563.4 | 245.5 | 2.29× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 459.3 | 199.7 | 2.30× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 5,541.5 | 2,406.3 | 2.30× faster |
| diag | 32 elements | 912.7 | 396.1 | 2.30× faster |
| positive | 3 elements | 218.2 | 94.6 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,300.0 | 2.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,048.4 | 454.3 | 2.31× faster |
| integer maximum | 3 elements, int64 | 241.0 | 104.4 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,700.0 | 1,600.0 | 2.31× faster |
| operator.floordiv | 3 elements | 261.7 | 113.1 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 950.0 | 2.32× faster |
| sign | 3 elements | 222.6 | 96.0 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 4,950.0 | 2.32× faster |
| integer operator.remainder | 3 elements, int64 | 262.5 | 112.8 | 2.33× faster |
| Arguments: reshape copy | 8 × 3, float64 | 813.7 | 349.5 | 2.33× faster |
| maximum | 3 elements | 245.1 | 105.2 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 349.4 | 149.8 | 2.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: subtract | 8 × 3, float64 | 419.4 | 179.7 | 2.33× faster |
| Output reuse: remainder | 8 × 3, float64 | 559.2 | 239.6 | 2.33× faster |
| Output reuse: hypot | 8 × 3, float64 | 559.2 | 239.6 | 2.33× faster |
| operator.right shift | 3 elements | 272.5 | 116.6 | 2.34× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.9 | 115.7 | 2.34× faster |
| operator.left shift | 1,024 elements | 532.8 | 227.5 | 2.34× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 4,600.0 | 2.35× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,416.3 | 1,028.4 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| integer negative | 3 elements, int64 | 226.1 | 95.9 | 2.36× faster |
| operator.left shift | 3 elements | 273.7 | 115.9 | 2.36× faster |
| Output reuse: copysign | 8 × 3, float64 | 424.4 | 179.7 | 2.36× faster |
| arccos | 1,024 elements | 4,010.4 | 1,696.5 | 2.36× faster |
| integer abs | 3 elements, int64 | 220.1 | 93.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,950.0 | 4,200.0 | 2.37× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,650.0 | 7,450.0 | 2.37× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| shape | 3 elements | 169.3 | 71.4 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,150.0 | 4,700.0 | 2.37× faster |
| integer absolute | 1,024 elements, int64 | 429.1 | 180.8 | 2.37× faster |
| integer absolute | 3 elements, int64 | 221.3 | 93.2 | 2.37× faster |
| repeat | 1,024 elements | 1,723.4 | 725.8 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 427.8 | 180.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,000.0 | 2,100.0 | 2.38× faster |
| integer operator.bitwise and | 3 elements, int64 | 275.3 | 115.5 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| log | 1,024 elements | 3,161.1 | 1,324.3 | 2.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,550.0 | 2.39× faster |
| Output reuse: left shift | 512 × 3, int64 | 738.9 | 309.5 | 2.39× faster |
| operator.xor | 3 elements | 273.5 | 114.5 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,460.1 | 2,700.9 | 2.39× faster |
| count nonzero | 3 elements | 197.3 | 82.4 | 2.39× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,400.0 | 999.9 | 2.40× faster |
| sqrt | 3 elements | 213.5 | 88.9 | 2.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,100.0 | 2.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,336.5 | 968.5 | 2.41× faster |
| integer operator.less | 3 elements, int64 | 267.2 | 110.6 | 2.42× faster |
| searchsorted | 1,024 elements | 9,100.2 | 3,762.6 | 2.42× faster |
| hypot | 1,024 elements | 3,915.6 | 1,618.2 | 2.42× faster |
| divmod | 1,024 elements | 4,705.0 | 1,942.8 | 2.42× faster |
| result type | 1,024 elements | 163.0 | 67.3 | 2.42× faster |
| integer operator.less equal | 3 elements, int64 | 270.8 | 111.8 | 2.42× faster |
| integer operator.not equal | 3 elements, int64 | 269.9 | 111.4 | 2.42× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 1,300.0 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,550.0 | 2,700.0 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,400.0 | 2.43× faster |
| integer operator.greater equal | 3 elements, int64 | 270.4 | 111.3 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 3,700.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.0 | 3,700.0 | 2.43× faster |
| reshape | 3 elements | 499.5 | 205.3 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,300.0 | 3,000.0 | 2.43× faster |
| result type | 3 elements | 163.9 | 67.3 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| integer operator.equal | 3 elements, int64 | 270.9 | 111.1 | 2.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,000.0 | 410.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,500.0 | 4,300.0 | 2.44× faster |
| ceil | 3 elements | 213.2 | 87.3 | 2.44× faster |
| in-place floor divide | 1,024 elements | 2,196.0 | 899.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,200.0 | 900.0 | 2.44× faster |
| bitwise invert | 1,024 elements | 423.5 | 173.1 | 2.45× faster |
| negative | 3 elements | 217.6 | 88.9 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,750.0 | 4,800.0 | 2.45× faster |
| invert | 1,024 elements | 424.6 | 173.4 | 2.45× faster |
| diag | 3 elements | 721.3 | 294.2 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.greater | 3 elements, int64 | 270.3 | 109.8 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 4,100.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,108.3 | 449.3 | 2.47× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,063.1 | 4,483.1 | 2.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 419.4 | 169.8 | 2.47× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,100.0 | 850.0 | 2.47× faster |
| Output reuse: log | 512 × 3, float64 | 5,232.0 | 2,116.8 | 2.47× faster |
| Output reuse: power | 512 × 3, float64 | 10,174.4 | 4,103.8 | 2.48× faster |
| vstack | 1,024 elements | 1,578.1 | 633.9 | 2.49× faster |
| full like | 1,024 elements | 779.8 | 313.2 | 2.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 5,100.0 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 224.8 | 90.1 | 2.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 5,450.0 | 2.50× faster |
| absolute | 3 elements | 219.4 | 87.9 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,614.4 | 1,447.8 | 2.50× faster |
| shape | 1,024 elements | 183.3 | 73.4 | 2.50× faster |
| abs | 3 elements | 217.8 | 87.2 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,750.0 | 1,100.0 | 2.50× faster |
| bool | scalar 3 | 162.9 | 64.9 | 2.51× faster |
| array equiv | 1,024 elements | 1,265.3 | 504.0 | 2.51× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,813.1 | 3,105.3 | 2.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,301.9 | 2,106.8 | 2.52× faster |
| bool | scalar 1,024 | 188.8 | 74.9 | 2.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,050.0 | 2,400.0 | 2.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,300.0 | 2.52× faster |
| integer operator.positive | 1,024 elements, int64 | 460.1 | 182.2 | 2.53× faster |
| Output reuse: fmax | 8 × 3, float64 | 479.2 | 189.7 | 2.53× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,400.0 | 950.0 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 242.7 | 96.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| transpose | 16 × 64 | 296.2 | 116.9 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 1,200.0 | 2.54× faster |
| around.decimals | 3 elements | 1,543.4 | 606.8 | 2.54× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| floor | 3 elements | 220.0 | 86.3 | 2.55× faster |
| integer operator.invert | 3 elements, int64 | 243.0 | 95.2 | 2.55× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 4,700.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,300.0 | 900.0 | 2.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.0 | 179.6 | 2.56× faster |
| integer operator.invert | 1,024 elements, int64 | 451.4 | 176.4 | 2.56× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,600.0 | 5,300.0 | 2.57× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,847.2 | 718.9 | 2.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| integer operator.negative | 3 elements, int64 | 243.7 | 94.7 | 2.57× faster |
| sort | 3 elements, non-monotonic | 508.0 | 197.3 | 2.57× faster |
| squeeze | 1 × 3 | 199.3 | 77.4 | 2.57× faster |
| round.decimals | 3 elements | 1,548.9 | 600.8 | 2.58× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 489.3 | 189.7 | 2.58× faster |
| Output reuse: right shift | 8 × 3, int64 | 489.3 | 189.7 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,550.0 | 2.58× faster |
| unravel index | 1,024 elements | 1,771.4 | 686.4 | 2.58× faster |
| column stack | 3 elements | 1,113.0 | 431.1 | 2.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,200.0 | 3,950.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,400.0 | 2.58× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,950.5 | 1,138.3 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,000.0 | 2.60× faster |
| log2 | 1,024 elements | 3,520.8 | 1,353.8 | 2.60× faster |
| arange | 3 elements | 281.4 | 108.1 | 2.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,120.0 | 430.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,150.0 | 2.61× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,699.4 | 1,417.8 | 2.61× faster |
| 3D vector unary plus | pre-existing rows | 244.0 | 93.5 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 243.9 | 93.0 | 2.62× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 733.9 | 279.6 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 799.9 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 244.7 | 93.2 | 2.63× faster |
| Array method: prod | 3 elements | 434.3 | 165.4 | 2.63× faster |
| Output reuse: not equal | 8 × 3, float64 | 419.4 | 159.7 | 2.63× faster |
| Output reuse: less equal | 8 × 3, float64 | 419.4 | 159.7 | 2.63× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 499.2 | 189.7 | 2.63× faster |
| Output reuse: greater | 8 × 3, float64 | 499.2 | 189.7 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 950.0 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| full | 1,024 elements | 640.4 | 242.8 | 2.64× faster |
| vstack | 3 elements | 1,220.4 | 462.6 | 2.64× faster |
| cos | 1,024 elements | 4,049.1 | 1,533.3 | 2.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,028.4 | 389.4 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,300.0 | 3,900.0 | 2.64× faster |
| Array method: max | 3 elements | 372.8 | 141.1 | 2.64× faster |
| arctan2 | 1,024 elements | 7,516.5 | 2,844.1 | 2.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,985.1 | 750.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,000.0 | 3,400.0 | 2.65× faster |
| integer operator.positive | 3 elements, int64 | 252.0 | 94.9 | 2.66× faster |
| Arguments: index range | 512 × 3, float64 | 16,839.3 | 6,335.4 | 2.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,850.0 | 2,200.0 | 2.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,050.0 | 2.67× faster |
| sin out | 512 elements | 1,950.0 | 730.0 | 2.67× faster |
| frombuffer | 1,024 elements | 203.4 | 76.0 | 2.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 1,100.0 | 2.68× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,100.0 | 2.68× faster |
| array equal | 1,024 elements | 1,055.0 | 393.1 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,200.0 | 3,800.0 | 2.68× faster |
| Output reuse: equal | 8 × 3, float64 | 429.3 | 159.8 | 2.69× faster |
| Output reuse: less | 8 × 3, float64 | 429.4 | 159.8 | 2.69× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,450.0 | 2,400.0 | 2.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,640.0 | 610.0 | 2.69× faster |
| fliplr | 3 elements | 255.3 | 94.9 | 2.69× faster |
| Array method: min | 3 elements | 373.0 | 138.6 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,200.0 | 4,900.0 | 2.69× faster |
| Array method: any | 3 elements | 704.2 | 261.4 | 2.69× faster |
| transpose | 1 × 3 | 313.7 | 116.4 | 2.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,050.0 | 760.0 | 2.70× faster |
| eye | 32 × 32 | 941.1 | 348.7 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 6,000.0 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 999.9 | 2.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| 2D vector negation | pre-existing rows | 246.3 | 90.9 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,650.0 | 2,450.0 | 2.71× faster |
| Arguments: unique equal nan | 512 elements | 6,290.4 | 2,316.5 | 2.72× faster |
| Arguments: tobytes order | 512 × 3, float64 | 843.7 | 309.5 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,100.0 | 4,800.0 | 2.73× faster |
| eye | 2 × 2 | 658.9 | 241.3 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,050.0 | 2.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,970.0 | 720.0 | 2.74× faster |
| 2D vector absolute value | pre-existing rows | 250.3 | 91.4 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 3D vector negation | pre-existing rows | 246.8 | 89.4 | 2.76× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,350.5 | 850.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,700.0 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: sum | 512 × 3, float64 | 4,812.6 | 1,737.3 | 2.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 900.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,150.0 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,350.0 | 1,200.0 | 2.79× faster |
| sin | 1,024 elements | 3,835.2 | 1,371.6 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,000.0 | 2.80× faster |
| Output reuse: logical not | 512 × 3, float64 | 978.5 | 349.4 | 2.80× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,597.5 | 569.1 | 2.81× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,825.0 | 650.0 | 2.81× faster |
| Arguments: index tuple | 512 × 3, float64 | 968.6 | 344.4 | 2.81× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,195.0 | 780.0 | 2.81× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| Output reuse: minimum | 8 × 3, float64 | 479.3 | 169.8 | 2.82× faster |
| bitwise not | 1,024 elements | 453.2 | 160.5 | 2.82× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,607.6 | 569.1 | 2.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,100.0 | 3,900.0 | 2.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: positive | 512 × 3, float64 | 738.9 | 259.6 | 2.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| sinh | 1,024 elements | 6,042.5 | 2,107.6 | 2.87× faster |
| normalize | 1,024 elements | 1,708.3 | 595.5 | 2.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,150.0 | 2.87× faster |
| array equiv | 3 elements | 990.1 | 344.7 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| integer power | 1,024 elements, int64 | 1,277.1 | 444.1 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,250.0 | 2.88× faster |
| integer pow | 1,024 elements, int64 | 1,287.2 | 446.2 | 2.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 3,600.0 | 2.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,783.4 | 616.9 | 2.89× faster |
| Arguments: interp period | 512 elements | 9,285.8 | 3,205.1 | 2.90× faster |
| Output reuse: std | 512 × 3, float64 | 13,963.7 | 4,817.6 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,550.0 | 2,600.0 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,550.0 | 2,600.0 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| arange | 1,024 elements | 555.9 | 190.7 | 2.92× faster |
| divmod | 3 elements | 540.0 | 185.2 | 2.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 554.1 | 189.7 | 2.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,250.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,350.0 | 799.9 | 2.94× faster |
| intp | scalar 1,024 | 184.8 | 62.9 | 2.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,200.0 | 2,450.0 | 2.94× faster |
| Output reuse: sin | 512 × 3, float64 | 5,891.0 | 2,001.9 | 2.94× faster |
| intp | scalar 3 | 187.3 | 63.4 | 2.95× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| stack | 1,024 elements | 1,797.2 | 607.2 | 2.96× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,046.1 | 3,055.3 | 2.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,333.9 | 450.5 | 2.96× faster |
| int64 | scalar 1,024 | 186.8 | 62.9 | 2.97× faster |
| int64 | scalar 3 | 185.8 | 62.4 | 2.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,025.0 | 680.0 | 2.98× faster |
| array equal | 3 elements | 795.3 | 266.8 | 2.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,835.0 | 615.0 | 2.98× faster |
| flatnonzero | 3 elements | 719.8 | 240.8 | 2.99× faster |
| where(condition): 2d | 512 × 2 | 4,155.0 | 1,390.0 | 2.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,700.5 | 900.0 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,196.6 | 728.9 | 3.01× faster |
| outer | 1,024 elements | 6,292.3 | 2,085.6 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,600.0 | 4,500.0 | 3.02× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,900.0 | 3,600.0 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,900.0 | 3,600.0 | 3.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,900.0 | 2,600.0 | 3.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,650.0 | 1,200.0 | 3.04× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 579.1 | 189.7 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 5,200.0 | 3.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,650.5 | 2,500.0 | 3.06× faster |
| Output reuse: greater equal | 8 × 3, float64 | 489.3 | 159.8 | 3.06× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,450.0 | 800.0 | 3.06× faster |
| random.randint | 1,024 elements | 8,291.4 | 2,703.5 | 3.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,300.0 | 1,400.0 | 3.07× faster |
| trace | 32 × 32 | 708.9 | 230.8 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.0 | 4,100.0 | 3.07× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,198.1 | 389.4 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,000.0 | 2,600.0 | 3.08× faster |
| positive | 1,024 elements | 568.5 | 184.4 | 3.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,600.0 | 4,400.0 | 3.09× faster |
| Output reuse: clip | 8 × 3, float64 | 1,342.9 | 434.3 | 3.09× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,969.0 | 1,283.0 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| trace | 1 × 3 | 737.3 | 237.3 | 3.11× faster |
| Arguments: take clip | 8 × 3, float64 | 838.7 | 269.6 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: take wrap | 8 × 3, float64 | 808.7 | 259.6 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 5,100.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,750.0 | 1,200.0 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,500.0 | 800.0 | 3.12× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 359.1 | 114.4 | 3.14× faster |
| Arguments: std correction | 512 × 3, float64 | 14,537.8 | 4,627.9 | 3.14× faster |
| in-place mod | 1,024 elements | 2,196.0 | 699.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: index range | 8 × 3, float64 | 1,318.0 | 419.3 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 3,950.0 | 3.16× faster |
| Output reuse: right shift | 512 × 3, int64 | 853.7 | 269.6 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,500.0 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,110.0 | 350.0 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.5 | 1,400.0 | 3.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| integer mod | 1,024 elements, int64 | 1,524.8 | 479.2 | 3.18× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,598.3 | 2,386.3 | 3.18× faster |
| Array protocol: repr | 1,024 int64 elements | 16,719.0 | 5,241.5 | 3.19× faster |
| Output reuse: stack | 8 × 3, float64 | 1,657.5 | 519.2 | 3.19× faster |
| diff | 3 elements | 1,283.3 | 401.6 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,015.0 | 630.0 | 3.20× faster |
| broadcast arrays | 3 elements | 876.2 | 273.8 | 3.20× faster |
| ones | 1,024 elements | 771.9 | 240.2 | 3.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,250.0 | 700.0 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,300.0 | 3,200.0 | 3.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,900.0 | 900.0 | 3.22× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,149.9 | 5,000.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| argmax | 1,024 elements | 1,040.1 | 321.2 | 3.24× faster |
| Output reuse: round | 512 × 3, float64 | 873.7 | 269.6 | 3.24× faster |
| matmul | 3 elements | 436.2 | 134.4 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 570.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| Array method: sum | 1,024 elements | 526.7 | 161.3 | 3.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,930.0 | 590.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| random.rand | 3 elements | 432.3 | 132.0 | 3.27× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,950.0 | 900.0 | 3.28× faster |
| Output reuse: argmax | 8 × 3, float64 | 818.7 | 249.6 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,550.0 | 2,300.0 | 3.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,450.5 | 1,050.0 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 438.8 | 133.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,550.0 | 4,400.0 | 3.31× faster |
| ravel multi index | 3 elements | 562.0 | 169.8 | 3.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,650.0 | 1,100.0 | 3.32× faster |
| Arguments: searchsorted right | 512 elements | 828.7 | 249.6 | 3.32× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,727.6 | 4,423.2 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| ix  | 1,024 elements | 1,608.9 | 481.5 | 3.34× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,068.3 | 319.5 | 3.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,840.0 | 550.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,350.0 | 1,300.0 | 3.35× faster |
| Arguments: full like shape | 8 × 3, float64 | 818.8 | 244.6 | 3.35× faster |
| isneginf | 1,024 elements | 1,034.1 | 308.7 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,003.5 | 299.5 | 3.35× faster |
| all | 1,024 elements | 1,247.1 | 371.4 | 3.36× faster |
| Array method: prod | 1,024 elements | 1,422.0 | 421.8 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| stack | 3 elements | 1,277.0 | 377.7 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,802.4 | 4,373.3 | 3.38× faster |
| cumprod | 1,024 elements | 3,742.0 | 1,104.8 | 3.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 900.0 | 3.39× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 948.5 | 279.6 | 3.39× faster |
| frombuffer.offset | 3 elements | 388.9 | 114.5 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| linspace: dtype=float64 | 512 samples | 3,030.0 | 890.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,150.0 | 2,100.0 | 3.40× faster |
| nanmax | 1,024 elements, finite/NaN | 1,798.9 | 527.5 | 3.41× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,810.0 | 530.0 | 3.42× faster |
| Array method: any | 1,024 elements | 856.2 | 249.9 | 3.43× faster |
| log10 | 1,024 elements | 5,089.4 | 1,478.2 | 3.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,562.3 | 453.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,520.0 | 440.0 | 3.45× faster |
| integer remainder | 1,024 elements, int64 | 1,542.3 | 443.7 | 3.48× faster |
| ix  | 3 elements | 1,601.6 | 460.7 | 3.48× faster |
| moveaxis | 16 × 64 | 1,930.7 | 554.0 | 3.49× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 511.6 | 146.7 | 3.49× faster |
| fliplr | 1,024 elements | 282.2 | 80.9 | 3.49× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,675.0 | 480.0 | 3.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 516.4 | 147.9 | 3.49× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 700.5 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 1,600.0 | 3.50× faster |
| Arguments: searchsorted right | 8 elements | 803.7 | 229.6 | 3.50× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 738.9 | 209.7 | 3.52× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 534.8 | 151.4 | 3.53× faster |
| 2D vector addition | indexed row, tuple as left operand | 514.4 | 145.5 | 3.54× faster |
| Output reuse: var | 512 × 3, float64 | 12,336.2 | 3,479.6 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,000.0 | 3.55× faster |
| broadcast arrays | 1,024 elements | 864.7 | 241.8 | 3.58× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 529.0 | 147.7 | 3.58× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,897.1 | 529.2 | 3.58× faster |
| nonzero | 1,024 elements | 2,017.2 | 562.5 | 3.59× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,661.4 | 1,577.5 | 3.59× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,362.9 | 379.4 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.6 | 144.8 | 3.60× faster |
| moveaxis | 1 × 3 | 1,979.7 | 550.5 | 3.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D vector addition | indexed row, tuple as right operand | 520.6 | 144.5 | 3.60× faster |
| remainder | 1,024 elements | 4,280.7 | 1,187.7 | 3.60× faster |
| matmul | 1,024 elements | 774.1 | 214.7 | 3.61× faster |
| diff | 1,024 elements | 1,611.0 | 445.6 | 3.62× faster |
| deg2rad | 1,024 elements | 1,024.6 | 283.2 | 3.62× faster |
| radians | 1,024 elements | 1,039.4 | 287.2 | 3.62× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 579.1 | 159.8 | 3.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,900.0 | 800.0 | 3.62× faster |
| identity | 32 × 32 | 1,322.3 | 364.7 | 3.63× faster |
| Output reuse: left shift | 8 × 3, int64 | 579.1 | 159.7 | 3.63× faster |
| 3D vector addition | indexed row, tuple as left operand | 534.9 | 147.5 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 517.5 | 142.2 | 3.64× faster |
| squared distance | 1,024 elements | 1,165.2 | 319.4 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 529.7 | 145.1 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 499.5 | 136.8 | 3.65× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,400.0 | 2,300.0 | 3.65× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 523.9 | 143.4 | 3.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 4,200.0 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 537.6 | 146.5 | 3.67× faster |
| mod | 1,024 elements | 4,333.0 | 1,180.4 | 3.67× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,068.8 | 1,108.3 | 3.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 535.3 | 145.8 | 3.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,910.0 | 520.0 | 3.67× faster |
| fromiter | 1,024 elements | 13,211.1 | 3,595.7 | 3.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,467.7 | 399.4 | 3.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,467.7 | 399.4 | 3.67× faster |
| vecdot | 3 elements | 351.2 | 95.4 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,050.0 | 1,100.0 | 3.68× faster |
| ones like | 1,024 elements | 908.7 | 246.3 | 3.69× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,550.0 | 420.0 | 3.69× faster |
| broadcast shapes | 3 elements | 872.7 | 236.3 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 538.9 | 145.9 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.8 | 143.1 | 3.70× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,113.7 | 1,108.3 | 3.71× faster |
| frombuffer.offset | 1,024 elements | 421.3 | 113.5 | 3.71× faster |
| linspace: dtype=int64 | 512 samples | 3,605.0 | 970.0 | 3.72× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,107.2 | 1,367.9 | 3.73× faster |
| linalg.norm | 1,024 elements | 1,078.8 | 288.8 | 3.74× faster |
| Array method: sum | 3 elements | 368.5 | 98.6 | 3.74× faster |
| hstack | 1,024 elements | 1,210.7 | 323.7 | 3.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| full like | 3 elements | 531.5 | 140.9 | 3.77× faster |
| Arguments: fromiter count | 512 Python integers | 7,533.5 | 1,996.9 | 3.77× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,146.7 | 569.0 | 3.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 480.0 | 3.79× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,300.0 | 2,700.0 | 3.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,300.0 | 3.85× faster |
| linspace: retstep=True | 512 samples | 2,810.0 | 730.0 | 3.85× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,050.0 | 2,600.0 | 3.87× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,091.9 | 539.2 | 3.88× faster |
| where | 3 elements | 493.2 | 127.1 | 3.88× faster |
| Output reuse: round | 8 × 3, float64 | 698.9 | 179.8 | 3.89× faster |
| take | 3 elements | 596.5 | 153.4 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,748.1 | 1,987.0 | 3.90× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: argmin | 8 × 3, float64 | 818.7 | 209.7 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 1,100.0 | 3.91× faster |
| where | 1,024 elements | 1,060.1 | 271.0 | 3.91× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,129.1 | 1,822.3 | 3.91× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,490.0 | 380.0 | 3.92× faster |
| integer operator.matmul | 3 elements, int64 | 471.0 | 120.1 | 3.92× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,058.3 | 269.6 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,600.0 | 2,700.0 | 3.93× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 430.2 | 109.2 | 3.94× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,437.9 | 364.4 | 3.95× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,308.0 | 329.5 | 3.97× faster |
| linspace: endpoint=False | 512 samples | 2,630.0 | 660.0 | 3.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 441.9 | 110.8 | 3.99× faster |
| integer divide | 3 elements, int64 | 520.3 | 130.4 | 3.99× faster |
| linspace: dtype=bool | 512 samples | 3,395.0 | 850.0 | 3.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 600.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,360.0 | 340.0 | 4.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 958.5 | 239.6 | 4.00× faster |
| integer true divide | 3 elements, int64 | 524.9 | 130.7 | 4.02× faster |
| 2D vector addition | existing row, tuple as left operand | 445.0 | 110.4 | 4.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.0 | 1,300.0 | 4.04× faster |
| meshgrid | two 32-element vectors | 7,704.0 | 1,907.3 | 4.04× faster |
| broadcast to | 1,024 elements | 1,537.1 | 380.2 | 4.04× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,023.8 | 993.5 | 4.05× faster |
| zeros like: dtype=bool | 8 elements | 770.0 | 190.0 | 4.05× faster |
| Output reuse: mean | 512 × 3, float64 | 6,030.8 | 1,487.7 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 445.6 | 109.8 | 4.06× faster |
| identity | 2 × 2 | 1,030.6 | 253.8 | 4.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,400.0 | 4.07× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 446.7 | 109.7 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| flatnonzero | 1,024 elements | 2,524.2 | 617.4 | 4.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D vector subtraction | existing row, tuple as right operand | 442.2 | 107.5 | 4.11× faster |
| 2D vector addition | existing row, tuple as right operand | 445.7 | 108.0 | 4.13× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,123.7 | 998.4 | 4.13× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,860.0 | 450.0 | 4.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 458.3 | 110.8 | 4.14× faster |
| 3D vector addition | existing row, tuple as left operand | 456.3 | 110.2 | 4.14× faster |
| broadcast shapes | 1,024 elements | 878.2 | 211.8 | 4.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 460.7 | 111.1 | 4.15× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,657.5 | 399.3 | 4.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 447.0 | 107.6 | 4.15× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 180.0 | 4.17× faster |
| expand dims | 3 elements | 1,171.4 | 280.7 | 4.17× faster |
| interp | 3 elements | 492.8 | 118.0 | 4.18× faster |
| broadcast to | 3 elements | 1,550.1 | 369.7 | 4.19× faster |
| zeros like: dtype=float | 8 elements | 755.0 | 180.0 | 4.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,000.0 | 4.20× faster |
| Array method: all | 3 elements | 606.2 | 143.8 | 4.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,580.0 | 610.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.2 | 104.2 | 4.23× faster |
| rad2deg | 1,024 elements | 1,031.0 | 242.4 | 4.25× faster |
| degrees | 1,024 elements | 1,028.5 | 241.7 | 4.26× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,318.0 | 309.5 | 4.26× faster |
| full | 3 elements | 417.1 | 97.9 | 4.26× faster |
| integer operator.true divide | 3 elements, int64 | 548.0 | 128.4 | 4.27× faster |
| 3D vector addition | existing row, tuple as right operand | 462.4 | 108.2 | 4.27× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,710.0 | 400.0 | 4.28× faster |
| bincount | 1,024 elements | 1,234.4 | 287.2 | 4.30× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,353.1 | 3,334.9 | 4.30× faster |
| 3D vector subtraction | existing row, tuple as right operand | 464.4 | 107.9 | 4.30× faster |
| unique: return index | 512 elements | 7,580.1 | 1,760.0 | 4.31× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,092.2 | 1,178.2 | 4.32× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,950.5 | 2,300.0 | 4.33× faster |
| meshgrid | two 3-element vectors | 7,246.4 | 1,668.0 | 4.34× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,432.8 | 329.5 | 4.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.5 | 108.9 | 4.36× faster |
| cumsum | 1,024 elements | 3,772.6 | 865.7 | 4.36× faster |
| repeat | 3 elements | 616.9 | 141.4 | 4.36× faster |
| isposinf | 1,024 elements | 1,349.3 | 309.2 | 4.36× faster |
| split | 1,024 elements | 4,622.3 | 1,057.5 | 4.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,170.1 | 6,665.0 | 4.38× faster |
| rollaxis | 16 × 64 | 498.5 | 113.9 | 4.38× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,138.3 | 259.6 | 4.38× faster |
| interp | 1,024 elements | 3,053.9 | 696.2 | 4.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,100.0 | 2,300.0 | 4.39× faster |
| rollaxis | 1 × 3 | 496.5 | 112.9 | 4.40× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,360.0 | 6,435.1 | 4.41× faster |
| operator.matmul | 3 elements | 442.1 | 99.9 | 4.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,125.0 | 480.0 | 4.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| Arguments: var correction | 512 × 3, float64 | 14,228.3 | 3,195.1 | 4.45× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,467.7 | 329.5 | 4.45× faster |
| Output reuse: stack | 512 × 3, float64 | 4,812.7 | 1,078.4 | 4.46× faster |
| array split | 1,024 elements | 4,199.7 | 936.6 | 4.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,050.0 | 900.0 | 4.50× faster |
| array split | 3 elements | 3,647.7 | 810.3 | 4.50× faster |
| interp.unordered | 3 elements | 473.3 | 105.0 | 4.51× faster |
| split | 3 elements | 4,124.7 | 914.7 | 4.51× faster |
| vecdot | 1,024 elements | 721.3 | 159.9 | 4.51× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,210.1 | 6,025.1 | 4.52× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,507.8 | 3,205.1 | 4.53× faster |
| ptp | 1,024 elements | 1,465.2 | 323.2 | 4.53× faster |
| dot | 1,024 elements | 685.4 | 151.1 | 4.54× faster |
| expand dims | 1,024 elements | 1,154.5 | 253.8 | 4.55× faster |
| zeros like: dtype=int | 512 elements | 910.0 | 200.0 | 4.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,300.0 | 2,700.0 | 4.56× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,237.0 | 1,148.2 | 4.56× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,050.0 | 2,200.0 | 4.57× faster |
| round | 1,024 elements | 822.5 | 179.8 | 4.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,417.8 | 309.5 | 4.58× faster |
| distance | 1,024 elements | 1,610.5 | 350.6 | 4.59× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 489.4 | 105.4 | 4.64× faster |
| array | 1,024 elements | 17,560.4 | 3,758.3 | 4.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 9,000.0 | 1,900.0 | 4.74× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,180.0 | 460.0 | 4.74× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,466.2 | 519.2 | 4.75× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,095.0 | 440.0 | 4.76× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,915.1 | 5,435.0 | 4.77× faster |
| operator.matmul | 1,024 elements | 868.7 | 181.8 | 4.78× faster |
| around | 1,024 elements | 876.2 | 182.4 | 4.80× faster |
| prod | 1,024 elements | 1,893.3 | 393.6 | 4.81× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 965.0 | 200.0 | 4.83× faster |
| Array protocol: reversed | 1,024 int64 elements | 23,352.9 | 4,831.7 | 4.83× faster |
| squared length | 1,024 elements | 715.7 | 148.0 | 4.84× faster |
| zeros like: dtype=bool | 512 elements | 920.0 | 190.0 | 4.84× faster |
| std | 1,024 elements | 5,568.9 | 1,150.0 | 4.84× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,453.2 | 918.6 | 4.85× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,089.2 | 1,452.8 | 4.88× faster |
| inner | 1,024 elements | 761.8 | 155.9 | 4.89× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,130.0 | 435.0 | 4.90× faster |
| Output reuse: amax | 512 × 3, float64 | 8,537.0 | 1,737.4 | 4.91× faster |
| Arguments: index memoryview | 8 × 3, float64 | 983.5 | 199.7 | 4.92× faster |
| Output reuse: take | 512 × 3, float64 | 1,932.1 | 389.4 | 4.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.1 | 1,350.0 | 4.96× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,910.0 | 580.0 | 5.02× faster |
| Array protocol: iter | 1,024 int64 elements | 23,829.2 | 4,720.7 | 5.05× faster |
| Output reuse: logical xor | 8 × 3, float64 | 908.6 | 179.7 | 5.06× faster |
| Array method: mean | 1,024 elements | 1,510.4 | 298.4 | 5.06× faster |
| argwhere | 1,024 elements | 3,213.6 | 632.9 | 5.08× faster |
| inner | 3 elements | 404.1 | 79.4 | 5.09× faster |
| clip | 1,024 elements | 1,679.7 | 327.9 | 5.12× faster |
| Output reuse: sum | 8 × 3, float64 | 1,178.2 | 229.7 | 5.13× faster |
| 2D vector cross product | pre-existing rows | 355.5 | 69.3 | 5.13× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,820.7 | 549.2 | 5.14× faster |
| argmin | 3 elements | 668.9 | 129.4 | 5.17× faster |
| Output reuse: prod | 512 × 3, float64 | 4,353.3 | 838.7 | 5.19× faster |
| Output reuse: logical and | 8 × 3, float64 | 933.6 | 179.7 | 5.20× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,722.8 | 908.6 | 5.20× faster |
| diagflat | 32 elements | 2,419.8 | 465.1 | 5.20× faster |
| dot | 3 elements | 361.9 | 69.0 | 5.24× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,435.0 | 460.0 | 5.29× faster |
| 2D vector dot product | pre-existing rows | 363.2 | 68.5 | 5.30× faster |
| amin | 1,024 elements | 994.2 | 184.9 | 5.38× faster |
| Output reuse: prod | 8 × 3, float64 | 1,188.2 | 219.7 | 5.41× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,732.4 | 319.5 | 5.42× faster |
| Output reuse: amax | 8 × 3, float64 | 1,248.1 | 229.7 | 5.43× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,712.8 | 863.7 | 5.46× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,917.1 | 349.4 | 5.49× faster |
| amax | 1,024 elements | 1,014.2 | 184.7 | 5.49× faster |
| Output reuse: any | 8 × 3, float64 | 1,372.9 | 249.6 | 5.50× faster |
| hstack | 3 elements | 904.2 | 163.3 | 5.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,100.0 | 5.55× faster |
| zeros like: dtype=float | 512 elements | 1,070.0 | 190.0 | 5.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,732.4 | 304.6 | 5.69× faster |
| determinant | 32 × 32 | 5,696.7 | 999.5 | 5.70× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,565.0 | 450.0 | 5.70× faster |
| linalg.det | 32 × 32 | 5,677.9 | 996.0 | 5.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.0 | 1,100.0 | 5.73× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,832.1 | 319.5 | 5.73× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,757.7 | 828.7 | 5.74× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,526.1 | 439.3 | 5.75× faster |
| random.uniform | 3 elements | 1,023.6 | 177.9 | 5.75× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,200.0 | 2,100.0 | 5.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,100.0 | 5.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,100.0 | 5.82× faster |
| squared length | 3 elements | 390.0 | 66.4 | 5.87× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,352.9 | 229.6 | 5.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,003.4 | 169.8 | 5.91× faster |
| argmax | 3 elements | 655.4 | 110.9 | 5.91× faster |
| ravel multi index | 1,024 elements | 3,622.2 | 612.4 | 5.91× faster |
| Output reuse: take | 8 × 3, float64 | 1,068.3 | 179.7 | 5.94× faster |
| 2D vector squared length | pre-existing rows | 387.7 | 65.2 | 5.95× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,440.1 | 410.0 | 5.95× faster |
| 3D vector dot product | pre-existing rows | 411.4 | 69.1 | 5.95× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,630.0 | 440.0 | 5.98× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,792.3 | 299.6 | 5.98× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,920.1 | 2,490.0 | 5.99× faster |
| allclose | 1,024 elements | 11,353.7 | 1,894.3 | 5.99× faster |
| 3D vector squared length | pre-existing rows | 396.8 | 66.2 | 5.99× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,004.3 | 1,168.2 | 6.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,677.4 | 279.6 | 6.00× faster |
| diagflat | 3 elements | 2,158.0 | 359.7 | 6.00× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,979.4 | 1,163.3 | 6.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,710.0 | 1,440.0 | 6.05× faster |
| isclose | 1,024 elements | 9,724.7 | 1,605.0 | 6.06× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,153.3 | 189.7 | 6.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,096.1 | 1,482.7 | 6.13× faster |
| unique: return index | 8 elements | 2,530.0 | 410.0 | 6.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,100.0 | 6.18× faster |
| Output reuse: isneginf | 8 × 3, float64 | 933.5 | 149.8 | 6.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,230.1 | 1,470.0 | 6.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,580.0 | 1,520.0 | 6.30× faster |
| Arguments: unique options | 512 elements | 15,551.2 | 2,466.3 | 6.31× faster |
| tile | 1,024 elements | 2,096.1 | 332.2 | 6.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,140.0 | 180.0 | 6.33× faster |
| ones | 3 elements | 558.0 | 88.1 | 6.33× faster |
| ones like | 3 elements | 659.4 | 103.9 | 6.35× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,610.0 | 410.0 | 6.37× faster |
| sum | 1,024 elements | 1,040.9 | 163.2 | 6.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,850.0 | 1,700.0 | 6.38× faster |
| Array protocol: contains | 1,024 int64 elements | 1,076.8 | 168.1 | 6.41× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,900.0 | 1,700.0 | 6.41× faster |
| Output reuse: all | 8 × 3, float64 | 1,347.9 | 209.7 | 6.43× faster |
| Output reuse: amin | 8 × 3, float64 | 1,412.9 | 219.7 | 6.43× faster |
| outer | 3 elements | 1,109.5 | 172.3 | 6.44× faster |
| Array method: mean | 3 elements | 1,433.0 | 219.9 | 6.52× faster |
| searchsorted | 3 elements | 542.0 | 82.9 | 6.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| isneginf | 3 elements | 802.8 | 122.4 | 6.56× faster |
| linspace: dtype=int64 | 8 samples | 3,000.0 | 450.0 | 6.67× faster |
| argsort | 3 elements, non-monotonic | 756.3 | 113.4 | 6.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 1,000.0 | 6.70× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,355.0 | 200.0 | 6.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 900.0 | 6.78× faster |
| ptp | 3 elements | 1,259.9 | 185.3 | 6.80× faster |
| zeros like | 1,024 elements | 898.7 | 131.5 | 6.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,980.0 | 1,895.0 | 6.85× faster |
| Output reuse: amin | 512 × 3, float64 | 8,527.0 | 1,238.1 | 6.89× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,447.7 | 209.7 | 6.90× faster |
| linspace: retstep=True | 8 samples | 2,445.0 | 350.0 | 6.99× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,300.0 | 900.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 900.0 | 7.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 950.0 | 7.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| linspace: dtype=float64 | 8 samples | 2,840.0 | 400.0 | 7.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 900.0 | 7.11× faster |
| linspace: dtype=bool | 8 samples | 2,845.0 | 400.0 | 7.11× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 800.0 | 7.12× faster |
| linspace: endpoint=False | 8 samples | 2,285.0 | 320.0 | 7.14× faster |
| around | 3 elements | 736.2 | 103.0 | 7.15× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,955.0 | 410.0 | 7.21× faster |
| round | 3 elements | 666.7 | 92.3 | 7.22× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,360.0 | 180.0 | 7.56× faster |
| zeros like | 3 elements | 686.8 | 90.4 | 7.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,130.0 | 280.0 | 7.61× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,148.2 | 149.8 | 7.66× faster |
| fabs | 1,024 elements | 1,809.4 | 235.3 | 7.69× faster |
| any | 1,024 elements | 1,280.3 | 165.3 | 7.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,075.1 | 3,490.0 | 7.76× faster |
| indices | 2 × 2 | 1,412.7 | 179.8 | 7.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.5 | 900.0 | 7.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,737.4 | 219.6 | 7.91× faster |
| prod | 3 elements | 900.7 | 112.9 | 7.98× faster |
| interp.unordered | 1,024 elements | 35,854.2 | 4,467.8 | 8.03× faster |
| any | 3 elements | 1,137.5 | 141.4 | 8.04× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,450.0 | 800.0 | 8.06× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,857.2 | 229.6 | 8.09× faster |
| argmin | 1,024 elements | 1,313.8 | 162.4 | 8.09× faster |
| linspace | 1,024 elements | 3,268.3 | 403.5 | 8.10× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,070.1 | 1,490.0 | 8.10× faster |
| nansum | 1,024 elements, finite/NaN | 4,090.3 | 504.0 | 8.12× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 23,910.0 | 2,940.0 | 8.13× faster |
| isposinf | 3 elements | 987.6 | 119.9 | 8.24× faster |
| cumprod | 3 elements | 920.5 | 111.6 | 8.25× faster |
| cumsum | 3 elements | 996.6 | 120.4 | 8.28× faster |
| Arguments: interp period | 8 elements | 6,040.8 | 718.9 | 8.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,260.0 | 2,990.0 | 8.45× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 180.0 | 8.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,275.0 | 2,970.0 | 8.51× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,850.0 | 800.0 | 8.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,610.1 | 2,960.0 | 8.65× faster |
| amin | 3 elements | 882.0 | 101.5 | 8.69× faster |
| interp.periodic | 3 elements | 5,123.6 | 588.8 | 8.70× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,200.1 | 3,120.0 | 8.72× faster |
| 2D vector squared distance | pre-existing rows | 615.3 | 70.4 | 8.74× faster |
| amax | 3 elements | 893.3 | 101.9 | 8.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,515.0 | 3,010.0 | 8.81× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,120.0 | 240.0 | 8.83× faster |
| 3D vector squared distance | pre-existing rows | 622.0 | 69.9 | 8.90× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,645.1 | 2,990.0 | 8.91× faster |
| squared distance | 3 elements | 623.9 | 69.8 | 8.94× faster |
| sum | 3 elements | 962.1 | 106.4 | 9.04× faster |
| mean | 1,024 elements | 1,756.9 | 190.3 | 9.23× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,461.2 | 264.6 | 9.30× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,760.8 | 1,788.3 | 9.37× faster |
| clip | 3 elements | 1,351.5 | 142.7 | 9.47× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,987.0 | 209.7 | 9.48× faster |
| 2D vector length (norm) | pre-existing rows | 705.4 | 74.3 | 9.49× faster |
| Output reuse: mean | 8 × 3, float64 | 2,206.6 | 229.7 | 9.61× faster |
| cross | 1,024 × 3 | 15,299.7 | 1,585.1 | 9.65× faster |
| mean | 3 elements | 1,540.1 | 158.4 | 9.72× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,646.0 | 269.6 | 9.81× faster |
| 3D vector length (norm) | pre-existing rows | 731.7 | 74.3 | 9.85× faster |
| linalg.norm | 3 elements | 742.3 | 75.0 | 9.90× faster |
| roll | 1,024 elements | 4,220.2 | 420.1 | 10.05× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,907.1 | 189.7 | 10.05× faster |
| distance | 3 elements | 1,006.5 | 99.3 | 10.14× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,825.0 | 180.0 | 10.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,635.0 | 750.0 | 10.18× faster |
| 2D vector distance | pre-existing rows | 1,016.8 | 99.5 | 10.22× faster |
| 3D vector distance | pre-existing rows | 1,014.1 | 99.1 | 10.23× faster |
| all | 3 elements | 1,093.9 | 106.0 | 10.32× faster |
| Output reuse: any | 512 × 3, float64 | 4,942.5 | 469.3 | 10.53× faster |
| random.randint | 3 elements | 2,494.1 | 230.4 | 10.83× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,317.1 | 1,485.6 | 10.98× faster |
| Output reuse: all | 512 × 3, float64 | 5,960.9 | 519.2 | 11.48× faster |
| nansum | 3 elements, finite/NaN | 2,169.0 | 187.8 | 11.55× faster |
| Arguments: unique equal nan | 8 elements | 4,857.6 | 419.4 | 11.58× faster |
| linalg.det | 3 × 3 | 1,427.2 | 122.1 | 11.69× faster |
| determinant | 3 × 3 | 1,429.5 | 122.0 | 11.72× faster |
| Output reuse: std | 8 × 3, float64 | 5,112.2 | 434.3 | 11.77× faster |
| unique: return counts | 8 elements | 4,495.0 | 380.0 | 11.83× faster |
| tile | 3 elements | 1,820.8 | 144.4 | 12.61× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,820.1 | 2,190.0 | 12.70× faster |
| normalize | 3 elements | 1,127.4 | 88.5 | 12.74× faster |
| Arguments: var correction | 8 × 3, float64 | 4,847.7 | 379.4 | 12.78× faster |
| 2D vector normalization | pre-existing rows | 1,156.8 | 90.1 | 12.84× faster |
| 3D vector normalization | pre-existing rows | 1,156.1 | 89.4 | 12.93× faster |
| Output reuse: var | 8 × 3, float64 | 5,152.2 | 389.4 | 13.23× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,080.0 | 530.0 | 13.36× faster |
| argwhere | 3 elements | 1,508.5 | 111.5 | 13.53× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,930.1 | 2,200.0 | 13.60× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,212.0 | 379.4 | 13.74× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,860.0 | 2,190.0 | 14.09× faster |
| linspace | 3 elements | 2,401.6 | 169.5 | 14.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,945.1 | 560.0 | 14.19× faster |
| roll | 3 elements | 3,930.9 | 275.8 | 14.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,755.1 | 1,840.0 | 14.54× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,990.1 | 1,845.0 | 14.63× faster |
| nanmax | 3 elements, finite/NaN | 1,682.0 | 114.4 | 14.70× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,500.0 | 1,845.0 | 14.91× faster |
| nanmin | 3 elements, finite/NaN | 1,733.9 | 114.4 | 15.16× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,645.0 | 1,820.0 | 15.19× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,440.0 | 1,800.0 | 15.24× faster |
| Arguments: unique options | 8 elements | 8,207.4 | 534.1 | 15.37× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,451.7 | 349.4 | 15.60× faster |
| Array protocol: contains | 3 int64 elements | 998.1 | 62.6 | 15.94× faster |
| Arguments: std correction | 8 × 3, float64 | 5,366.8 | 329.5 | 16.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 22,615.1 | 1,380.0 | 16.39× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,606.4 | 339.5 | 16.51× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,210.1 | 1,460.1 | 17.27× faster |
| unique | 1,024 elements | 7,565.8 | 429.9 | 17.60× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,120.1 | 1,400.0 | 17.94× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,321.9 | 289.6 | 18.38× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,495.1 | 1,370.0 | 18.61× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 27,301.0 | 1,400.0 | 19.50× faster |
| unique | 3 elements | 4,444.0 | 210.0 | 21.16× faster |
| std | 3 elements | 4,819.1 | 224.8 | 21.44× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,285.1 | 718.9 | 22.65× faster |
| unique: axis=0, return index | 8 × 2 | 14,555.1 | 470.0 | 30.97× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,080.9 | 604.1 | 31.59× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,420.0 | 630.0 | 32.41× faster |
| isclose | 3 elements | 7,990.2 | 242.8 | 32.91× faster |
| unique: axis=0, return counts | 8 × 2 | 16,505.1 | 480.0 | 34.39× faster |
| unique: axis=0, return counts | 512 × 2 | 135,135.3 | 3,690.0 | 36.62× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 145,800.3 | 3,960.0 | 36.82× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,547.5 | 4,992.3 | 38.37× faster |
| unique: axis=0, return index | 512 × 2 | 138,650.3 | 3,350.0 | 41.39× faster |
| allclose | 3 elements | 9,225.6 | 137.9 | 66.90× faster |
| 3D vector cross product | pre-existing rows | 10,419.7 | 91.9 | 113.38× faster |
| cross | 3 elements | 10,321.4 | 90.6 | 113.92× faster |
| Array protocol: repr | 3 int64 elements | 12,313.0 | 102.0 | 120.72× faster |
| coplanar | 4 points | 12,521.4 | 54.5 | 229.75× faster |
| coplanar | 1,024 points | 648,137.1 | 876.6 | 739.38× faster |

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

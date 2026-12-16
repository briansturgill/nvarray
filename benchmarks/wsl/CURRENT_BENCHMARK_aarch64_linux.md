# nvarray full benchmark (aarch64, linux)

**2026-12-16 02:26 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1984/1997**
Median nvarray vs NumPy: **2.23× faster** · Average nvarray vs NumPy: **3.81× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 149.0 | 168.8 | 1.13× slower |
| Array method: transpose **NumPy wins** | 1,024 elements | 164.6 | 171.6 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 57.1 | 58.6 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.1 | 58.6 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 57.1 | 58.1 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.1 | 59.1 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.0 | 51.4 | 1.01× slower |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 800.0 | same speed |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 700.0 | 700.0 | same speed |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 700.0 | 700.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.1 | 51.1 | same speed |
| Arguments: astype copy | 8 × 3, float64 | 158.9 | 158.9 | same speed |
| Array method: tolist | 3 elements | 120.3 | 117.3 | 1.03× faster |
| Array method: transpose | 3 elements | 176.0 | 170.1 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 197.4 | 188.0 | 1.05× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 950.5 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 82,511.8 | 78,330.4 | 1.05× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 127.3 | 120.8 | 1.05× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 850.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,809.5 | 65,372.5 | 1.07× faster |
| Array method: tolist | 1,024 elements | 15,443.7 | 14,459.3 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 148.9 | 139.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 148.9 | 139.0 | 1.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,700.0 | 2,500.0 | 1.08× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 89.9 | 82.1 | 1.10× faster |
| in-place power | 1,024 elements | 1,092.0 | 993.0 | 1.10× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,682.2 | 61,170.2 | 1.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 900.0 | 1.11× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 178.7 | 158.9 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 800.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 800.0 | 1.12× faster |
| in-place floor divide | 3 elements | 894.0 | 794.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 187.5 | 165.6 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,033.0 | 909.8 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,286.2 | 48,553.9 | 1.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 950.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,208.1 | 1,037.6 | 1.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 1,200.0 | 1.17× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,400.0 | 7,200.0 | 1.17× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,170.0 | 9,565.0 | 1.17× faster |
| in-place power | 3 elements | 695.0 | 595.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 254.9 | 217.6 | 1.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 850.0 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 188.6 | 158.9 | 1.19× faster |
| Output reuse: isinf | 512 × 3, float64 | 426.9 | 357.4 | 1.19× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 750.0 | 1.20× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,240.0 | 9,320.0 | 1.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,400.0 | 2,800.0 | 1.21× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,335.0 | 9,330.0 | 1.21× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,161.6 | 953.1 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,200.0 | 1.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,600.0 | 1.23× faster |
| Output reuse: logical not | 8 × 3, float64 | 287.9 | 233.3 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,700.0 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,398.8 | 1,132.2 | 1.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,400.0 | 7,600.0 | 1.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,550.0 | 6,900.0 | 1.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 1,000.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 750.0 | 600.0 | 1.25× faster |
| concatenate | 3 elements | 375.6 | 299.6 | 1.25× faster |
| isinf | 1,024 elements | 308.5 | 245.4 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,900.0 | 1.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| fromiter | 1,024 elements | 13,149.4 | 10,320.0 | 1.27× faster |
| Array method: ravel | 1,024 elements | 105.9 | 83.1 | 1.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 900.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 700.0 | 1.29× faster |
| in-place mod | 3 elements | 894.0 | 695.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,184.0 | 1,688.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| Array method: reshape | 1,024 elements | 152.4 | 117.4 | 1.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,300.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 833.9 | 635.4 | 1.31× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| Array method: ravel | 3 elements | 106.7 | 81.2 | 1.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,900.0 | 1.32× faster |
| zeros | 1,024 elements | 181.1 | 136.9 | 1.32× faster |
| Output reuse: isfinite | 512 × 3, float64 | 486.5 | 367.3 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,131.6 | 852.4 | 1.33× faster |
| minimum | 1,024 elements | 404.8 | 304.2 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 800.0 | 600.0 | 1.33× faster |
| in-place bitwise or | 1,024 elements | 1,191.0 | 893.0 | 1.33× faster |
| maximum | 1,024 elements | 405.6 | 300.1 | 1.35× faster |
| Arguments: bincount weights | 512 elements | 824.0 | 605.6 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 446.8 | 327.6 | 1.36× faster |
| bincount | 3 elements | 216.6 | 158.5 | 1.37× faster |
| flip | 1,024 elements | 336.9 | 245.9 | 1.37× faster |
| frombuffer.writable | 1,024 elements | 168.4 | 122.7 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 3,200.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 799.9 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,300.0 | 1.38× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 2,600.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| concatenate | 1,024 elements | 591.8 | 425.8 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 2,300.0 | 1.39× faster |
| operator.floordiv | 1,024 elements | 1,102.7 | 791.7 | 1.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,500.0 | 1.40× faster |
| arange | 1,024 elements | 524.8 | 373.3 | 1.41× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 850.5 | 1.41× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 850.5 | 1.41× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 850.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,700.0 | 1.41× faster |
| count nonzero | 1,024 elements | 437.2 | 308.1 | 1.42× faster |
| in-place bitwise or | 3 elements | 992.0 | 695.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,000.0 | 699.9 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,436.1 | 5,182.5 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,600.0 | 1.44× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 357.4 | 248.2 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 900.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 900.0 | 1.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,900.0 | 1.45× faster |
| unique | 1,024 elements | 7,297.0 | 5,031.4 | 1.45× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 605.6 | 417.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 2,400.0 | 1.46× faster |
| Output reuse: exp | 8 × 3, float64 | 347.5 | 238.2 | 1.46× faster |
| nvarray | 3 elements | 120.2 | 82.0 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 436.8 | 297.8 | 1.47× faster |
| integer equal | 1,024 elements, int64 | 371.5 | 252.4 | 1.47× faster |
| Output reuse: maximum | 512 × 3, float64 | 774.4 | 526.1 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 2,100.0 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 337.5 | 228.3 | 1.48× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,050.5 | 9,500.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,850.0 | 2,600.0 | 1.48× faster |
| frombuffer.writable | 3 elements | 172.4 | 116.3 | 1.48× faster |
| isnan | 1,024 elements | 315.0 | 211.7 | 1.49× faster |
| zeros | 3 elements | 121.1 | 81.0 | 1.50× faster |
| empty | 1,024 elements | 140.5 | 93.8 | 1.50× faster |
| var | 1,024 elements | 5,182.2 | 3,457.6 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 506.3 | 337.6 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,350.0 | 900.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,350.0 | 900.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 900.0 | 600.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,191.0 | 794.0 | 1.50× faster |
| in-place left shift | 3 elements | 894.0 | 596.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| Arguments: transpose axes | 512 × 3, float64 | 387.2 | 258.1 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 357.4 | 238.2 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 6,949.6 | 4,631.5 | 1.50× faster |
| true divide | 1,024 elements | 450.8 | 300.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,613.8 | 2,402.6 | 1.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,094.3 | 727.0 | 1.51× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,077.2 | 714.8 | 1.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 704.9 | 466.6 | 1.51× faster |
| atleast 2d | 1,024 elements | 333.4 | 220.6 | 1.51× faster |
| sqrt | 1,024 elements | 488.9 | 323.0 | 1.51× faster |
| divide | 1,024 elements | 455.4 | 300.6 | 1.51× faster |
| random.seed | seed value | 1,226.2 | 808.0 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,600.6 | 1,712.9 | 1.52× faster |
| integer remainder | 1,024 elements, int64 | 1,367.4 | 900.1 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,950.0 | 2,600.0 | 1.52× faster |
| empty | 3 elements | 117.0 | 77.0 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,103.5 | 4,671.1 | 1.52× faster |
| atleast 1d | 3 elements | 191.8 | 125.7 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,900.0 | 1.53× faster |
| where(condition): 1d | 8 elements | 290.0 | 190.0 | 1.53× faster |
| Output reuse: isinf | 8 × 3, float64 | 287.9 | 188.6 | 1.53× faster |
| var | 3 elements | 4,471.7 | 2,929.0 | 1.53× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 850.0 | 1.53× faster |
| Output reuse: square | 512 × 3, float64 | 516.2 | 337.5 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,494.3 | 976.1 | 1.53× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 714.8 | 466.6 | 1.53× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,150.0 | 750.0 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 685.0 | 446.7 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 456.7 | 297.8 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,920.0 | 3,860.0 | 1.53× faster |
| nvarray | 1,024 elements | 185.0 | 120.6 | 1.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,150.5 | 750.0 | 1.53× faster |
| multiply | 1,024 elements | 404.6 | 263.3 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,600.0 | 1.54× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 1,000.0 | 650.0 | 1.54× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 6,550.0 | 1.54× faster |
| Output reuse: ceil | 512 × 3, float64 | 506.3 | 327.7 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,550.0 | 1.55× faster |
| atleast 1d | 1,024 elements | 194.8 | 125.7 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 307.8 | 198.6 | 1.55× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,650.0 | 3,000.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 307.8 | 198.5 | 1.55× faster |
| Output reuse: degrees | 8 × 3, float64 | 307.8 | 198.5 | 1.55× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,525.8 | 981.5 | 1.55× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| squeeze | 1 × 3 | 233.5 | 150.1 | 1.56× faster |
| Output reuse: greater equal | 512 × 3, float64 | 556.0 | 357.4 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,801.0 | 6,300.0 | 1.56× faster |
| greater | 1,024 elements | 371.2 | 238.3 | 1.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 804.2 | 516.2 | 1.56× faster |
| add | 1,024 elements | 407.6 | 261.3 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,600.0 | 6,150.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,750.0 | 2,400.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,250.0 | 800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,250.0 | 800.0 | 1.56× faster |
| ndim | 3 elements | 136.6 | 87.4 | 1.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.5 | 800.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,300.0 | 1.57× faster |
| fabs | 3 elements | 217.1 | 138.6 | 1.57× faster |
| iterable | 1,024 elements | 112.8 | 72.0 | 1.57× faster |
| squeeze | 1 × 16 × 64 | 207.7 | 132.2 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| sqrt out | 512 elements | 440.0 | 280.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: greater | 512 × 3, float64 | 546.1 | 347.5 | 1.57× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 546.1 | 347.4 | 1.57× faster |
| mod | 1,024 elements | 4,176.9 | 2,656.8 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,900.0 | 1.58× faster |
| Output reuse: abs | 8 × 3, float64 | 297.8 | 188.6 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| in-place bitwise and | 3 elements | 943.0 | 595.5 | 1.58× faster |
| take | 1,024 elements | 1,277.4 | 805.9 | 1.59× faster |
| Output reuse: signbit | 512 × 3, float64 | 456.7 | 288.0 | 1.59× faster |
| remainder | 1,024 elements | 4,295.3 | 2,707.9 | 1.59× faster |
| degrees | 3 elements | 207.1 | 130.5 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,400.0 | 7,800.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,700.0 | 6,100.0 | 1.59× faster |
| Output reuse: arctan | 8 × 3, float64 | 347.5 | 218.4 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 2,450.0 | 1.59× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,900.0 | 1.59× faster |
| radians | 3 elements | 196.1 | 123.0 | 1.59× faster |
| flip | 3 elements | 348.8 | 218.6 | 1.60× faster |
| rad2deg | 3 elements | 198.6 | 124.2 | 1.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,500.0 | 1.60× faster |
| deg2rad | 3 elements | 205.2 | 127.9 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,700.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,100.0 | 1.62× faster |
| operator.divmod | 1,024 elements | 1,784.6 | 1,101.5 | 1.62× faster |
| around.decimals | 1,024 elements | 1,962.7 | 1,208.3 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 516.2 | 317.7 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,250.0 | 2,000.0 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 373.6 | 229.9 | 1.63× faster |
| Output reuse: trunc | 512 × 3, float64 | 516.3 | 317.7 | 1.63× faster |
| round.decimals | 1,024 elements | 1,968.6 | 1,209.8 | 1.63× faster |
| Output reuse: arccos | 8 × 3, float64 | 372.3 | 228.4 | 1.63× faster |
| Output reuse: isnan | 512 × 3, float64 | 486.5 | 297.9 | 1.63× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,160.0 | 710.0 | 1.63× faster |
| random.rand | 1,024 elements | 3,803.5 | 2,325.7 | 1.64× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,100.0 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 357.4 | 218.4 | 1.64× faster |
| integer divmod | 1,024 elements, int64 | 1,764.5 | 1,077.8 | 1.64× faster |
| in-place right shift | 3 elements | 894.0 | 546.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,200.0 | 5,000.0 | 1.64× faster |
| integer less | 1,024 elements, int64 | 373.7 | 227.8 | 1.64× faster |
| square | 1,024 elements | 376.1 | 229.1 | 1.64× faster |
| less equal | 1,024 elements | 373.7 | 227.6 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,351.0 | 6,300.0 | 1.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,700.0 | 5,900.0 | 1.64× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| integer less equal | 1,024 elements, int64 | 377.8 | 229.2 | 1.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 769.5 | 466.6 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| equal | 1,024 elements | 369.8 | 224.1 | 1.65× faster |
| greater equal | 1,024 elements | 369.5 | 223.9 | 1.65× faster |
| array | 3 elements | 202.5 | 122.7 | 1.65× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 704.9 | 427.0 | 1.65× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,870.3 | 4,159.9 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 2,300.0 | 1.65× faster |
| power | 3 elements | 239.9 | 145.2 | 1.65× faster |
| trunc | 3 elements | 239.0 | 144.6 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,322.4 | 1,404.4 | 1.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,450.5 | 1.65× faster |
| pow | 3 elements | 240.8 | 145.5 | 1.65× faster |
| integer greater | 1,024 elements, int64 | 375.2 | 226.7 | 1.66× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 5,800.0 | 1.66× faster |
| vecdot | 1,024 elements | 713.5 | 430.3 | 1.66× faster |
| rint | 3 elements | 205.2 | 123.7 | 1.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,650.0 | 2,200.0 | 1.66× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,974.0 | 2,993.4 | 1.66× faster |
| arctan | 3 elements | 206.7 | 124.2 | 1.66× faster |
| less | 1,024 elements | 375.8 | 225.8 | 1.66× faster |
| Array method: astype | 1,024 elements | 423.4 | 254.4 | 1.66× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 11,000.0 | 6,600.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 347.5 | 208.5 | 1.67× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 347.5 | 208.5 | 1.67× faster |
| Array method: copy | 1,024 elements | 301.4 | 180.8 | 1.67× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,750.6 | 2,844.4 | 1.67× faster |
| logical xor | 1,024 elements | 814.2 | 487.4 | 1.67× faster |
| Output reuse: concatenate | 8 × 3, float64 | 506.3 | 302.8 | 1.67× faster |
| integer subtract | 1,024 elements, int64 | 448.2 | 267.8 | 1.67× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,900.0 | 7,100.0 | 1.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 982.9 | 585.8 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,600.0 | 1.68× faster |
| fromiter | 3 elements | 403.3 | 240.2 | 1.68× faster |
| signbit | 3 elements | 202.7 | 120.7 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 6,400.0 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,100.0 | 4,800.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,350.0 | 800.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Array method: flatten | 1,024 elements | 305.0 | 180.6 | 1.69× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,500.5 | 6,200.0 | 1.69× faster |
| Array method: copy | 3 elements | 160.9 | 95.0 | 1.69× faster |
| sin out | 8 elements | 305.0 | 180.0 | 1.69× faster |
| arctan | 1,024 elements | 3,198.3 | 1,886.6 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 774.4 | 456.7 | 1.70× faster |
| Output reuse: log1p | 8 × 3, float64 | 372.3 | 218.4 | 1.70× faster |
| multiply | 3 elements | 221.1 | 129.7 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 382.2 | 224.0 | 1.71× faster |
| integer operator.multiply | 1,024 elements, int64 | 587.6 | 344.0 | 1.71× faster |
| Output reuse: invert | 512 × 3, int64 | 526.2 | 307.8 | 1.71× faster |
| fmax | 1,024 elements | 455.6 | 266.3 | 1.71× faster |
| prod | 1,024 elements | 1,881.6 | 1,099.5 | 1.71× faster |
| expm1 | 3 elements | 219.6 | 128.2 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,191.0 | 695.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,191.0 | 695.0 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 384.9 | 224.6 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 700.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 700.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 395.5 | 230.7 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,630.0 | 950.0 | 1.72× faster |
| log2 | 3 elements | 213.2 | 124.2 | 1.72× faster |
| subtract | 3 elements | 224.9 | 131.0 | 1.72× faster |
| add | 3 elements | 222.9 | 129.6 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| power | 1,024 elements | 6,355.2 | 3,688.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,850.5 | 1.73× faster |
| Output reuse: divmod | 8 × 3, float64 | 833.9 | 481.5 | 1.73× faster |
| pow | 1,024 elements | 6,373.4 | 3,679.9 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 450.0 | 259.6 | 1.73× faster |
| integer operator.equal | 1,024 elements, int64 | 391.6 | 225.9 | 1.73× faster |
| Array method: reshape | 3 elements | 165.1 | 95.2 | 1.73× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 809.2 | 466.6 | 1.73× faster |
| Array method: flatten | 3 elements | 164.6 | 94.9 | 1.73× faster |
| remainder | 3 elements | 230.8 | 132.7 | 1.74× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 466.6 | 268.0 | 1.74× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 466.6 | 268.0 | 1.74× faster |
| fmin.different | 1,024 elements | 422.3 | 242.5 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,700.0 | 1,550.0 | 1.74× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,272.3 | 4,174.7 | 1.74× faster |
| Arguments: tobytes order | 8 × 3, float64 | 268.1 | 153.9 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 396.5 | 227.6 | 1.74× faster |
| indices | 32 × 32 | 2,189.7 | 1,256.6 | 1.74× faster |
| fmin | 3 elements | 265.8 | 152.0 | 1.75× faster |
| bitwise and | 1,024 elements | 441.2 | 252.3 | 1.75× faster |
| left shift | 1,024 elements | 476.3 | 272.3 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 799.9 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.5 | 1,200.0 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 454.5 | 259.3 | 1.75× faster |
| integer operator.greater | 1,024 elements, int64 | 396.9 | 226.3 | 1.75× faster |
| where(condition): 1d | 512 elements | 1,000.0 | 570.0 | 1.75× faster |
| Output reuse: expm1 | 8 × 3, float64 | 367.3 | 208.5 | 1.76× faster |
| right shift | 1,024 elements | 507.4 | 287.7 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 297.8 | 168.8 | 1.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: square | 8 × 3, float64 | 297.9 | 168.8 | 1.76× faster |
| square | 3 elements | 210.7 | 119.3 | 1.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,450.5 | 5,350.5 | 1.77× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| not equal | 1,024 elements | 403.5 | 228.2 | 1.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| float64 | scalar 1,024 | 124.2 | 70.1 | 1.77× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,865.0 | 3,310.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.5 | 2,000.0 | 1.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,350.5 | 4,700.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,600.0 | 900.0 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| arcsin | 1,024 elements | 3,864.6 | 2,171.8 | 1.78× faster |
| exp | 3 elements | 216.6 | 121.7 | 1.78× faster |
| Output reuse: rint | 8 × 3, float64 | 282.9 | 158.9 | 1.78× faster |
| bitwise xor | 1,024 elements | 450.7 | 253.0 | 1.78× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,228.8 | 1,250.9 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 405.1 | 227.2 | 1.78× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.2 | 139.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,930.5 | 2,200.9 | 1.79× faster |
| integer minimum | 1,024 elements, int64 | 403.1 | 225.7 | 1.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,900.0 | 1.79× faster |
| integer operator.subtract | 1,024 elements, int64 | 479.4 | 267.8 | 1.79× faster |
| float64 | scalar 3 | 123.7 | 69.1 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,250.5 | 4,600.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,050.0 | 1,700.0 | 1.79× faster |
| Output reuse: subtract | 512 × 3, float64 | 695.0 | 387.2 | 1.79× faster |
| copy | 3 elements | 268.3 | 149.1 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,787.0 | 993.0 | 1.80× faster |
| Output reuse: log | 8 × 3, float64 | 357.4 | 198.6 | 1.80× faster |
| Arguments: take clip | 512 × 3, float64 | 1,876.4 | 1,042.5 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| Output reuse: cos | 8 × 3, float64 | 357.4 | 198.5 | 1.80× faster |
| Output reuse: log2 | 8 × 3, float64 | 357.4 | 198.5 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,550.0 | 5,300.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 913.3 | 506.4 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,300.5 | 4,600.0 | 1.80× faster |
| Output reuse: less equal | 512 × 3, float64 | 645.3 | 357.4 | 1.81× faster |
| Output reuse: less | 512 × 3, float64 | 645.4 | 357.4 | 1.81× faster |
| operator.left shift | 1,024 elements | 487.6 | 269.9 | 1.81× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 466.6 | 258.2 | 1.81× faster |
| arcsinh | 1,024 elements | 6,229.1 | 3,445.7 | 1.81× faster |
| floor divide | 1,024 elements | 4,675.5 | 2,585.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,250.5 | 2,350.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| sinh | 3 elements | 256.4 | 141.6 | 1.81× faster |
| 3D vector addition | pre-existing rows | 250.1 | 138.1 | 1.81× faster |
| Output reuse: isnan | 8 × 3, float64 | 287.9 | 158.9 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 287.9 | 158.9 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 287.9 | 158.9 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 287.9 | 158.8 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 2,150.0 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,800.0 | 5,400.0 | 1.81× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 541.1 | 297.8 | 1.82× faster |
| ndim | 1,024 elements | 157.0 | 86.4 | 1.82× faster |
| Arguments: fromiter count | 8 Python integers | 595.7 | 327.7 | 1.82× faster |
| log10 | 3 elements | 248.4 | 136.6 | 1.82× faster |
| Output reuse: round | 512 × 3, float64 | 977.9 | 536.1 | 1.82× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,150.5 | 3,370.5 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,735.0 | 950.0 | 1.83× faster |
| integer multiply | 1,024 elements, int64 | 610.9 | 334.2 | 1.83× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,700.0 | 6,400.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 1,500.0 | 1.83× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,347.3 | 5,083.2 | 1.84× faster |
| Output reuse: equal | 512 × 3, float64 | 565.9 | 307.7 | 1.84× faster |
| rint | 1,024 elements | 386.6 | 210.2 | 1.84× faster |
| Output reuse: exp | 512 × 3, float64 | 4,616.6 | 2,506.8 | 1.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 211.8 | 115.0 | 1.84× faster |
| Output reuse: multiply | 512 × 3, float64 | 695.0 | 377.3 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: clip | 512 × 3, float64 | 1,811.9 | 982.9 | 1.84× faster |
| integer operator.not equal | 1,024 elements, int64 | 419.7 | 227.4 | 1.85× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| floor | 1,024 elements | 361.3 | 195.7 | 1.85× faster |
| operator.right shift | 1,024 elements | 534.7 | 289.1 | 1.85× faster |
| signbit | 1,024 elements | 311.5 | 168.4 | 1.85× faster |
| atleast 2d | 3 elements | 345.3 | 186.3 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,900.5 | 4,800.0 | 1.85× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,026.2 | 8,101.3 | 1.85× faster |
| Output reuse: abs | 512 × 3, float64 | 516.2 | 278.0 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,400.0 | 1.86× faster |
| arcsinh | 3 elements | 259.9 | 139.6 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,450.0 | 1.86× faster |
| diagonal | 32 × 32 | 516.2 | 276.8 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,400.0 | 4,500.0 | 1.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 750.0 | 1.87× faster |
| Output reuse: sign | 512 × 3, float64 | 853.8 | 456.7 | 1.87× faster |
| iterable | 3 elements | 113.3 | 60.6 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 5,000.0 | 1.87× faster |
| Output reuse: floor | 8 × 3, float64 | 297.8 | 158.9 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 521.2 | 278.0 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 800.0 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 800.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.5 | 1,600.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 297.8 | 158.8 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 297.8 | 158.8 | 1.88× faster |
| integer add | 1,024 elements, int64 | 438.3 | 233.7 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 297.9 | 158.8 | 1.88× faster |
| fmin | 1,024 elements | 449.7 | 239.5 | 1.88× faster |
| Arguments: take clip | 8 × 3, float64 | 764.5 | 407.0 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,000.0 | 1.88× faster |
| exp | 1,024 elements | 3,079.5 | 1,637.6 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| frombuffer | 3 elements | 187.3 | 99.4 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,450.5 | 5,000.0 | 1.89× faster |
| arcsin | 3 elements | 243.5 | 128.7 | 1.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,400.0 | 1.89× faster |
| Array method: all | 1,024 elements | 754.6 | 398.5 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 714.9 | 377.3 | 1.89× faster |
| in-place bitwise xor | 3 elements | 943.0 | 497.0 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,500.0 | 1.90× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,250.5 | 9,600.0 | 1.90× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 417.0 | 218.4 | 1.91× faster |
| Output reuse: sinh | 8 × 3, float64 | 417.0 | 218.4 | 1.91× faster |
| operator.xor | 1,024 elements | 475.5 | 248.9 | 1.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 1,700.0 | 1.91× faster |
| Output reuse: fmax | 8 × 3, float64 | 426.9 | 223.3 | 1.91× faster |
| 2D vector subtraction | pre-existing rows | 250.6 | 131.0 | 1.91× faster |
| 2D vector addition | pre-existing rows | 265.4 | 138.6 | 1.91× faster |
| bitwise or | 1,024 elements | 473.9 | 247.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 1,250.0 | 1.92× faster |
| integer operator.power | 1,024 elements, int64 | 1,282.4 | 667.1 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| divide | 3 elements | 217.6 | 113.1 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,400.5 | 8,000.0 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 764.5 | 397.1 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 1,254.8 | 651.6 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 307.8 | 159.6 | 1.93× faster |
| Output reuse: negative | 512 × 3, float64 | 536.1 | 277.9 | 1.93× faster |
| log1p | 3 elements | 246.4 | 127.7 | 1.93× faster |
| integer power | 1,024 elements, int64 | 1,248.6 | 646.5 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,050.0 | 5,200.0 | 1.93× faster |
| trunc | 1,024 elements | 403.4 | 208.7 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 250.5 | 129.3 | 1.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,100.0 | 1,600.0 | 1.94× faster |
| abs | 1,024 elements | 351.3 | 181.2 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| true divide | 3 elements | 219.9 | 113.2 | 1.94× faster |
| floor divide | 3 elements | 230.8 | 118.7 | 1.94× faster |
| mod | 3 elements | 243.3 | 125.1 | 1.94× faster |
| subtract | 1,024 elements | 426.8 | 219.4 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 367.4 | 188.7 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,700.0 | 1,900.0 | 1.95× faster |
| integer negative | 1,024 elements, int64 | 342.7 | 175.8 | 1.95× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,950.0 | 1,000.0 | 1.95× faster |
| Arguments: empty like shape | 512 × 3, float64 | 387.2 | 198.5 | 1.95× faster |
| 3D vector subtraction | pre-existing rows | 253.5 | 129.8 | 1.95× faster |
| Output reuse: not equal | 512 × 3, float64 | 699.9 | 357.5 | 1.96× faster |
| log | 3 elements | 205.7 | 104.8 | 1.96× faster |
| unique: return counts | 512 elements | 6,430.0 | 3,270.0 | 1.97× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,500.0 | 1.97× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,950.0 | 1,500.0 | 1.97× faster |
| fmax | 3 elements | 265.8 | 135.1 | 1.97× faster |
| diagonal | 1 × 3 | 494.9 | 251.4 | 1.97× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 1,600.0 | 1.97× faster |
| random.uniform | 1,024 elements | 4,773.6 | 2,421.1 | 1.97× faster |
| Output reuse: divide | 512 × 3, float64 | 744.6 | 377.3 | 1.97× faster |
| Output reuse: log10 | 8 × 3, float64 | 392.2 | 198.6 | 1.97× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 903.4 | 456.7 | 1.98× faster |
| Output reuse: fmin | 512 × 3, float64 | 913.4 | 461.7 | 1.98× faster |
| integer operator.add | 1,024 elements, int64 | 460.0 | 232.2 | 1.98× faster |
| isnan | 3 elements | 205.7 | 103.8 | 1.98× faster |
| arctan2 | 3 elements | 249.7 | 126.0 | 1.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 249.9 | 126.1 | 1.98× faster |
| Array method: astype | 3 elements | 206.5 | 104.1 | 1.98× faster |
| copysign | 3 elements | 256.4 | 129.2 | 1.98× faster |
| linalg.norm | 1,024 elements | 1,023.3 | 514.3 | 1.99× faster |
| isinf | 3 elements | 206.7 | 103.8 | 1.99× faster |
| logical xor | 3 elements | 224.4 | 112.6 | 1.99× faster |
| integer add | 3 elements, int64 | 225.5 | 113.0 | 2.00× faster |
| ceil | 1,024 elements | 371.9 | 186.0 | 2.00× faster |
| Array method: max | 1,024 elements | 417.7 | 208.9 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 536.1 | 268.1 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,060.0 | 530.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| arange | 3 elements | 246.6 | 123.3 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,390.0 | 695.0 | 2.00× faster |
| Output reuse: multiply | 8 × 3, float64 | 417.0 | 208.5 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 476.6 | 238.3 | 2.00× faster |
| absolute | 1,024 elements | 361.7 | 180.7 | 2.00× faster |
| logical and | 1,024 elements | 709.8 | 352.8 | 2.01× faster |
| operator.divmod | 3 elements | 532.3 | 264.3 | 2.01× faster |
| log1p | 1,024 elements | 4,575.6 | 2,260.7 | 2.02× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,253.6 | 1,111.9 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,573.6 | 1,760.5 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,550.0 | 4,700.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,050.0 | 1,500.0 | 2.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,500.5 | 8,600.0 | 2.03× faster |
| Array method: min | 1,024 elements | 428.8 | 210.7 | 2.04× faster |
| integer divmod | 3 elements, int64 | 511.9 | 251.5 | 2.04× faster |
| logical or | 1,024 elements | 689.5 | 338.5 | 2.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,500.0 | 8,100.0 | 2.04× faster |
| logical or | 3 elements | 225.6 | 110.7 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,300.0 | 5,050.5 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,900.0 | 6,800.0 | 2.04× faster |
| Arguments: reshape copy | 512 × 3, float64 | 913.4 | 446.8 | 2.04× faster |
| expm1 | 1,024 elements | 3,505.8 | 1,713.7 | 2.05× faster |
| normalize | 1,024 elements | 1,651.1 | 806.9 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,800.0 | 4,300.0 | 2.05× faster |
| integer power | 3 elements, int64 | 212.2 | 103.6 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,500.0 | 6,100.0 | 2.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 6,000.0 | 2.05× faster |
| integer subtract | 3 elements, int64 | 230.6 | 112.4 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 367.4 | 178.7 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,700.0 | 5,200.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| copy | 1,024 elements | 431.8 | 209.7 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,300.0 | 5,000.0 | 2.06× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 635.4 | 307.8 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,550.0 | 2.06× faster |
| isscalar | 1,024 elements | 517.2 | 250.4 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| empty like | 1,024 elements | 201.7 | 97.4 | 2.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,000.0 | 5,300.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| ceil | 3 elements | 208.4 | 100.2 | 2.08× faster |
| floor | 3 elements | 208.2 | 100.1 | 2.08× faster |
| negative | 1,024 elements | 362.2 | 174.1 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,850.5 | 5,200.5 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,266.9 | 2,521.8 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| integer true divide | 1,024 elements, int64 | 1,131.9 | 540.9 | 2.09× faster |
| isscalar | 3 elements | 520.2 | 248.4 | 2.09× faster |
| maximum | 3 elements | 225.6 | 107.5 | 2.10× faster |
| Output reuse: copysign | 8 × 3, float64 | 417.0 | 198.6 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,550.0 | 5,500.0 | 2.10× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,150.0 | 1,500.0 | 2.10× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.9 | 198.5 | 2.10× faster |
| isfinite | 1,024 elements | 380.1 | 180.9 | 2.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 950.0 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,900.0 | 2.11× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 377.2 | 178.7 | 2.11× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.5 | 900.0 | 2.11× faster |
| right shift | 3 elements | 220.9 | 104.5 | 2.11× faster |
| sign | 1,024 elements | 639.7 | 302.6 | 2.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,000.0 | 5,200.0 | 2.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 850.0 | 2.12× faster |
| integer multiply | 3 elements, int64 | 230.0 | 108.6 | 2.12× faster |
| integer divide | 1,024 elements, int64 | 1,128.2 | 532.5 | 2.12× faster |
| Output reuse: floor divide | 8 × 3, float64 | 526.2 | 248.2 | 2.12× faster |
| minimum | 3 elements | 226.8 | 106.8 | 2.12× faster |
| Output reuse: trunc | 8 × 3, float64 | 337.6 | 158.9 | 2.12× faster |
| Output reuse: ceil | 8 × 3, float64 | 337.6 | 158.9 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.5 | 1,600.0 | 2.13× faster |
| bitwise or | 3 elements | 220.7 | 103.7 | 2.13× faster |
| hypot | 3 elements | 225.1 | 105.7 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: hypot | 8 × 3, float64 | 466.6 | 218.4 | 2.14× faster |
| cos | 3 elements | 208.2 | 97.3 | 2.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 700.0 | 2.14× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,320.4 | 615.6 | 2.14× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,152.1 | 537.0 | 2.15× faster |
| bitwise xor | 3 elements | 218.9 | 102.0 | 2.15× faster |
| sin | 3 elements | 203.9 | 95.0 | 2.15× faster |
| Output reuse: tan | 8 × 3, float64 | 426.9 | 198.6 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.5 | 2,000.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 228.2 | 106.1 | 2.15× faster |
| integer operator.negative | 1,024 elements, int64 | 372.8 | 173.3 | 2.15× faster |
| integer pow | 3 elements, int64 | 226.2 | 105.1 | 2.15× faster |
| tan | 3 elements | 204.7 | 95.1 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 1,950.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| bitwise and | 3 elements | 222.2 | 103.0 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,100.5 | 1,900.0 | 2.16× faster |
| Output reuse: copysign | 512 × 3, float64 | 943.1 | 436.9 | 2.16× faster |
| size | 3 elements | 196.3 | 90.9 | 2.16× faster |
| sign | 3 elements | 194.0 | 89.7 | 2.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,600.0 | 4,900.5 | 2.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 5,500.0 | 2.16× faster |
| Array method: prod | 3 elements | 399.3 | 184.5 | 2.16× faster |
| arccos | 3 elements | 211.4 | 97.6 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 900.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.5 | 1,200.0 | 2.17× faster |
| left shift | 3 elements | 224.8 | 103.6 | 2.17× faster |
| Output reuse: tan | 512 × 3, float64 | 5,807.9 | 2,670.7 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,700.0 | 4,000.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 2,150.0 | 2.19× faster |
| Output reuse: positive | 8 × 3, float64 | 347.5 | 158.9 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,900.0 | 3,147.2 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,550.0 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,750.0 | 4,900.0 | 2.19× faster |
| empty like | 3 elements | 211.7 | 96.4 | 2.20× faster |
| interp.periodic | 1,024 elements | 21,201.9 | 9,648.5 | 2.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 5,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,250.5 | 4,200.0 | 2.20× faster |
| tan | 1,024 elements | 4,098.5 | 1,859.7 | 2.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 963.0 | 436.9 | 2.20× faster |
| logical and | 3 elements | 230.8 | 104.6 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,450.0 | 2.21× faster |
| frombuffer | 1,024 elements | 220.6 | 99.9 | 2.21× faster |
| integer operator.multiply | 3 elements, int64 | 245.6 | 111.2 | 2.21× faster |
| bitwise not | 3 elements | 205.2 | 92.9 | 2.21× faster |
| size | 1,024 elements | 198.7 | 89.9 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,401.0 | 3,800.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,650.0 | 1,650.0 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: fmin | 8 × 3, float64 | 407.1 | 183.7 | 2.22× faster |
| isfinite | 3 elements | 229.1 | 103.3 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,600.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 900.0 | 2.22× faster |
| integer equal | 3 elements, int64 | 224.6 | 101.0 | 2.22× faster |
| column stack | 1,024 elements | 1,633.7 | 733.9 | 2.23× faster |
| logical not | 1,024 elements | 645.6 | 289.9 | 2.23× faster |
| invert | 3 elements | 206.4 | 92.6 | 2.23× faster |
| integer operator.add | 3 elements, int64 | 248.5 | 111.4 | 2.23× faster |
| greater equal | 3 elements | 224.9 | 100.8 | 2.23× faster |
| integer less | 3 elements, int64 | 229.6 | 102.9 | 2.23× faster |
| integer greater | 3 elements, int64 | 227.4 | 101.9 | 2.23× faster |
| logical not | 3 elements | 207.9 | 93.0 | 2.24× faster |
| bitwise invert | 3 elements | 206.1 | 92.1 | 2.24× faster |
| integer mod | 3 elements, int64 | 227.2 | 101.5 | 2.24× faster |
| equal | 3 elements | 225.2 | 100.5 | 2.24× faster |
| integer positive | 3 elements, int64 | 203.3 | 90.7 | 2.24× faster |
| 3D vector component-wise division | pre-existing rows | 248.5 | 110.8 | 2.24× faster |
| integer negative | 3 elements, int64 | 204.1 | 91.0 | 2.24× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,496.9 | 1,112.0 | 2.25× faster |
| integer positive | 1,024 elements, int64 | 400.8 | 178.4 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,600.5 | 2.25× faster |
| Output reuse: power | 8 × 3, float64 | 536.1 | 238.3 | 2.25× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,072.2 | 476.6 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,350.0 | 600.0 | 2.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 973.0 | 431.9 | 2.25× faster |
| 2D vector component-wise division | pre-existing rows | 246.7 | 109.4 | 2.26× faster |
| less | 3 elements | 228.4 | 101.1 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,850.5 | 4,800.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 1,150.0 | 2.26× faster |
| vstack | 1,024 elements | 1,517.4 | 670.8 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 228.7 | 101.1 | 2.26× faster |
| greater | 3 elements | 226.9 | 100.3 | 2.26× faster |
| integer remainder | 3 elements, int64 | 228.8 | 101.1 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,650.5 | 4,700.0 | 2.27× faster |
| not equal | 3 elements | 226.6 | 99.8 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,450.5 | 2,400.0 | 2.27× faster |
| integer less equal | 3 elements, int64 | 231.1 | 101.7 | 2.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: positive | 512 × 3, float64 | 744.7 | 327.6 | 2.27× faster |
| operator.xor | 3 elements | 233.2 | 102.5 | 2.28× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 407.0 | 178.8 | 2.28× faster |
| Output reuse: subtract | 8 × 3, float64 | 407.0 | 178.7 | 2.28× faster |
| Output reuse: maximum | 8 × 3, float64 | 407.0 | 178.7 | 2.28× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,000.5 | 2.28× faster |
| bool | scalar 1,024 | 163.5 | 71.6 | 2.28× faster |
| integer not equal | 3 elements, int64 | 239.8 | 105.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.5 | 4,900.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.5 | 1,400.0 | 2.29× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,385.0 | 605.6 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,000.5 | 4,800.0 | 2.29× faster |
| integer operator.subtract | 3 elements, int64 | 254.5 | 111.0 | 2.29× faster |
| integer abs | 1,024 elements, int64 | 405.6 | 176.8 | 2.29× faster |
| integer absolute | 3 elements, int64 | 205.1 | 89.4 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,350.0 | 2.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.5 | 1,000.0 | 2.30× faster |
| full like | 1,024 elements | 727.4 | 316.0 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,300.0 | 2.30× faster |
| integer minimum | 3 elements, int64 | 226.9 | 98.5 | 2.30× faster |
| integer maximum | 3 elements, int64 | 226.3 | 98.2 | 2.30× faster |
| integer abs | 3 elements, int64 | 205.6 | 89.2 | 2.30× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.0 | 178.7 | 2.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 900.0 | 390.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,850.0 | 800.0 | 2.31× faster |
| operator.left shift | 3 elements | 249.0 | 107.6 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 950.5 | 2.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,950.0 | 9,050.5 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,350.0 | 4,900.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 4,100.0 | 2.32× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,611.1 | 1,126.8 | 2.32× faster |
| less equal | 3 elements | 230.2 | 99.0 | 2.33× faster |
| unravel index | 3 elements | 487.9 | 209.7 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| integer operator.less equal | 3 elements, int64 | 250.7 | 107.3 | 2.34× faster |
| operator.floordiv | 3 elements | 243.7 | 104.3 | 2.34× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,372.8 | 1,012.7 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,050.0 | 1,300.0 | 2.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,050.5 | 1,300.0 | 2.35× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 4,600.5 | 2.35× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 4,600.0 | 2.35× faster |
| sqrt | 3 elements | 195.7 | 83.3 | 2.35× faster |
| integer operator.power | 3 elements, int64 | 246.4 | 104.7 | 2.35× faster |
| Output reuse: left shift | 512 × 3, int64 | 724.8 | 307.8 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| nonzero | 3 elements | 386.6 | 164.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| arccos | 1,024 elements | 4,098.7 | 1,732.6 | 2.37× faster |
| result type | 1,024 elements | 154.3 | 65.1 | 2.37× faster |
| operator.right shift | 3 elements | 245.8 | 103.7 | 2.37× faster |
| result type | 3 elements | 155.0 | 65.3 | 2.37× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,072.2 | 451.7 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,300.0 | 5,600.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,300.5 | 5,600.0 | 2.38× faster |
| fmin.different | 3 elements | 241.0 | 101.4 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,800.0 | 3,700.0 | 2.38× faster |
| bool | scalar 3 | 171.4 | 72.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.5 | 1,300.5 | 2.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| bitwise invert | 1,024 elements | 416.7 | 174.7 | 2.39× faster |
| eye | 2 × 2 | 649.9 | 272.3 | 2.39× faster |
| integer operator.bitwise and | 3 elements, int64 | 248.0 | 103.9 | 2.39× faster |
| array equiv | 1,024 elements | 1,210.3 | 506.8 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| Output reuse: power | 512 × 3, float64 | 9,853.6 | 4,100.3 | 2.40× faster |
| diag | 32 elements | 916.2 | 381.1 | 2.40× faster |
| integer operator.bitwise or | 3 elements, int64 | 251.3 | 104.5 | 2.40× faster |
| negative | 3 elements | 209.4 | 87.0 | 2.41× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 258.6 | 107.4 | 2.41× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 440.0 | 2.41× faster |
| Output reuse: less | 8 × 3, float64 | 407.1 | 168.8 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,450.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,450.0 | 3,500.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,650.0 | 2.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,400.0 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,470.1 | 1,020.0 | 2.42× faster |
| copysign | 1,024 elements | 682.2 | 281.7 | 2.42× faster |
| abs | 3 elements | 209.3 | 86.2 | 2.43× faster |
| Output reuse: round | 8 × 3, float64 | 675.1 | 278.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,500.0 | 3,500.0 | 2.43× faster |
| positive | 3 elements | 205.4 | 84.5 | 2.43× faster |
| absolute | 3 elements | 209.8 | 86.3 | 2.43× faster |
| 2D vector absolute value | pre-existing rows | 208.2 | 85.6 | 2.43× faster |
| integer operator.greater | 3 elements, int64 | 249.5 | 102.5 | 2.43× faster |
| bitwise not | 1,024 elements | 412.6 | 169.5 | 2.43× faster |
| divmod | 1,024 elements | 4,574.6 | 1,878.3 | 2.44× faster |
| integer operator.greater equal | 3 elements, int64 | 248.2 | 101.9 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,780.0 | 730.0 | 2.44× faster |
| invert | 1,024 elements | 419.7 | 172.0 | 2.44× faster |
| column stack | 3 elements | 1,097.6 | 449.7 | 2.44× faster |
| transpose | 16 × 64 | 274.3 | 112.3 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,450.0 | 1,000.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,550.5 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 419.4 | 171.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.equal | 3 elements, int64 | 250.1 | 101.8 | 2.46× faster |
| integer operator.invert | 3 elements, int64 | 220.6 | 89.7 | 2.46× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,950.0 | 1,600.0 | 2.47× faster |
| hypot | 1,024 elements | 3,773.9 | 1,528.4 | 2.47× faster |
| Output reuse: not equal | 8 × 3, float64 | 417.0 | 168.8 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,500.5 | 4,250.0 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 421.6 | 170.6 | 2.47× faster |
| Output reuse: equal | 8 × 3, float64 | 417.0 | 168.7 | 2.47× faster |
| Output reuse: less equal | 8 × 3, float64 | 417.0 | 168.7 | 2.47× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,900.0 | 3,600.0 | 2.47× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,600.5 | 5,500.5 | 2.47× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,350.0 | 950.0 | 2.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,250.5 | 2.48× faster |
| log | 1,024 elements | 3,330.4 | 1,343.0 | 2.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.5 | 2,500.0 | 2.48× faster |
| integer operator.remainder | 3 elements, int64 | 251.8 | 101.4 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,300.0 | 5,350.5 | 2.49× faster |
| integer operator.not equal | 3 elements, int64 | 250.6 | 100.8 | 2.49× faster |
| repeat | 1,024 elements | 1,731.1 | 695.1 | 2.49× faster |
| integer operator.negative | 3 elements, int64 | 220.3 | 88.3 | 2.49× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.5 | 2.50× faster |
| arctan2 | 1,024 elements | 6,891.8 | 2,757.6 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 800.0 | 2.50× faster |
| integer operator.less | 3 elements, int64 | 254.3 | 101.7 | 2.50× faster |
| diag | 3 elements | 718.5 | 286.2 | 2.51× faster |
| unravel index | 1,024 elements | 1,720.6 | 685.2 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 4,300.0 | 2.51× faster |
| 3D vector absolute value | pre-existing rows | 219.8 | 87.5 | 2.51× faster |
| around.decimals | 3 elements | 1,478.3 | 587.8 | 2.51× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,194.1 | 2.52× faster |
| integer operator.positive | 3 elements, int64 | 220.7 | 87.6 | 2.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,350.0 | 4,900.0 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,584.1 | 1,419.8 | 2.52× faster |
| integer operator.invert | 1,024 elements, int64 | 422.8 | 167.4 | 2.53× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,400.0 | 950.0 | 2.53× faster |
| count nonzero | 3 elements | 196.3 | 77.5 | 2.53× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,200.0 | 2.54× faster |
| integer absolute | 1,024 elements, int64 | 436.4 | 171.6 | 2.54× faster |
| integer operator.absolute | 3 elements, int64 | 221.1 | 86.8 | 2.55× faster |
| Array method: min | 3 elements | 335.8 | 131.8 | 2.55× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,550.0 | 1,000.0 | 2.55× faster |
| 2D vector unary plus | pre-existing rows | 225.1 | 88.2 | 2.55× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,450.5 | 3,700.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.5 | 800.0 | 2.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,300.0 | 2.57× faster |
| shape | 1,024 elements | 182.8 | 71.1 | 2.57× faster |
| Arguments: reshape copy | 8 × 3, float64 | 714.8 | 278.0 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 3,510.0 | 1,365.0 | 2.57× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,286.6 | 2,055.1 | 2.57× faster |
| Output reuse: log | 512 × 3, float64 | 5,281.7 | 2,050.1 | 2.58× faster |
| full | 1,024 elements | 621.1 | 240.5 | 2.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,085.0 | 420.0 | 2.58× faster |
| 3D vector unary plus | pre-existing rows | 227.4 | 88.0 | 2.58× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,404.7 | 4,025.9 | 2.58× faster |
| intp | scalar 1,024 | 183.8 | 71.1 | 2.59× faster |
| reshape | 1,024 elements | 505.8 | 195.3 | 2.59× faster |
| shape | 3 elements | 181.9 | 70.1 | 2.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.5 | 1,000.0 | 2.60× faster |
| log2 | 1,024 elements | 3,490.4 | 1,341.0 | 2.60× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 990.0 | 380.0 | 2.61× faster |
| Array method: any | 3 elements | 671.3 | 257.6 | 2.61× faster |
| intp | scalar 3 | 185.3 | 71.1 | 2.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,150.0 | 2.61× faster |
| Output reuse: divide | 8 × 3, float64 | 466.6 | 178.7 | 2.61× faster |
| array equal | 1,024 elements | 1,041.9 | 399.0 | 2.61× faster |
| int64 | scalar 1,024 | 186.8 | 71.5 | 2.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| round.decimals | 3 elements | 1,525.9 | 580.8 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 2,200.0 | 2.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,450.5 | 5,100.0 | 2.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 973.0 | 367.4 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,250.0 | 5,000.0 | 2.65× faster |
| transpose | 1 × 3 | 299.1 | 112.8 | 2.65× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 685.0 | 258.1 | 2.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,650.0 | 2,500.0 | 2.66× faster |
| Arguments: tobytes order | 512 × 3, float64 | 819.1 | 307.8 | 2.66× faster |
| cos | 1,024 elements | 4,099.3 | 1,538.8 | 2.66× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| Output reuse: right shift | 512 × 3, int64 | 824.1 | 307.8 | 2.68× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,423.5 | 2,397.6 | 2.68× faster |
| Arguments: unique equal nan | 512 elements | 5,986.7 | 2,233.8 | 2.68× faster |
| Arguments: interp period | 512 elements | 8,190.7 | 3,052.9 | 2.68× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,880.0 | 700.0 | 2.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,585.0 | 590.0 | 2.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| vstack | 3 elements | 1,204.4 | 447.2 | 2.69× faster |
| searchsorted | 1,024 elements | 8,539.0 | 3,169.5 | 2.69× faster |
| array equiv | 3 elements | 966.4 | 358.7 | 2.69× faster |
| sin out | 512 elements | 1,940.0 | 720.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 850.5 | 2.70× faster |
| Output reuse: left shift | 8 × 3, int64 | 456.7 | 168.7 | 2.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,600.0 | 590.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,700.0 | 6,150.0 | 2.72× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,450.0 | 4,550.5 | 2.74× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 690.0 | 2.74× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,039.0 | 2,561.4 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,550.0 | 4,201.0 | 2.75× faster |
| 2D vector negation | pre-existing rows | 229.6 | 83.5 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| Output reuse: sin | 512 × 3, float64 | 5,877.4 | 2,134.6 | 2.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,350.5 | 2,300.0 | 2.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,050.0 | 2.76× faster |
| sinh | 1,024 elements | 5,984.2 | 2,163.3 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.5 | 1,300.0 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,050.0 | 1,100.0 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: add | 8 × 3, float64 | 496.4 | 178.7 | 2.78× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,975.0 | 710.0 | 2.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,700.0 | 2.79× faster |
| sin | 1,024 elements | 3,743.9 | 1,335.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,650.0 | 1,300.0 | 2.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| Arguments: index range | 512 × 3, float64 | 16,406.2 | 5,832.7 | 2.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: index tuple | 8 × 3, float64 | 923.4 | 327.6 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,150.5 | 4,650.0 | 2.83× faster |
| reshape | 3 elements | 493.9 | 174.4 | 2.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.5 | 1,300.0 | 2.85× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 163.8 | 2.85× faster |
| Output reuse: greater | 8 × 3, float64 | 481.5 | 168.8 | 2.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| trace | 32 × 32 | 708.0 | 247.4 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 1,100.0 | 2.86× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,736.8 | 3,043.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 3D vector negation | pre-existing rows | 240.5 | 83.2 | 2.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,050.5 | 1,400.0 | 2.89× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 546.0 | 188.6 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,100.5 | 2,100.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,550.5 | 1,900.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,613.8 | 1,236.0 | 2.92× faster |
| frombuffer.offset | 3 elements | 372.1 | 127.2 | 2.93× faster |
| sort | 3 elements, non-monotonic | 563.9 | 192.3 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,350.0 | 2.94× faster |
| Output reuse: argmin | 8 × 3, float64 | 700.0 | 238.3 | 2.94× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 660.0 | 2.94× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,955.8 | 665.2 | 2.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.5 | 1,200.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,150.0 | 1,400.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,150.0 | 1,400.0 | 2.96× faster |
| trace | 1 × 3 | 719.9 | 242.0 | 2.97× faster |
| Array method: max | 3 elements | 355.3 | 119.0 | 2.99× faster |
| fliplr | 1,024 elements | 259.9 | 87.0 | 2.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,400.0 | 800.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.5 | 1,000.0 | 3.00× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,588.5 | 526.2 | 3.02× faster |
| random.randint | 1,024 elements | 8,173.9 | 2,706.6 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,600.0 | 4,500.0 | 3.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 359.4 | 118.5 | 3.03× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,553.7 | 511.3 | 3.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,550.5 | 3,800.0 | 3.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.5 | 1,900.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,150.5 | 4,300.0 | 3.06× faster |
| divmod | 3 elements | 501.0 | 163.8 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,450.0 | 800.0 | 3.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| isneginf | 1,024 elements | 1,032.0 | 336.9 | 3.06× faster |
| Arguments: searchsorted right | 512 elements | 685.1 | 223.4 | 3.07× faster |
| ones | 1,024 elements | 706.1 | 229.8 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,850.5 | 1,900.0 | 3.08× faster |
| Array method: sum | 1,024 elements | 493.0 | 159.7 | 3.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,800.0 | 1,550.0 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,000.0 | 3.10× faster |
| stack | 1,024 elements | 1,667.8 | 537.7 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.5 | 1,300.0 | 3.12× faster |
| Output reuse: std | 512 × 3, float64 | 14,078.1 | 4,517.2 | 3.12× faster |
| all | 1,024 elements | 1,199.7 | 384.9 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,550.5 | 2,100.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 799.9 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| outer | 1,024 elements | 6,196.8 | 1,969.5 | 3.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,605.0 | 510.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,921.6 | 1,241.0 | 3.16× faster |
| positive | 1,024 elements | 538.8 | 170.5 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,800.0 | 1,200.0 | 3.17× faster |
| array equal | 3 elements | 777.6 | 245.5 | 3.17× faster |
| flatnonzero | 3 elements | 724.4 | 228.6 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,110.0 | 350.0 | 3.17× faster |
| nanmax | 1,024 elements, finite/NaN | 1,650.6 | 519.7 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| eye | 32 × 32 | 1,021.5 | 320.5 | 3.19× faster |
| nanmin | 1,024 elements, finite/NaN | 1,662.5 | 520.2 | 3.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 1,000.0 | 3.20× faster |
| ravel multi index | 3 elements | 546.5 | 170.4 | 3.21× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,331.9 | 2,278.4 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| vecdot | 3 elements | 343.3 | 106.3 | 3.23× faster |
| int64 | scalar 3 | 215.1 | 66.6 | 3.23× faster |
| Output reuse: sum | 512 × 3, float64 | 4,770.5 | 1,474.3 | 3.24× faster |
| fliplr | 3 elements | 281.7 | 87.0 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.5 | 1,200.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 3,320.0 | 1,020.0 | 3.25× faster |
| diff | 1,024 elements | 1,528.3 | 469.5 | 3.26× faster |
| Arguments: index range | 8 × 3, float64 | 1,260.8 | 387.2 | 3.26× faster |
| matmul | 3 elements | 416.0 | 127.6 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 16,444.0 | 5,040.5 | 3.26× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,658.0 | 506.3 | 3.27× faster |
| broadcast arrays | 3 elements | 873.0 | 266.3 | 3.28× faster |
| Array protocol: iter | 3 int64 elements | 420.2 | 127.9 | 3.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,251.8 | 4,333.6 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,866.5 | 565.9 | 3.30× faster |
| diff | 3 elements | 1,283.9 | 387.5 | 3.31× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,690.0 | 510.0 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,650.5 | 1,100.0 | 3.32× faster |
| Array method: any | 1,024 elements | 817.5 | 246.1 | 3.32× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,300.5 | 3,100.0 | 3.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 535.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| moveaxis | 1 × 3 | 1,892.0 | 566.4 | 3.34× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,440.5 | 4,318.8 | 3.34× faster |
| frombuffer.offset | 1,024 elements | 366.2 | 109.3 | 3.35× faster |
| cumprod | 1,024 elements | 3,683.8 | 1,092.0 | 3.37× faster |
| rollaxis | 1 × 3 | 443.2 | 131.2 | 3.38× faster |
| broadcast arrays | 1,024 elements | 905.3 | 267.8 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,875.1 | 550.0 | 3.41× faster |
| Array method: sum | 3 elements | 333.2 | 97.6 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 883.6 | 258.1 | 3.42× faster |
| Output reuse: stack | 8 × 3, float64 | 1,633.1 | 476.5 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,800.0 | 1,400.0 | 3.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,580.0 | 460.0 | 3.43× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,580.0 | 460.0 | 3.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 888.6 | 258.1 | 3.44× faster |
| Output reuse: argmax | 8 × 3, float64 | 685.1 | 198.5 | 3.45× faster |
| broadcast shapes | 1,024 elements | 805.9 | 233.5 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,700.0 | 3,100.0 | 3.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 457.4 | 132.0 | 3.47× faster |
| Output reuse: clip | 8 × 3, float64 | 1,449.5 | 417.0 | 3.48× faster |
| Arguments: ones like shape | 8 × 3, float64 | 764.5 | 218.5 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| identity | 32 × 32 | 1,191.5 | 339.9 | 3.51× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 462.0 | 131.7 | 3.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 510.0 | 3.51× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 714.8 | 203.5 | 3.51× faster |
| Arguments: std correction | 512 × 3, float64 | 14,366.0 | 4,080.5 | 3.52× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 769.4 | 218.4 | 3.52× faster |
| Arguments: searchsorted right | 8 elements | 665.2 | 188.6 | 3.53× faster |
| moveaxis | 16 × 64 | 1,924.3 | 544.6 | 3.53× faster |
| linspace: dtype=int64 | 512 samples | 4,000.0 | 1,130.0 | 3.54× faster |
| matmul | 1,024 elements | 737.2 | 207.8 | 3.55× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,084.9 | 585.7 | 3.56× faster |
| log10 | 1,024 elements | 5,124.1 | 1,439.4 | 3.56× faster |
| squared distance | 1,024 elements | 1,110.8 | 311.7 | 3.56× faster |
| 2D vector addition | indexed row, tuple as left operand | 476.4 | 133.5 | 3.57× faster |
| argmax | 1,024 elements | 1,021.5 | 286.2 | 3.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,500.0 | 420.0 | 3.57× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,100.3 | 1,146.7 | 3.58× faster |
| broadcast shapes | 3 elements | 834.7 | 232.5 | 3.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,400.0 | 1,500.0 | 3.60× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 481.0 | 133.6 | 3.60× faster |
| Output reuse: radians | 512 × 3, float64 | 1,469.4 | 407.1 | 3.61× faster |
| ones like | 1,024 elements | 872.5 | 241.5 | 3.61× faster |
| radians | 1,024 elements | 995.9 | 275.0 | 3.62× faster |
| stack | 3 elements | 1,237.4 | 341.4 | 3.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| deg2rad | 1,024 elements | 1,026.9 | 281.7 | 3.65× faster |
| nonzero | 1,024 elements | 2,027.7 | 556.0 | 3.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 1,150.0 | 3.65× faster |
| full like | 3 elements | 533.6 | 145.1 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,050.0 | 1,100.0 | 3.68× faster |
| 2D vector addition | indexed row, tuple as right operand | 483.1 | 131.0 | 3.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,845.0 | 500.0 | 3.69× faster |
| isposinf | 1,024 elements | 1,310.2 | 354.3 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,726.2 | 1,816.8 | 3.70× faster |
| meshgrid | two 32-element vectors | 7,478.2 | 2,019.2 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 474.7 | 128.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| integer operator.matmul | 3 elements, int64 | 424.5 | 113.8 | 3.73× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,700.0 | 2,600.0 | 3.73× faster |
| zeros like: dtype=bool | 8 elements | 710.0 | 190.0 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 483.2 | 129.2 | 3.74× faster |
| 3D vector addition | indexed row, tuple as left operand | 504.2 | 134.8 | 3.74× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 498.3 | 133.2 | 3.74× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,896.3 | 506.3 | 3.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 482.7 | 128.4 | 3.76× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,121.9 | 297.8 | 3.77× faster |
| hstack | 1,024 elements | 1,274.9 | 338.3 | 3.77× faster |
| take | 3 elements | 654.9 | 173.4 | 3.78× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 489.0 | 129.2 | 3.78× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,720.7 | 1,246.0 | 3.79× faster |
| ix  | 1,024 elements | 1,542.9 | 406.1 | 3.80× faster |
| linspace: retstep=True | 512 samples | 3,120.0 | 820.0 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 497.2 | 130.6 | 3.81× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 498.8 | 130.7 | 3.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| where | 3 elements | 456.9 | 119.6 | 3.82× faster |
| where | 1,024 elements | 1,003.3 | 262.6 | 3.82× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,300.0 | 340.0 | 3.82× faster |
| flatnonzero | 1,024 elements | 2,347.7 | 610.6 | 3.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,000.0 | 3,101.0 | 3.87× faster |
| broadcast to | 1,024 elements | 1,495.5 | 386.1 | 3.87× faster |
| 3D vector addition | indexed row, tuple as right operand | 504.4 | 129.8 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| ix  | 3 elements | 1,525.6 | 389.4 | 3.92× faster |
| random.rand | 3 elements | 435.1 | 110.9 | 3.92× faster |
| 2D vector addition | existing row, tuple as left operand | 409.3 | 104.3 | 3.92× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 507.3 | 129.2 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,200.0 | 3,100.0 | 3.94× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,535.0 | 390.0 | 3.94× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 398.9 | 101.3 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 518.0 | 130.8 | 3.96× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,082.2 | 273.0 | 3.96× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,772.2 | 446.7 | 3.97× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,380.0 | 347.5 | 3.97× faster |
| Output reuse: mean | 512 × 3, float64 | 5,877.5 | 1,479.3 | 3.97× faster |
| 2D vector subtraction | existing row, tuple as left operand | 405.9 | 102.0 | 3.98× faster |
| expand dims | 1,024 elements | 1,143.8 | 286.7 | 3.99× faster |
| identity | 2 × 2 | 999.2 | 250.4 | 3.99× faster |
| Arguments: full like shape | 8 × 3, float64 | 873.6 | 218.5 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 754.6 | 188.6 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 410.0 | 102.3 | 4.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,450.0 | 4,100.0 | 4.01× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,368.3 | 1,087.1 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 406.9 | 100.7 | 4.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,850.0 | 1,200.0 | 4.04× faster |
| zeros like: dtype=float | 8 elements | 690.0 | 170.0 | 4.06× faster |
| 2D vector addition | existing row, tuple as right operand | 408.3 | 100.4 | 4.07× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 398.3 | 97.7 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 406.7 | 99.4 | 4.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 408.3 | 99.7 | 4.10× faster |
| broadcast to | 3 elements | 1,552.2 | 378.6 | 4.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| full | 3 elements | 403.9 | 98.4 | 4.10× faster |
| zeros like: dtype=int | 8 elements | 700.0 | 170.0 | 4.12× faster |
| Array method: all | 3 elements | 562.5 | 136.5 | 4.12× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,030.6 | 3,162.0 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as left operand | 423.9 | 102.8 | 4.12× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,129.6 | 516.3 | 4.12× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,485.0 | 360.0 | 4.12× faster |
| Output reuse: var | 512 × 3, float64 | 13,621.3 | 3,281.3 | 4.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 422.7 | 101.8 | 4.15× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,785.2 | 3,316.0 | 4.16× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 180.0 | 4.17× faster |
| integer divide | 3 elements, int64 | 487.2 | 116.2 | 4.19× faster |
| unique: return index | 512 elements | 7,350.0 | 1,750.0 | 4.20× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,926.6 | 933.2 | 4.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,050.0 | 1,200.0 | 4.21× faster |
| 3D vector subtraction | existing row, tuple as right operand | 425.6 | 101.0 | 4.21× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,329.7 | 1,975.7 | 4.22× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,469.3 | 347.5 | 4.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,638.1 | 387.1 | 4.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 426.9 | 100.8 | 4.24× faster |
| integer true divide | 3 elements, int64 | 493.6 | 116.4 | 4.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 427.2 | 100.4 | 4.25× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,061.5 | 4,944.6 | 4.26× faster |
| 3D vector addition | existing row, tuple as left operand | 425.9 | 99.8 | 4.27× faster |
| inner | 3 elements | 401.0 | 93.9 | 4.27× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,579.6 | 1,300.6 | 4.29× faster |
| zeros like: dtype=int | 512 elements | 860.0 | 200.0 | 4.30× faster |
| Arguments: var correction | 512 × 3, float64 | 13,735.5 | 3,191.9 | 4.30× faster |
| interp | 1,024 elements | 2,983.6 | 693.1 | 4.30× faster |
| 3D vector dot product | pre-existing rows | 299.2 | 69.4 | 4.31× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,479.8 | 804.2 | 4.33× faster |
| degrees | 1,024 elements | 1,033.4 | 237.6 | 4.35× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,974.0 | 1,141.8 | 4.36× faster |
| cumsum | 1,024 elements | 3,745.8 | 858.6 | 4.36× faster |
| array split | 1,024 elements | 4,190.0 | 959.9 | 4.37× faster |
| linspace: dtype=bool | 512 samples | 3,625.0 | 830.0 | 4.37× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,013.7 | 1,146.7 | 4.37× faster |
| Array protocol: iter | 1,024 int64 elements | 21,254.0 | 4,857.1 | 4.38× faster |
| operator.matmul | 3 elements | 370.2 | 84.5 | 4.38× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 433.3 | 98.8 | 4.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,010.0 | 455.0 | 4.42× faster |
| rollaxis | 16 × 64 | 494.4 | 111.8 | 4.42× faster |
| expand dims | 3 elements | 1,176.1 | 265.3 | 4.43× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,454.5 | 327.7 | 4.44× faster |
| ptp | 1,024 elements | 1,392.7 | 313.5 | 4.44× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,800.0 | 2,200.0 | 4.45× faster |
| dot | 1,024 elements | 657.1 | 147.4 | 4.46× faster |
| linspace: endpoint=False | 512 samples | 2,900.0 | 650.0 | 4.46× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,700.1 | 380.0 | 4.47× faster |
| round | 1,024 elements | 788.6 | 176.1 | 4.48× faster |
| array split | 3 elements | 3,562.5 | 793.5 | 4.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,445.0 | 6,330.0 | 4.49× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,475.0 | 550.0 | 4.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,905.1 | 6,385.0 | 4.53× faster |
| distance | 1,024 elements | 1,537.0 | 339.1 | 4.53× faster |
| integer operator.true divide | 3 elements, int64 | 511.1 | 112.5 | 4.54× faster |
| split | 1,024 elements | 4,635.2 | 1,020.0 | 4.54× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 910.0 | 200.0 | 4.55× faster |
| interp.unordered | 3 elements | 470.5 | 103.3 | 4.55× faster |
| 2D vector cross product | pre-existing rows | 317.4 | 69.6 | 4.56× faster |
| Output reuse: stack | 512 × 3, float64 | 4,760.5 | 1,042.4 | 4.57× faster |
| Output reuse: amax | 512 × 3, float64 | 7,863.0 | 1,717.6 | 4.58× faster |
| Output reuse: take | 512 × 3, float64 | 2,030.4 | 441.8 | 4.60× faster |
| around | 1,024 elements | 818.8 | 177.9 | 4.60× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,625.0 | 5,565.0 | 4.60× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,285.7 | 278.0 | 4.62× faster |
| split | 3 elements | 4,065.3 | 877.0 | 4.64× faster |
| zeros like: dtype=float | 512 elements | 860.0 | 185.0 | 4.65× faster |
| clip | 1,024 elements | 1,558.9 | 334.6 | 4.66× faster |
| Output reuse: logical xor | 8 × 3, float64 | 878.7 | 188.6 | 4.66× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,389.9 | 297.9 | 4.67× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,535.4 | 5,635.0 | 4.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| squared length | 1,024 elements | 685.1 | 145.0 | 4.72× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.1 | 350.0 | 4.77× faster |
| Output reuse: all | 8 × 3, float64 | 1,141.8 | 238.3 | 4.79× faster |
| Array method: mean | 1,024 elements | 1,476.8 | 307.8 | 4.80× faster |
| array | 1,024 elements | 17,123.6 | 3,568.8 | 4.80× faster |
| dot | 3 elements | 325.9 | 67.8 | 4.81× faster |
| bincount | 1,024 elements | 1,163.6 | 241.5 | 4.82× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,032.5 | 213.4 | 4.84× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,741.2 | 1,389.9 | 4.85× faster |
| 2D vector dot product | pre-existing rows | 335.4 | 69.1 | 4.85× faster |
| Output reuse: logical and | 8 × 3, float64 | 918.4 | 188.6 | 4.87× faster |
| operator.matmul | 1,024 elements | 741.3 | 152.0 | 4.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,060.0 | 420.0 | 4.90× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,130.0 | 430.0 | 4.95× faster |
| inner | 1,024 elements | 753.7 | 151.5 | 4.97× faster |
| repeat | 3 elements | 610.6 | 122.2 | 5.00× faster |
| argwhere | 1,024 elements | 3,103.6 | 614.5 | 5.05× faster |
| rad2deg | 1,024 elements | 1,140.5 | 225.0 | 5.07× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,030.0 | 400.0 | 5.08× faster |
| interp | 3 elements | 515.7 | 100.9 | 5.11× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,121.9 | 218.4 | 5.14× faster |
| Output reuse: prod | 512 × 3, float64 | 4,298.9 | 834.0 | 5.15× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,489.2 | 287.9 | 5.17× faster |
| Output reuse: sum | 8 × 3, float64 | 1,340.3 | 258.1 | 5.19× faster |
| meshgrid | two 3-element vectors | 6,885.9 | 1,321.6 | 5.21× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,553.7 | 297.9 | 5.22× faster |
| argmin | 1,024 elements | 968.9 | 185.3 | 5.23× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.0 | 180.0 | 5.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,616.1 | 496.4 | 5.27× faster |
| Output reuse: take | 8 × 3, float64 | 1,102.0 | 208.5 | 5.29× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,578.6 | 297.8 | 5.30× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,671.2 | 878.7 | 5.32× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 530.0 | 5.34× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 1,100.0 | 5.36× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,177.5 | 963.0 | 5.38× faster |
| amin | 1,024 elements | 952.3 | 175.8 | 5.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| amax | 1,024 elements | 955.0 | 174.7 | 5.47× faster |
| Arguments: index memoryview | 8 × 3, float64 | 923.3 | 168.7 | 5.47× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,355.0 | 430.0 | 5.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,150.0 | 1,300.0 | 5.50× faster |
| argmin | 3 elements | 678.2 | 123.2 | 5.50× faster |
| squared length | 3 elements | 359.6 | 65.3 | 5.51× faster |
| 3D vector squared length | pre-existing rows | 370.4 | 66.9 | 5.54× faster |
| diagflat | 32 elements | 2,359.6 | 425.3 | 5.55× faster |
| linalg.det | 32 × 32 | 5,497.8 | 986.0 | 5.58× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,663.0 | 297.9 | 5.58× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,735.7 | 843.9 | 5.61× faster |
| 2D vector squared length | pre-existing rows | 367.9 | 65.5 | 5.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,290.0 | 1,469.3 | 5.64× faster |
| determinant | 32 × 32 | 5,548.4 | 979.2 | 5.67× faster |
| std | 1,024 elements | 5,529.5 | 975.3 | 5.67× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,308.3 | 407.0 | 5.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,100.0 | 5.73× faster |
| Output reuse: isposinf | 8 × 3, float64 | 943.2 | 163.8 | 5.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,300.0 | 5.85× faster |
| Output reuse: any | 8 × 3, float64 | 1,161.6 | 198.6 | 5.85× faster |
| isclose | 1,024 elements | 9,532.2 | 1,621.7 | 5.88× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,860.0 | 1,500.0 | 5.91× faster |
| Arguments: unique options | 512 elements | 14,634.0 | 2,477.1 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,100.0 | 5.91× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,610.0 | 1,455.0 | 5.92× faster |
| around | 3 elements | 709.5 | 119.7 | 5.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,660.0 | 1,460.0 | 5.93× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,830.0 | 814.1 | 5.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,550.5 | 1,100.0 | 5.96× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,445.0 | 410.0 | 5.96× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,890.0 | 2,490.0 | 5.98× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,671.7 | 1,111.9 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.8 | 208.5 | 6.09× faster |
| searchsorted | 3 elements | 594.2 | 97.4 | 6.10× faster |
| hstack | 3 elements | 860.7 | 140.7 | 6.12× faster |
| Array protocol: contains | 1,024 int64 elements | 1,096.0 | 179.1 | 6.12× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,510.0 | 410.0 | 6.12× faster |
| ones | 3 elements | 506.7 | 82.5 | 6.14× faster |
| argmax | 3 elements | 757.2 | 123.2 | 6.15× faster |
| Array method: mean | 3 elements | 1,345.6 | 218.8 | 6.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,550.5 | 900.0 | 6.17× faster |
| diagflat | 3 elements | 2,145.9 | 345.3 | 6.21× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,790.8 | 1,092.1 | 6.22× faster |
| argsort | 3 elements, non-monotonic | 757.2 | 121.2 | 6.25× faster |
| Output reuse: amax | 8 × 3, float64 | 1,429.7 | 228.3 | 6.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,100.0 | 6.27× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,385.0 | 380.0 | 6.28× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,490.0 | 1,830.0 | 6.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 900.0 | 6.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 370.0 | 6.35× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,800.0 | 1,700.0 | 6.35× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,340.0 | 210.0 | 6.38× faster |
| tile | 1,024 elements | 2,053.5 | 321.0 | 6.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.5 | 1,000.0 | 6.40× faster |
| ones like | 3 elements | 649.9 | 101.4 | 6.41× faster |
| isneginf | 3 elements | 774.1 | 120.7 | 6.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,100.0 | 6.45× faster |
| Output reuse: amin | 8 × 3, float64 | 1,409.8 | 218.4 | 6.46× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,613.4 | 248.2 | 6.50× faster |
| unique: return index | 8 elements | 2,410.0 | 370.0 | 6.51× faster |
| linspace: dtype=int64 | 8 samples | 3,330.0 | 510.0 | 6.53× faster |
| sum | 1,024 elements | 1,061.4 | 161.2 | 6.58× faster |
| ravel multi index | 1,024 elements | 3,608.7 | 548.0 | 6.59× faster |
| random.uniform | 3 elements | 996.0 | 151.2 | 6.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,250.0 | 1,100.0 | 6.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,650.0 | 1,600.0 | 6.66× faster |
| zeros like | 1,024 elements | 843.6 | 126.7 | 6.66× faster |
| Output reuse: amin | 512 × 3, float64 | 8,210.5 | 1,231.1 | 6.67× faster |
| linspace: dtype=float64 | 8 samples | 2,910.0 | 435.0 | 6.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| ptp | 3 elements | 1,184.0 | 174.9 | 6.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,936.0 | 282.9 | 6.84× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,578.6 | 228.3 | 6.91× faster |
| linspace: dtype=bool | 8 samples | 3,110.0 | 445.0 | 6.99× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,300.0 | 900.0 | 7.00× faster |
| round | 3 elements | 616.0 | 87.2 | 7.06× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,875.0 | 405.0 | 7.10× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 800.0 | 7.12× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 800.0 | 7.12× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,280.7 | 178.7 | 7.17× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,555.0 | 1,470.0 | 7.18× faster |
| linspace | 1,024 elements | 2,873.7 | 399.9 | 7.19× faster |
| prod | 3 elements | 910.7 | 126.7 | 7.19× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,643.1 | 228.4 | 7.19× faster |
| outer | 3 elements | 1,035.0 | 143.6 | 7.21× faster |
| any | 3 elements | 1,096.6 | 151.0 | 7.26× faster |
| linspace: retstep=True | 8 samples | 2,690.0 | 370.0 | 7.27× faster |
| linspace: endpoint=False | 8 samples | 2,490.0 | 340.0 | 7.32× faster |
| zeros like | 3 elements | 634.8 | 85.2 | 7.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| allclose | 1,024 elements | 10,799.7 | 1,399.7 | 7.72× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,200.0 | 800.0 | 7.75× faster |
| Arguments: interp period | 8 elements | 5,013.7 | 645.3 | 7.77× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,300.0 | 800.0 | 7.88× faster |
| interp.periodic | 3 elements | 4,955.7 | 624.1 | 7.94× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,757.2 | 218.4 | 8.05× faster |
| interp.unordered | 1,024 elements | 36,077.3 | 4,449.9 | 8.11× faster |
| squared distance | 3 elements | 566.0 | 69.5 | 8.14× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,414.7 | 173.7 | 8.14× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,010.0 | 2,920.0 | 8.22× faster |
| 3D vector squared distance | pre-existing rows | 574.8 | 69.6 | 8.26× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,640.8 | 317.6 | 8.31× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,653.1 | 198.6 | 8.32× faster |
| nansum | 1,024 elements, finite/NaN | 4,037.0 | 484.9 | 8.33× faster |
| 2D vector squared distance | pre-existing rows | 582.8 | 69.4 | 8.40× faster |
| indices | 2 × 2 | 1,515.9 | 179.9 | 8.43× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,360.0 | 280.0 | 8.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,155.0 | 2,970.0 | 8.47× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,375.0 | 280.0 | 8.48× faster |
| amax | 3 elements | 836.5 | 98.2 | 8.52× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,450.0 | 170.0 | 8.53× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,165.0 | 2,940.0 | 8.56× faster |
| cumsum | 3 elements | 989.2 | 113.8 | 8.69× faster |
| cumprod | 3 elements | 886.2 | 101.9 | 8.70× faster |
| roll | 1,024 elements | 4,118.5 | 472.0 | 8.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,755.0 | 2,950.0 | 8.73× faster |
| any | 1,024 elements | 1,238.2 | 141.6 | 8.74× faster |
| amin | 3 elements | 854.6 | 97.5 | 8.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,505.0 | 2,985.0 | 8.88× faster |
| fabs | 1,024 elements | 1,788.7 | 200.7 | 8.91× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,545.1 | 2,970.0 | 8.94× faster |
| Output reuse: any | 512 × 3, float64 | 4,820.1 | 536.1 | 8.99× faster |
| sum | 3 elements | 901.0 | 100.0 | 9.01× faster |
| cross | 1,024 × 3 | 15,845.6 | 1,756.1 | 9.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,995.0 | 2,970.0 | 9.09× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,930.1 | 2,940.0 | 9.16× faster |
| 2D vector length (norm) | pre-existing rows | 689.4 | 75.0 | 9.19× faster |
| mean | 1,024 elements | 1,753.4 | 189.8 | 9.24× faster |
| clip | 3 elements | 1,216.4 | 131.4 | 9.26× faster |
| isposinf | 3 elements | 963.9 | 103.8 | 9.29× faster |
| linalg.norm | 3 elements | 687.0 | 73.3 | 9.37× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,866.5 | 198.5 | 9.40× faster |
| 3D vector length (norm) | pre-existing rows | 706.6 | 74.9 | 9.43× faster |
| distance | 3 elements | 910.9 | 96.5 | 9.44× faster |
| 3D vector distance | pre-existing rows | 973.5 | 99.1 | 9.82× faster |
| Output reuse: mean | 8 × 3, float64 | 2,154.4 | 218.4 | 9.86× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,730.0 | 175.0 | 9.89× faster |
| Output reuse: all | 512 × 3, float64 | 4,924.4 | 496.4 | 9.92× faster |
| 2D vector distance | pre-existing rows | 977.5 | 98.5 | 9.92× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,647.7 | 1,671.9 | 9.96× faster |
| all | 3 elements | 1,034.8 | 102.0 | 10.15× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,225.0 | 700.0 | 10.32× faster |
| nansum | 3 elements, finite/NaN | 2,179.7 | 193.3 | 11.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,869.6 | 1,396.2 | 11.37× faster |
| mean | 3 elements | 1,596.9 | 136.1 | 11.73× faster |
| Output reuse: std | 8 × 3, float64 | 4,735.7 | 402.1 | 11.78× faster |
| random.randint | 3 elements | 2,434.1 | 205.4 | 11.85× faster |
| 2D vector normalization | pre-existing rows | 1,099.3 | 91.9 | 11.96× faster |
| normalize | 3 elements | 1,064.5 | 88.5 | 12.03× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,630.9 | 218.4 | 12.05× faster |
| Output reuse: var | 8 × 3, float64 | 4,502.4 | 367.4 | 12.25× faster |
| determinant | 3 × 3 | 1,360.7 | 107.6 | 12.65× faster |
| 3D vector normalization | pre-existing rows | 1,115.0 | 87.6 | 12.73× faster |
| linalg.det | 3 × 3 | 1,363.8 | 107.1 | 12.73× faster |
| unique: return counts | 8 elements | 4,340.0 | 340.0 | 12.76× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,895.0 | 2,170.0 | 12.85× faster |
| linspace | 3 elements | 2,225.3 | 170.7 | 13.04× faster |
| roll | 3 elements | 3,869.0 | 296.1 | 13.07× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,690.0 | 585.0 | 13.15× faster |
| Arguments: unique equal nan | 8 elements | 4,318.7 | 327.6 | 13.18× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,360.4 | 2,130.0 | 13.31× faster |
| Arguments: unique options | 8 elements | 7,719.0 | 560.9 | 13.76× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,235.0 | 2,170.0 | 13.93× faster |
| tile | 3 elements | 1,830.9 | 131.2 | 13.96× faster |
| argwhere | 3 elements | 1,409.3 | 100.1 | 14.08× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,770.0 | 480.0 | 14.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,235.0 | 2,130.0 | 14.19× faster |
| Arguments: std correction | 8 × 3, float64 | 5,117.9 | 357.4 | 14.32× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,869.7 | 337.5 | 14.43× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,790.0 | 1,855.0 | 14.44× faster |
| nanmin | 3 elements, finite/NaN | 1,598.4 | 109.3 | 14.62× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,835.0 | 1,835.0 | 14.62× faster |
| Array protocol: contains | 3 int64 elements | 931.3 | 61.9 | 15.05× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,795.3 | 317.7 | 15.09× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,251.9 | 327.6 | 16.03× faster |
| Arguments: var correction | 8 × 3, float64 | 5,053.4 | 312.7 | 16.16× faster |
| nanmax | 3 elements, finite/NaN | 1,556.7 | 95.9 | 16.23× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,058.4 | 307.8 | 16.43× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,455.0 | 1,670.0 | 16.44× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,390.0 | 1,650.0 | 16.60× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,375.0 | 1,450.0 | 17.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,380.0 | 1,430.0 | 17.75× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,825.4 | 1,220.0 | 21.17× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,270.4 | 1,220.0 | 21.53× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,214.8 | 704.9 | 21.58× faster |
| unique | 3 elements | 4,221.0 | 186.1 | 22.68× faster |
| std | 3 elements | 4,759.9 | 202.2 | 23.54× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,801.1 | 555.9 | 32.02× faster |
| unique: axis=0, return index | 8 × 2 | 13,825.0 | 430.0 | 32.15× faster |
| isclose | 3 elements | 7,788.2 | 241.5 | 32.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,435.1 | 4,565.0 | 32.52× faster |
| unique: axis=0, return counts | 8 × 2 | 16,150.0 | 460.0 | 35.11× faster |
| unique: axis=0, return counts | 512 × 2 | 130,070.1 | 3,670.0 | 35.44× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,180.0 | 560.0 | 36.04× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 180,502.7 | 4,775.4 | 37.80× faster |
| unique: axis=0, return index | 512 × 2 | 135,475.1 | 3,300.0 | 41.05× faster |
| allclose | 3 elements | 8,842.6 | 129.2 | 68.44× faster |
| cross | 3 elements | 10,101.4 | 86.7 | 116.51× faster |
| 3D vector cross product | pre-existing rows | 10,339.1 | 88.4 | 116.96× faster |
| Array protocol: repr | 3 int64 elements | 12,128.0 | 98.9 | 122.63× faster |
| coplanar | 4 points | 12,241.9 | 45.3 | 270.24× faster |
| coplanar | 1,024 points | 646,151.7 | 926.0 | 697.79× faster |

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

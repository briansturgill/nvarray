# nvarray full benchmark (aarch64, linux)

**2026-12-16 02:50 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1985/1997**
Median nvarray vs NumPy: **2.21× faster** · Average nvarray vs NumPy: **3.75× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 148.6 | 163.5 | 1.10× slower |
| Array method: transpose **NumPy wins** | 3 elements | 179.7 | 189.7 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 61.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.0 | 60.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 58.0 | 59.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 58.0 | 59.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.5 | 52.5 | 1.02× slower |
| Array method: tolist.rows.int **NumPy wins** | 3 × 3 int64 | 122.1 | 124.1 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.3 | 50.7 | 1.01× slower |
| Array method: transpose **NumPy wins** | 1,024 elements | 157.9 | 158.4 | 1.00× slower |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 800.0 | same speed |
| Arguments: astype copy | 512 × 3, float64 | 158.6 | 158.6 | same speed |
| Array method: tolist | 3 elements | 120.5 | 117.6 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 194.2 | 188.5 | 1.03× faster |
| Array method: tolist | 1,024 elements | 15,156.8 | 14,695.3 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 80,096.9 | 76,325.1 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 67,088.5 | 63,843.5 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 148.6 | 138.7 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 148.6 | 138.7 | 1.07× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 750.0 | 700.0 | 1.07× faster |
| Output reuse: sqrt | 512 × 3, float64 | 703.5 | 644.7 | 1.09× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 1,000.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 153.6 | 138.7 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 196.1 | 173.8 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 53,023.1 | 46,850.3 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 250.6 | 221.1 | 1.13× faster |
| Array method: tobytes | 3 elements | 90.3 | 79.6 | 1.13× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.6 | 138.7 | 1.14× faster |
| squeeze | 1 × 3 | 200.6 | 175.3 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,188.4 | 57,826.6 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,214.7 | 1,047.2 | 1.16× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 900.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 700.0 | 600.0 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,450.0 | 7,000.0 | 1.21× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 850.0 | 700.0 | 1.21× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 900.0 | 1.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,850.0 | 9,690.0 | 1.22× faster |
| in-place power | 1,024 elements | 1,090.0 | 891.0 | 1.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,700.0 | 2,200.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 154.6 | 124.1 | 1.25× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,129.5 | 906.6 | 1.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 1,000.0 | 1.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 1,000.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 750.0 | 600.0 | 1.25× faster |
| in-place mod | 1,024 elements | 2,477.0 | 1,981.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,850.0 | 7,050.0 | 1.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 950.0 | 1.26× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 950.0 | 1.26× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,855.0 | 9,349.9 | 1.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,009.9 | 9,469.9 | 1.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 2,600.0 | 1.27× faster |
| Arguments: transpose axes | 512 × 3, float64 | 396.3 | 312.1 | 1.27× faster |
| Array method: ravel | 1,024 elements | 105.5 | 82.9 | 1.27× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,150.0 | 900.0 | 1.28× faster |
| Output reuse: isfinite | 512 × 3, float64 | 406.2 | 317.4 | 1.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,650.0 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 3 elements | 106.5 | 82.5 | 1.29× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,058.6 | 4,691.9 | 1.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| unique | 1,024 elements | 7,651.8 | 5,872.8 | 1.30× faster |
| float64 | scalar 3 | 106.2 | 81.4 | 1.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 2,600.0 | 1.31× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 850.0 | 650.0 | 1.31× faster |
| iterable | 3 elements | 95.8 | 73.0 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,127.5 | 855.8 | 1.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,500.0 | 1.32× faster |
| Output reuse: signbit | 512 × 3, float64 | 386.4 | 292.6 | 1.32× faster |
| iterable | 1,024 elements | 95.8 | 72.5 | 1.32× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,943.7 | 5,242.4 | 1.32× faster |
| concatenate | 3 elements | 335.8 | 253.4 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,215.9 | 915.8 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,200.0 | 900.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,200.0 | 900.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,200.0 | 900.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 900.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 900.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 900.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 900.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 900.0 | 1.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 800.0 | 600.0 | 1.33× faster |
| in-place power | 3 elements | 792.0 | 594.0 | 1.33× faster |
| arange | 1,024 elements | 521.1 | 390.1 | 1.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 411.1 | 307.5 | 1.34× faster |
| minimum | 1,024 elements | 410.9 | 307.2 | 1.34× faster |
| nvarray | 3 elements | 118.4 | 88.5 | 1.34× faster |
| Arguments: bincount weights | 512 elements | 822.4 | 614.3 | 1.34× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,350.0 | 2,500.0 | 1.34× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 614.3 | 455.7 | 1.35× faster |
| bincount | 3 elements | 214.5 | 158.9 | 1.35× faster |
| maximum | 1,024 elements | 409.9 | 303.1 | 1.35× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.1 | 307.5 | 1.35× faster |
| zeros | 1,024 elements | 195.2 | 143.6 | 1.36× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,950.0 | 9,500.0 | 1.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| Output reuse: divide | 512 × 3, float64 | 624.2 | 456.3 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,900.0 | 1.37× faster |
| Output reuse: floor | 512 × 3, float64 | 435.9 | 317.4 | 1.37× faster |
| divide | 1,024 elements | 437.3 | 318.2 | 1.37× faster |
| in-place floor divide | 3 elements | 1,090.0 | 793.0 | 1.37× faster |
| in-place mod | 3 elements | 1,090.0 | 793.0 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 800.0 | 1.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 800.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 799.9 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 799.9 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 799.9 | 1.38× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 797.6 | 579.6 | 1.38× faster |
| where(condition): 1d | 8 elements | 290.0 | 209.9 | 1.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 713.4 | 515.8 | 1.38× faster |
| empty | 1,024 elements | 139.7 | 101.0 | 1.38× faster |
| Arguments: bincount weights | 8 elements | 356.7 | 257.6 | 1.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 2,300.0 | 1.39× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,150.0 | 1.39× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 999.9 | 1.40× faster |
| true divide | 1,024 elements | 460.9 | 328.5 | 1.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 832.3 | 590.2 | 1.41× faster |
| empty | 3 elements | 114.6 | 81.2 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 850.0 | 1.41× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 850.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,700.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 1,200.0 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 1,200.0 | 1.42× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 336.9 | 237.8 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,900.0 | 1.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,900.0 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,603.3 | 1,828.3 | 1.42× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,350.0 | 2,350.0 | 1.43× faster |
| zeros | 3 elements | 119.7 | 83.8 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,050.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 700.0 | 1.43× faster |
| multiply | 1,024 elements | 410.3 | 286.4 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 899.9 | 1.44× faster |
| random.seed | seed value | 1,165.8 | 806.5 | 1.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,000.0 | 6,900.0 | 1.45× faster |
| Array method: reshape | 3 elements | 154.5 | 106.6 | 1.45× faster |
| flip | 3 elements | 314.8 | 216.5 | 1.45× faster |
| Arguments: empty like shape | 8 × 3, float64 | 317.0 | 218.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 2,400.0 | 1.46× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 694.4 | 476.1 | 1.46× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 813.4 | 555.5 | 1.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| flip | 1,024 elements | 335.1 | 228.4 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,700.0 | 1.47× faster |
| isinf | 1,024 elements | 310.0 | 210.3 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 2,100.0 | 1.48× faster |
| less equal | 1,024 elements | 364.5 | 246.7 | 1.48× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,947.0 | 1,317.7 | 1.48× faster |
| Output reuse: greater equal | 512 × 3, float64 | 535.1 | 362.1 | 1.48× faster |
| sqrt | 1,024 elements | 500.1 | 337.8 | 1.48× faster |
| var | 3 elements | 4,277.7 | 2,888.1 | 1.48× faster |
| Output reuse: subtract | 512 × 3, float64 | 574.7 | 386.9 | 1.49× faster |
| isnan | 1,024 elements | 312.5 | 210.3 | 1.49× faster |
| Arguments: astype dtype | 512 × 3, float64 | 604.4 | 406.2 | 1.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,268.2 | 852.1 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,240.6 | 2,846.9 | 1.49× faster |
| var | 1,024 elements | 4,974.3 | 3,333.9 | 1.49× faster |
| count nonzero | 1,024 elements | 460.7 | 307.8 | 1.50× faster |
| float64 | scalar 1,024 | 121.1 | 80.9 | 1.50× faster |
| nvarray | 1,024 elements | 182.8 | 122.1 | 1.50× faster |
| Output reuse: square | 512 × 3, float64 | 445.8 | 297.6 | 1.50× faster |
| in-place bitwise xor | 3 elements | 892.0 | 595.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,199.5 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 899.9 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 800.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 900.0 | 600.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,650.0 | 1,100.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,222.2 | 4,146.5 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,189.0 | 792.0 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 1,189.0 | 792.0 | 1.50× faster |
| in-place right shift | 3 elements | 892.0 | 594.0 | 1.50× faster |
| atleast 1d | 3 elements | 192.4 | 127.5 | 1.51× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,300.0 | 5,500.0 | 1.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,500.0 | 1.51× faster |
| Output reuse: multiply | 512 × 3, float64 | 584.5 | 386.9 | 1.51× faster |
| Output reuse: add | 512 × 3, float64 | 584.6 | 386.9 | 1.51× faster |
| concatenate | 1,024 elements | 639.3 | 422.1 | 1.51× faster |
| take | 1,024 elements | 1,217.4 | 802.8 | 1.52× faster |
| Output reuse: round | 512 × 3, float64 | 843.2 | 555.5 | 1.52× faster |
| array | 3 elements | 199.9 | 131.3 | 1.52× faster |
| bitwise or | 1,024 elements | 441.5 | 289.6 | 1.52× faster |
| fmin.different | 1,024 elements | 374.8 | 245.8 | 1.52× faster |
| ndim | 3 elements | 136.5 | 89.4 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,800.0 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,665.9 | 2,397.8 | 1.53× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 850.0 | 1.53× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 850.0 | 1.53× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 850.0 | 1.53× faster |
| integer floor divide | 1,024 elements, int64 | 1,080.5 | 705.2 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 396.3 | 257.6 | 1.54× faster |
| mod | 1,024 elements | 4,136.5 | 2,688.4 | 1.54× faster |
| Array method: copy | 3 elements | 169.3 | 110.0 | 1.54× faster |
| fmin | 1,024 elements | 431.4 | 279.0 | 1.55× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 4,980.0 | 3,220.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,600.0 | 6,200.0 | 1.55× faster |
| trunc | 3 elements | 235.8 | 151.9 | 1.55× faster |
| round.decimals | 1,024 elements | 1,930.8 | 1,243.2 | 1.55× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 6,500.0 | 1.55× faster |
| pow | 3 elements | 238.4 | 153.3 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 554.9 | 356.7 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 899.9 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,350.0 | 2,150.0 | 1.56× faster |
| frombuffer.writable | 3 elements | 158.9 | 101.8 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,000.0 | 6,400.0 | 1.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,250.0 | 800.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,250.0 | 800.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,250.0 | 800.0 | 1.56× faster |
| integer divmod | 1,024 elements, int64 | 1,748.3 | 1,118.5 | 1.56× faster |
| mod | 3 elements | 229.5 | 146.8 | 1.56× faster |
| remainder | 3 elements | 229.2 | 146.5 | 1.56× faster |
| power | 3 elements | 237.9 | 152.0 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 368.6 | 235.1 | 1.57× faster |
| deg2rad | 3 elements | 205.1 | 130.8 | 1.57× faster |
| frombuffer.writable | 1,024 elements | 158.9 | 101.3 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 435.9 | 277.8 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,250.0 | 1.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,400.0 | 7,900.0 | 1.57× faster |
| Output reuse: rint | 512 × 3, float64 | 436.0 | 277.7 | 1.57× faster |
| remainder | 1,024 elements | 4,119.8 | 2,623.7 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| sqrt out | 512 elements | 440.0 | 280.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,140.0 | 725.0 | 1.57× faster |
| subtract | 3 elements | 233.9 | 148.6 | 1.57× faster |
| operator.floordiv | 1,024 elements | 1,112.4 | 706.6 | 1.57× faster |
| Array method: astype | 1,024 elements | 457.9 | 290.8 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 368.4 | 233.8 | 1.58× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 515.2 | 326.9 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,900.0 | 1.58× faster |
| random.rand | 1,024 elements | 3,601.5 | 2,277.9 | 1.58× faster |
| integer greater equal | 1,024 elements, int64 | 372.2 | 235.4 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 372.7 | 235.6 | 1.58× faster |
| radians | 3 elements | 206.5 | 130.2 | 1.59× faster |
| Arguments: take clip | 512 × 3, float64 | 1,684.4 | 1,060.2 | 1.59× faster |
| integer less | 1,024 elements, int64 | 372.9 | 234.1 | 1.59× faster |
| operator.divmod | 1,024 elements | 1,795.6 | 1,124.3 | 1.60× faster |
| degrees | 3 elements | 207.5 | 129.7 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,360.0 | 850.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 2,500.0 | 1.60× faster |
| Array method: flatten | 1,024 elements | 293.0 | 183.0 | 1.60× faster |
| rad2deg | 3 elements | 207.6 | 129.6 | 1.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,718.2 | 9,179.7 | 1.60× faster |
| less | 1,024 elements | 366.6 | 228.6 | 1.60× faster |
| Output reuse: trunc | 512 × 3, float64 | 445.8 | 277.8 | 1.60× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,220.8 | 2,628.7 | 1.61× faster |
| floor divide | 1,024 elements | 4,314.4 | 2,684.3 | 1.61× faster |
| multiply | 3 elements | 220.3 | 137.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 561.2 | 348.5 | 1.61× faster |
| logical xor | 1,024 elements | 798.3 | 495.7 | 1.61× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,942.7 | 2,444.2 | 1.61× faster |
| integer subtract | 1,024 elements, int64 | 439.6 | 272.5 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 351.7 | 218.0 | 1.61× faster |
| Output reuse: fmax | 512 × 3, float64 | 753.0 | 466.3 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 409.5 | 253.4 | 1.62× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 753.0 | 465.7 | 1.62× faster |
| Output reuse: logical not | 8 × 3, float64 | 336.9 | 208.3 | 1.62× faster |
| Output reuse: concatenate | 8 × 3, float64 | 505.3 | 312.4 | 1.62× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,955.4 | 4,300.0 | 1.62× faster |
| greater equal | 1,024 elements | 369.5 | 228.4 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,700.0 | 1,050.0 | 1.62× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 7,400.0 | 1.62× faster |
| sin out | 8 elements | 300.0 | 185.0 | 1.62× faster |
| greater | 1,024 elements | 369.3 | 227.6 | 1.62× faster |
| Output reuse: negative | 512 × 3, float64 | 450.8 | 277.7 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| bitwise xor | 1,024 elements | 418.8 | 257.7 | 1.63× faster |
| Output reuse: maximum | 512 × 3, float64 | 743.1 | 456.3 | 1.63× faster |
| Output reuse: minimum | 512 × 3, float64 | 743.1 | 456.3 | 1.63× faster |
| equal | 1,024 elements | 383.5 | 235.4 | 1.63× faster |
| log10 | 3 elements | 211.8 | 130.0 | 1.63× faster |
| square | 3 elements | 209.8 | 128.5 | 1.63× faster |
| Arguments: astype dtype | 8 × 3, float64 | 242.7 | 148.6 | 1.63× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 356.7 | 218.0 | 1.64× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 275.0 | 1.64× faster |
| Arguments: take clip | 8 × 3, float64 | 713.3 | 435.9 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,350.0 | 5,100.0 | 1.64× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 762.9 | 465.7 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 406.2 | 247.7 | 1.64× faster |
| ndim | 1,024 elements | 147.5 | 89.9 | 1.64× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 455.8 | 277.7 | 1.64× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 455.8 | 277.7 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,300.0 | 8,100.0 | 1.64× faster |
| Array method: flatten | 3 elements | 170.3 | 103.7 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,399.5 | 1.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,700.0 | 5,900.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,359.8 | 1,435.2 | 1.64× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 850.0 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| Array method: copy | 1,024 elements | 328.6 | 199.3 | 1.65× faster |
| diagonal | 32 × 32 | 454.3 | 275.5 | 1.65× faster |
| add | 3 elements | 230.1 | 139.5 | 1.65× faster |
| arctan | 3 elements | 204.8 | 124.0 | 1.65× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 5,800.0 | 1.66× faster |
| rint | 3 elements | 204.6 | 123.6 | 1.66× faster |
| isfinite | 3 elements | 208.3 | 125.5 | 1.66× faster |
| Output reuse: ceil | 512 × 3, float64 | 445.9 | 267.8 | 1.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 900.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 900.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 900.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 990.0 | 594.0 | 1.67× faster |
| in-place left shift | 3 elements | 991.0 | 594.5 | 1.67× faster |
| in-place bitwise or | 3 elements | 991.0 | 594.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 390.3 | 233.8 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,350.0 | 5,000.0 | 1.67× faster |
| 2D vector subtraction | pre-existing rows | 248.0 | 148.5 | 1.67× faster |
| integer operator.multiply | 1,024 elements, int64 | 589.8 | 352.4 | 1.67× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,900.0 | 7,100.0 | 1.68× faster |
| Arguments: fromiter count | 8 Python integers | 515.2 | 307.2 | 1.68× faster |
| atleast 1d | 1,024 elements | 203.8 | 121.5 | 1.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,700.0 | 2,800.0 | 1.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,100.0 | 1,250.0 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 385.6 | 229.3 | 1.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 2,200.0 | 1.68× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.1 | 274.5 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 803.5 | 476.1 | 1.69× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,435.0 | 3,220.0 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 389.9 | 230.8 | 1.69× faster |
| log | 3 elements | 206.3 | 122.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,300.0 | 1.70× faster |
| true divide | 3 elements | 219.3 | 129.3 | 1.70× faster |
| vecdot | 1,024 elements | 715.4 | 421.5 | 1.70× faster |
| add | 1,024 elements | 446.4 | 262.5 | 1.70× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 455.8 | 267.9 | 1.70× faster |
| integer not equal | 1,024 elements, int64 | 400.0 | 234.7 | 1.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 393.4 | 230.7 | 1.71× faster |
| indices | 32 × 32 | 2,117.5 | 1,241.7 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,800.0 | 1.71× faster |
| integer maximum | 1,024 elements, int64 | 401.0 | 234.4 | 1.71× faster |
| Output reuse: degrees | 8 × 3, float64 | 356.6 | 208.4 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,189.0 | 694.0 | 1.71× faster |
| atleast 2d | 1,024 elements | 352.6 | 205.8 | 1.71× faster |
| isfinite | 1,024 elements | 308.5 | 180.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,189.0 | 693.5 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,189.0 | 693.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,300.0 | 6,000.0 | 1.72× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 544.9 | 317.4 | 1.72× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,750.0 | 1,600.0 | 1.72× faster |
| power | 1,024 elements | 6,280.6 | 3,651.3 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 408.8 | 237.6 | 1.72× faster |
| integer minimum | 1,024 elements, int64 | 406.3 | 235.8 | 1.72× faster |
| pow | 1,024 elements | 6,316.6 | 3,660.6 | 1.73× faster |
| subtract | 1,024 elements | 417.1 | 241.5 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,200.0 | 1.73× faster |
| around.decimals | 1,024 elements | 1,932.3 | 1,116.6 | 1.73× faster |
| not equal | 1,024 elements | 397.5 | 229.4 | 1.73× faster |
| right shift | 1,024 elements | 510.0 | 294.3 | 1.73× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 807.5 | 465.7 | 1.73× faster |
| trunc | 1,024 elements | 395.2 | 227.9 | 1.73× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,290.8 | 3,050.3 | 1.73× faster |
| arctan | 1,024 elements | 3,164.8 | 1,823.7 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| Output reuse: equal | 512 × 3, float64 | 535.0 | 307.5 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 535.1 | 307.5 | 1.74× faster |
| left shift | 1,024 elements | 455.6 | 261.6 | 1.74× faster |
| bitwise and | 1,024 elements | 464.7 | 266.6 | 1.74× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,649.5 | 6,100.0 | 1.75× faster |
| Output reuse: invert | 8 × 3, int64 | 277.4 | 158.7 | 1.75× faster |
| Output reuse: radians | 8 × 3, float64 | 346.8 | 198.4 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 277.4 | 158.6 | 1.75× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 728.2 | 416.2 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,900.0 | 6,800.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| in-place floor divide | 1,024 elements | 2,081.0 | 1,189.0 | 1.75× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,927.0 | 5,088.7 | 1.75× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,300.0 | 5,300.0 | 1.75× faster |
| Output reuse: greater | 512 × 3, float64 | 540.0 | 307.5 | 1.76× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 505.3 | 287.4 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 850.0 | 1.76× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,500.0 | 1.77× faster |
| arcsinh | 1,024 elements | 6,033.6 | 3,414.3 | 1.77× faster |
| fmax | 1,024 elements | 449.3 | 254.2 | 1.77× faster |
| operator.left shift | 1,024 elements | 500.2 | 282.8 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 247.2 | 139.7 | 1.77× faster |
| copy | 1,024 elements | 409.6 | 231.4 | 1.77× faster |
| Output reuse: less equal | 512 × 3, float64 | 544.9 | 307.5 | 1.77× faster |
| operator.right shift | 1,024 elements | 500.2 | 282.2 | 1.77× faster |
| size | 1,024 elements | 168.3 | 94.8 | 1.78× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.3 | 122.6 | 1.78× faster |
| operator.xor | 1,024 elements | 465.3 | 261.2 | 1.78× faster |
| fabs | 3 elements | 228.1 | 128.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: square | 8 × 3, float64 | 336.9 | 188.5 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| 3D vector addition | pre-existing rows | 246.6 | 137.8 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,500.0 | 5,300.0 | 1.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,950.0 | 2,200.0 | 1.80× faster |
| atleast 2d | 3 elements | 336.8 | 187.5 | 1.80× faster |
| rint | 1,024 elements | 375.8 | 209.0 | 1.80× faster |
| arcsin | 1,024 elements | 3,817.0 | 2,122.8 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,800.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,550.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,600.0 | 1.81× faster |
| integer operator.not equal | 1,024 elements, int64 | 417.2 | 230.5 | 1.81× faster |
| arcsinh | 3 elements | 252.4 | 139.4 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,800.0 | 5,400.0 | 1.81× faster |
| Array method: all | 1,024 elements | 806.7 | 444.5 | 1.81× faster |
| 3D vector component-wise multiplication | pre-existing rows | 247.5 | 136.2 | 1.82× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,298.0 | 713.4 | 1.82× faster |
| integer add | 1,024 elements, int64 | 435.4 | 238.6 | 1.82× faster |
| 2D vector addition | pre-existing rows | 246.7 | 135.1 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,400.0 | 4,600.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,750.0 | 2,600.0 | 1.83× faster |
| Output reuse: sign | 512 × 3, float64 | 852.1 | 466.2 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,750.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,750.0 | 2,050.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,600.0 | 4,700.0 | 1.83× faster |
| ceil | 1,024 elements | 323.0 | 176.4 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 3,933.4 | 2,147.7 | 1.83× faster |
| operator.divmod | 3 elements | 518.1 | 282.8 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,749.5 | 1,500.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| logical or | 3 elements | 216.3 | 117.9 | 1.83× faster |
| arctan2 | 3 elements | 239.6 | 130.5 | 1.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,449.5 | 4,600.0 | 1.84× faster |
| size | 3 elements | 172.3 | 93.8 | 1.84× faster |
| Output reuse: clip | 512 × 3, float64 | 1,567.3 | 853.1 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 247.1 | 134.4 | 1.84× faster |
| squeeze | 1 × 16 × 64 | 214.0 | 116.2 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,069.9 | 580.0 | 1.84× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 421.1 | 227.9 | 1.85× faster |
| logical xor | 3 elements | 222.3 | 120.2 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 4,953.9 | 2,678.3 | 1.85× faster |
| floor divide | 3 elements | 251.9 | 135.7 | 1.86× faster |
| Array method: max | 1,024 elements | 380.1 | 204.7 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,400.0 | 5,600.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| integer pow | 1,024 elements, int64 | 1,241.1 | 667.3 | 1.86× faster |
| logical and | 1,024 elements | 648.5 | 348.6 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 406.2 | 218.3 | 1.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,825.0 | 980.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,500.0 | 5,100.0 | 1.86× faster |
| integer operator.add | 1,024 elements, int64 | 453.8 | 243.4 | 1.86× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 313.8 | 168.3 | 1.86× faster |
| empty like | 3 elements | 178.5 | 95.7 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| integer add | 3 elements, int64 | 224.6 | 120.3 | 1.87× faster |
| divide | 3 elements | 223.3 | 119.6 | 1.87× faster |
| sinh | 3 elements | 257.7 | 138.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,600.0 | 4,600.0 | 1.87× faster |
| unique: return counts | 512 elements | 6,205.0 | 3,310.0 | 1.87× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| log1p | 3 elements | 242.0 | 129.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,200.0 | 4,900.0 | 1.88× faster |
| integer multiply | 3 elements, int64 | 224.7 | 119.6 | 1.88× faster |
| Arguments: take wrap | 8 × 3, float64 | 782.7 | 416.1 | 1.88× faster |
| integer power | 1,024 elements, int64 | 1,248.1 | 662.6 | 1.88× faster |
| copysign | 3 elements | 257.2 | 136.5 | 1.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,299.5 | 9,700.0 | 1.89× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| diagonal | 1 × 3 | 471.7 | 249.7 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,150.0 | 5,900.0 | 1.89× faster |
| arcsin | 3 elements | 239.1 | 126.5 | 1.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 525.1 | 277.8 | 1.89× faster |
| arange | 3 elements | 244.4 | 129.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| integer operator.power | 1,024 elements, int64 | 1,262.6 | 665.9 | 1.90× faster |
| signbit | 1,024 elements | 318.9 | 168.1 | 1.90× faster |
| Output reuse: fmin | 512 × 3, float64 | 753.0 | 396.8 | 1.90× faster |
| integer divmod | 3 elements, int64 | 504.7 | 265.7 | 1.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 1,000.0 | 1.90× faster |
| frombuffer | 3 elements | 188.7 | 99.3 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 584.6 | 307.5 | 1.90× faster |
| integer subtract | 3 elements, int64 | 225.2 | 118.4 | 1.90× faster |
| Output reuse: exp | 8 × 3, float64 | 396.3 | 208.3 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 1,050.0 | 1.90× faster |
| frombuffer | 1,024 elements | 189.2 | 99.3 | 1.91× faster |
| Output reuse: arcsin | 8 × 3, float64 | 416.1 | 218.3 | 1.91× faster |
| Output reuse: expm1 | 8 × 3, float64 | 416.1 | 218.2 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 2,150.0 | 1.91× faster |
| isscalar | 3 elements | 468.2 | 245.3 | 1.91× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 486.3 | 254.7 | 1.91× faster |
| square | 1,024 elements | 368.0 | 192.4 | 1.91× faster |
| bitwise or | 3 elements | 227.9 | 119.1 | 1.91× faster |
| Array method: min | 1,024 elements | 421.7 | 220.3 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| column stack | 1,024 elements | 1,553.4 | 809.4 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,700.0 | 6,600.0 | 1.92× faster |
| random.uniform | 1,024 elements | 4,586.2 | 2,379.8 | 1.93× faster |
| abs | 1,024 elements | 349.3 | 181.2 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,900.0 | 1.93× faster |
| left shift | 3 elements | 220.4 | 114.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,550.0 | 1.94× faster |
| integer negative | 1,024 elements, int64 | 344.2 | 177.8 | 1.94× faster |
| log2 | 3 elements | 239.1 | 123.5 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,200.0 | 4,750.0 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: reshape copy | 512 × 3, float64 | 921.5 | 475.5 | 1.94× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,050.0 | 5,699.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| fmin | 3 elements | 268.1 | 137.5 | 1.95× faster |
| Output reuse: log | 8 × 3, float64 | 406.2 | 208.3 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 406.2 | 208.3 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,400.0 | 6,350.0 | 1.95× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,800.0 | 8,600.0 | 1.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 1,100.0 | 1.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 920.0 | 470.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,900.0 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,550.0 | 1,300.0 | 1.96× faster |
| Array protocol: pickle | 3 int64 elements | 3,512.9 | 1,786.5 | 1.97× faster |
| isnan | 3 elements | 208.8 | 106.1 | 1.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,237.1 | 3,164.4 | 1.97× faster |
| copy | 3 elements | 293.9 | 148.9 | 1.97× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,227.0 | 621.0 | 1.98× faster |
| minimum | 3 elements | 225.1 | 113.9 | 1.98× faster |
| isinf | 3 elements | 208.8 | 105.6 | 1.98× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 510.2 | 257.9 | 1.98× faster |
| logical or | 1,024 elements | 680.4 | 343.9 | 1.98× faster |
| Output reuse: power | 512 × 3, float64 | 8,570.4 | 4,325.0 | 1.98× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,397.7 | 1,208.7 | 1.98× faster |
| integer divide | 1,024 elements, int64 | 1,061.0 | 534.8 | 1.98× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,317.8 | 663.8 | 1.99× faster |
| linalg.norm | 1,024 elements | 1,029.2 | 516.7 | 1.99× faster |
| maximum | 3 elements | 222.5 | 111.6 | 1.99× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 376.5 | 188.5 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 336.8 | 168.6 | 2.00× faster |
| Output reuse: log1p | 8 × 3, float64 | 435.9 | 218.2 | 2.00× faster |
| hypot | 3 elements | 223.4 | 111.8 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 336.9 | 168.6 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 3,600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,600.0 | 5,300.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,900.0 | 4,450.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,000.0 | 9,000.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,600.0 | 800.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 376.5 | 188.2 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,549.5 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,299.5 | 2.00× faster |
| Array method: astype | 3 elements | 225.4 | 112.6 | 2.00× faster |
| negative | 1,024 elements | 379.2 | 189.3 | 2.00× faster |
| absolute | 1,024 elements | 361.8 | 180.5 | 2.00× faster |
| exp | 3 elements | 239.6 | 119.5 | 2.01× faster |
| integer power | 3 elements, int64 | 221.6 | 110.3 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,011.3 | 1,000.7 | 2.01× faster |
| right shift | 3 elements | 218.7 | 108.8 | 2.01× faster |
| exp | 1,024 elements | 3,132.6 | 1,558.4 | 2.01× faster |
| integer pow | 3 elements, int64 | 223.9 | 110.9 | 2.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,499.5 | 4,700.0 | 2.02× faster |
| logical and | 3 elements | 218.5 | 108.1 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,250.0 | 2,100.0 | 2.02× faster |
| floor | 1,024 elements | 355.4 | 175.3 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,349.5 | 5,100.0 | 2.03× faster |
| empty like | 1,024 elements | 199.4 | 98.2 | 2.03× faster |
| normalize | 1,024 elements | 1,638.6 | 805.8 | 2.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,000.0 | 5,400.0 | 2.04× faster |
| fmax | 3 elements | 265.6 | 130.1 | 2.04× faster |
| Output reuse: tan | 8 × 3, float64 | 416.2 | 203.4 | 2.05× faster |
| fromiter | 3 elements | 427.0 | 208.5 | 2.05× faster |
| operator.xor | 3 elements | 246.7 | 120.4 | 2.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 6,000.0 | 2.05× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,050.0 | 1,000.0 | 2.05× faster |
| integer mod | 3 elements, int64 | 224.5 | 109.5 | 2.05× faster |
| bitwise and | 3 elements | 229.4 | 111.8 | 2.05× faster |
| integer remainder | 3 elements, int64 | 225.0 | 109.6 | 2.05× faster |
| cos | 3 elements | 205.3 | 100.0 | 2.05× faster |
| expm1 | 1,024 elements | 3,492.2 | 1,700.2 | 2.05× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,850.0 | 900.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,449.5 | 2,650.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,900.0 | 5,300.0 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| equal | 3 elements | 230.4 | 111.9 | 2.06× faster |
| Output reuse: sqrt | 8 × 3, float64 | 327.0 | 158.7 | 2.06× faster |
| Output reuse: ceil | 8 × 3, float64 | 327.0 | 158.7 | 2.06× faster |
| Output reuse: signbit | 8 × 3, float64 | 327.0 | 158.7 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,549.5 | 5,600.0 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| fmin.different | 3 elements | 238.8 | 115.7 | 2.06× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| integer equal | 3 elements, int64 | 224.2 | 108.2 | 2.07× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,100.0 | 530.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,699.5 | 1,300.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| Output reuse: sinh | 8 × 3, float64 | 475.5 | 228.1 | 2.08× faster |
| integer operator.multiply | 3 elements, int64 | 245.4 | 117.7 | 2.08× faster |
| bitwise xor | 3 elements | 249.3 | 119.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| tan | 3 elements | 211.3 | 101.1 | 2.09× faster |
| sign | 1,024 elements | 668.7 | 319.9 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: abs | 8 × 3, float64 | 331.9 | 158.7 | 2.09× faster |
| Output reuse: isinf | 8 × 3, float64 | 331.9 | 158.7 | 2.09× faster |
| integer true divide | 1,024 elements, int64 | 1,119.3 | 535.1 | 2.09× faster |
| Output reuse: floor | 8 × 3, float64 | 332.0 | 158.7 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,800.0 | 4,200.0 | 2.10× faster |
| Output reuse: cos | 8 × 3, float64 | 416.1 | 198.4 | 2.10× faster |
| integer operator.subtract | 3 elements, int64 | 246.3 | 117.4 | 2.10× faster |
| where(condition): 1d | 512 elements | 1,070.0 | 510.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| not equal | 3 elements | 224.1 | 106.7 | 2.10× faster |
| sin | 3 elements | 213.4 | 101.6 | 2.10× faster |
| 2D vector component-wise division | pre-existing rows | 242.2 | 115.3 | 2.10× faster |
| 3D vector component-wise division | pre-existing rows | 243.1 | 115.7 | 2.10× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 900.0 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 899.9 | 2.11× faster |
| integer maximum | 3 elements, int64 | 225.7 | 106.8 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| greater | 3 elements | 224.8 | 106.1 | 2.12× faster |
| sum method: out | 8 × 4 × 3, float64 | 890.0 | 420.0 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,600.0 | 5,000.0 | 2.12× faster |
| integer greater | 3 elements, int64 | 226.7 | 106.9 | 2.12× faster |
| integer operator.add | 3 elements, int64 | 246.0 | 116.0 | 2.12× faster |
| less | 3 elements | 220.3 | 103.8 | 2.12× faster |
| Output reuse: negative | 8 × 3, float64 | 336.9 | 158.7 | 2.12× faster |
| Output reuse: positive | 8 × 3, float64 | 336.9 | 158.7 | 2.12× faster |
| Output reuse: rint | 8 × 3, float64 | 336.9 | 158.7 | 2.12× faster |
| greater equal | 3 elements | 225.5 | 106.2 | 2.12× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,973.8 | 2,341.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 800.0 | 2.12× faster |
| integer not equal | 3 elements, int64 | 228.3 | 107.4 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,250.0 | 4,350.0 | 2.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,700.0 | 5,500.0 | 2.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 4,700.0 | 2.13× faster |
| integer greater equal | 3 elements, int64 | 228.0 | 107.1 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,650.0 | 5,000.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| logical not | 3 elements | 210.2 | 98.5 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,300.0 | 4,800.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,800.0 | 4,100.0 | 2.15× faster |
| integer less | 3 elements, int64 | 228.7 | 106.5 | 2.15× faster |
| Output reuse: arccos | 8 × 3, float64 | 426.1 | 198.4 | 2.15× faster |
| sign | 3 elements | 210.8 | 98.1 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,149.5 | 1,000.0 | 2.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 1,000.0 | 2.15× faster |
| integer less equal | 3 elements, int64 | 230.3 | 107.1 | 2.15× faster |
| arccos | 3 elements | 217.2 | 101.0 | 2.15× faster |
| integer abs | 3 elements, int64 | 204.1 | 94.9 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 5,300.0 | 2.15× faster |
| Output reuse: floor divide | 8 × 3, float64 | 554.9 | 257.9 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: fmax | 8 × 3, float64 | 406.2 | 188.4 | 2.16× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 2,550.0 | 2.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 406.2 | 188.2 | 2.16× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 406.2 | 188.2 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 236.2 | 109.4 | 2.16× faster |
| integer minimum | 3 elements, int64 | 226.3 | 104.6 | 2.16× faster |
| bitwise invert | 3 elements | 198.4 | 91.6 | 2.17× faster |
| integer operator.power | 3 elements, int64 | 241.3 | 111.4 | 2.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 900.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| positive | 3 elements | 215.9 | 99.6 | 2.17× faster |
| log1p | 1,024 elements | 4,567.9 | 2,106.9 | 2.17× faster |
| logical not | 1,024 elements | 640.0 | 295.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,900.0 | 4,100.0 | 2.17× faster |
| isscalar | 1,024 elements | 470.2 | 216.5 | 2.17× faster |
| sqrt | 3 elements | 186.6 | 85.9 | 2.17× faster |
| bitwise not | 3 elements | 204.7 | 94.1 | 2.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,700.0 | 2.18× faster |
| invert | 3 elements | 204.6 | 93.9 | 2.18× faster |
| integer positive | 3 elements, int64 | 204.4 | 93.8 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,250.0 | 1,950.0 | 2.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,900.0 | 5,000.0 | 2.18× faster |
| operator.floordiv | 3 elements | 240.9 | 110.5 | 2.18× faster |
| Output reuse: log | 512 × 3, float64 | 4,498.2 | 2,063.3 | 2.18× faster |
| Output reuse: fmin | 8 × 3, float64 | 411.2 | 188.5 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: isnan | 8 × 3, float64 | 346.7 | 158.7 | 2.18× faster |
| Output reuse: isfinite | 8 × 3, float64 | 346.7 | 158.7 | 2.18× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,498.2 | 2,058.3 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,600.0 | 2.19× faster |
| Output reuse: log10 | 8 × 3, float64 | 455.7 | 208.3 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,550.0 | 2.19× faster |
| tan | 1,024 elements | 4,211.6 | 1,919.3 | 2.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 990.8 | 450.8 | 2.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 980.9 | 445.9 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,070.1 | 486.1 | 2.20× faster |
| shape | 1,024 elements | 155.4 | 70.5 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,300.0 | 1,950.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,450.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,500.0 | 3,850.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,500.0 | 4,300.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 20,824.6 | 9,422.8 | 2.21× faster |
| integer absolute | 3 elements, int64 | 200.4 | 90.6 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,300.0 | 2.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 3D vector absolute value | pre-existing rows | 207.0 | 93.4 | 2.22× faster |
| Output reuse: invert | 512 × 3, int64 | 605.0 | 272.8 | 2.22× faster |
| Output reuse: left shift | 512 × 3, int64 | 704.3 | 317.5 | 2.22× faster |
| shape | 3 elements | 156.4 | 70.5 | 2.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.8 | 445.9 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 900.0 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 241.2 | 108.5 | 2.22× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,450.0 | 4,700.0 | 2.22× faster |
| bool | scalar 3 | 166.8 | 75.0 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,900.0 | 4,900.0 | 2.22× faster |
| 2D vector absolute value | pre-existing rows | 204.4 | 91.8 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,900.0 | 2,200.0 | 2.23× faster |
| integer operator.remainder | 3 elements, int64 | 234.6 | 105.3 | 2.23× faster |
| Output reuse: hypot | 8 × 3, float64 | 475.6 | 213.3 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,899.5 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| integer negative | 3 elements, int64 | 207.3 | 92.9 | 2.23× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 850.0 | 2.24× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 850.0 | 2.24× faster |
| Output reuse: remainder | 8 × 3, float64 | 554.9 | 248.0 | 2.24× faster |
| expm1 | 3 elements | 242.0 | 108.1 | 2.24× faster |
| Output reuse: positive | 512 × 3, float64 | 733.1 | 327.4 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 2,500.0 | 2.24× faster |
| diag | 32 elements | 867.4 | 386.3 | 2.25× faster |
| operator.left shift | 3 elements | 251.0 | 111.7 | 2.25× faster |
| Output reuse: fabs | 8 × 3, float64 | 356.7 | 158.7 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| integer operator.bitwise and | 3 elements, int64 | 266.0 | 118.2 | 2.25× faster |
| Array method: max | 3 elements | 351.3 | 155.7 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,800.0 | 3,900.0 | 2.26× faster |
| Output reuse: sin | 8 × 3, float64 | 426.1 | 188.5 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,300.0 | 1,900.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,300.0 | 1,900.0 | 2.26× faster |
| signbit | 3 elements | 238.1 | 105.2 | 2.26× faster |
| integer positive | 1,024 elements, int64 | 399.9 | 176.4 | 2.27× faster |
| result type | 1,024 elements | 152.5 | 67.2 | 2.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: minimum | 8 × 3, float64 | 406.2 | 178.6 | 2.27× faster |
| Output reuse: copysign | 8 × 3, float64 | 406.2 | 178.5 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 4,696.4 | 2,063.2 | 2.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,337.6 | 584.6 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 400.2 | 174.9 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,300.0 | 5,800.0 | 2.29× faster |
| Output reuse: round | 8 × 3, float64 | 683.6 | 297.6 | 2.30× faster |
| integer operator.less | 3 elements, int64 | 253.6 | 110.4 | 2.30× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 4,700.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,500.0 | 2.30× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,649.5 | 1,150.0 | 2.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 708.4 | 307.2 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.equal | 3 elements, int64 | 244.7 | 105.9 | 2.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| less equal | 3 elements | 233.1 | 100.8 | 2.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,550.0 | 2.31× faster |
| abs | 3 elements | 208.5 | 90.1 | 2.31× faster |
| integer operator.not equal | 3 elements, int64 | 247.4 | 106.9 | 2.31× faster |
| integer operator.greater equal | 3 elements, int64 | 246.5 | 106.5 | 2.31× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,333.3 | 4,027.3 | 2.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,700.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,700.0 | 4,600.0 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 247.2 | 106.1 | 2.33× faster |
| integer operator.positive | 3 elements, int64 | 213.5 | 91.6 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 600.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 899.5 | 2.33× faster |
| 3D vector unary plus | pre-existing rows | 223.8 | 95.8 | 2.34× faster |
| reshape | 1,024 elements | 451.8 | 193.1 | 2.34× faster |
| result type | 3 elements | 153.3 | 65.3 | 2.35× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,479.1 | 2,331.1 | 2.35× faster |
| floor | 3 elements | 211.0 | 89.7 | 2.35× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 850.0 | 2.35× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,608.6 | 2,803.9 | 2.36× faster |
| divmod | 1,024 elements | 4,548.5 | 1,929.7 | 2.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,500.0 | 6,999.5 | 2.36× faster |
| operator.right shift | 3 elements | 257.1 | 109.0 | 2.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 2,500.0 | 2.36× faster |
| Array method: min | 3 elements | 311.6 | 132.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,500.0 | 3,600.0 | 2.36× faster |
| negative | 3 elements | 212.6 | 90.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| integer operator.less equal | 3 elements, int64 | 251.8 | 106.4 | 2.37× faster |
| diag | 3 elements | 691.1 | 291.9 | 2.37× faster |
| Output reuse: power | 8 × 3, float64 | 634.1 | 267.8 | 2.37× faster |
| Output reuse: copysign | 512 × 3, float64 | 916.5 | 386.8 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,900.0 | 4,600.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,900.0 | 4,600.0 | 2.37× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| column stack | 3 elements | 1,051.5 | 443.4 | 2.37× faster |
| Array method: prod | 3 elements | 389.7 | 164.3 | 2.37× faster |
| integer operator.invert | 3 elements, int64 | 218.7 | 92.2 | 2.37× faster |
| integer operator.negative | 1,024 elements, int64 | 392.4 | 165.3 | 2.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| integer operator.negative | 3 elements, int64 | 218.5 | 92.0 | 2.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,600.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D vector unary plus | pre-existing rows | 222.7 | 93.2 | 2.39× faster |
| bitwise not | 1,024 elements | 417.8 | 174.4 | 2.40× faster |
| integer operator.positive | 1,024 elements, int64 | 413.1 | 172.4 | 2.40× faster |
| invert | 1,024 elements | 416.4 | 173.7 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,336.0 | 972.1 | 2.40× faster |
| integer operator.invert | 1,024 elements, int64 | 418.2 | 174.0 | 2.40× faster |
| Output reuse: less equal | 8 × 3, float64 | 406.3 | 168.7 | 2.41× faster |
| Output reuse: equal | 8 × 3, float64 | 406.2 | 168.6 | 2.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 406.2 | 168.6 | 2.41× faster |
| Output reuse: less | 8 × 3, float64 | 406.2 | 168.6 | 2.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 406.2 | 168.6 | 2.41× faster |
| Output reuse: greater | 8 × 3, float64 | 406.3 | 168.6 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,100.0 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,349.5 | 5,100.0 | 2.42× faster |
| integer operator.absolute | 3 elements, int64 | 217.7 | 89.9 | 2.42× faster |
| vstack | 1,024 elements | 1,479.5 | 610.1 | 2.43× faster |
| bitwise invert | 1,024 elements | 408.5 | 168.3 | 2.43× faster |
| hypot | 1,024 elements | 3,737.4 | 1,537.9 | 2.43× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,769.3 | 1,139.4 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.2 | 172.4 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,850.0 | 2,400.0 | 2.44× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,377.2 | 564.8 | 2.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 2,250.0 | 2.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 980.0 | 400.0 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,550.0 | 2.45× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,575.9 | 1,458.2 | 2.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 2,650.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,250.0 | 5,400.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,699.5 | 1,100.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 2,200.0 | 2.45× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,300.0 | 1,750.0 | 2.46× faster |
| log2 | 1,024 elements | 3,421.7 | 1,391.2 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 1,300.0 | 2.46× faster |
| absolute | 3 elements | 221.2 | 89.8 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,950.0 | 1,600.0 | 2.47× faster |
| Output reuse: subtract | 8 × 3, float64 | 465.6 | 188.5 | 2.47× faster |
| Output reuse: divide | 8 × 3, float64 | 465.6 | 188.5 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 465.7 | 188.4 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,050.0 | 2.48× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,950.0 | 4,400.0 | 2.49× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,950.0 | 4,400.0 | 2.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,250.0 | 2.49× faster |
| log | 1,024 elements | 3,381.6 | 1,355.5 | 2.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,999.5 | 4,000.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,049.5 | 4,000.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,900.0 | 1,950.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,750.0 | 2.51× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 673.7 | 267.5 | 2.52× faster |
| Output reuse: add | 8 × 3, float64 | 475.6 | 188.5 | 2.52× faster |
| int64 | scalar 1,024 | 181.7 | 72.0 | 2.52× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,600.0 | 4,200.0 | 2.52× faster |
| Output reuse: maximum | 8 × 3, float64 | 475.6 | 188.4 | 2.52× faster |
| arccos | 1,024 elements | 4,274.9 | 1,693.1 | 2.52× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 950.0 | 2.53× faster |
| full | 1,024 elements | 602.1 | 238.1 | 2.53× faster |
| Arguments: reshape copy | 8 × 3, float64 | 703.4 | 277.4 | 2.54× faster |
| 2D vector negation | pre-existing rows | 226.0 | 89.1 | 2.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,700.0 | 5,400.0 | 2.54× faster |
| copysign | 1,024 elements | 687.1 | 270.6 | 2.54× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,060.2 | 416.6 | 2.54× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,789.2 | 1,487.9 | 2.55× faster |
| intp | scalar 1,024 | 186.2 | 73.0 | 2.55× faster |
| array equal | 1,024 elements | 973.6 | 381.4 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.0 | 1,350.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 3D vector negation | pre-existing rows | 225.3 | 88.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,400.0 | 2.57× faster |
| unravel index | 1,024 elements | 1,739.7 | 676.2 | 2.57× faster |
| searchsorted | 1,024 elements | 8,381.7 | 3,251.5 | 2.58× faster |
| round.decimals | 3 elements | 1,451.7 | 562.5 | 2.58× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 240.8 | 93.3 | 2.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 740.0 | 2.58× faster |
| Arguments: index tuple | 512 × 3, float64 | 921.4 | 356.7 | 2.58× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,842.9 | 713.4 | 2.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,900.0 | 2.59× faster |
| sort | 3 elements, non-monotonic | 500.5 | 193.1 | 2.59× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,610.0 | 620.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| vstack | 3 elements | 1,168.0 | 448.9 | 2.60× faster |
| integer abs | 1,024 elements, int64 | 433.2 | 166.4 | 2.60× faster |
| array equiv | 1,024 elements | 1,140.7 | 437.5 | 2.61× faster |
| around.decimals | 3 elements | 1,461.2 | 560.0 | 2.61× faster |
| int64 | scalar 3 | 188.2 | 72.0 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,100.0 | 5,000.0 | 2.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,965.0 | 750.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,605.0 | 610.0 | 2.63× faster |
| count nonzero | 3 elements | 209.5 | 79.4 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,080.0 | 785.0 | 2.65× faster |
| cos | 1,024 elements | 4,073.9 | 1,537.0 | 2.65× faster |
| arctan2 | 1,024 elements | 7,547.0 | 2,842.8 | 2.65× faster |
| repeat | 1,024 elements | 1,721.3 | 647.4 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,300.0 | 5,000.0 | 2.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 2,099.5 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 16,417.4 | 6,143.0 | 2.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,350.0 | 2.68× faster |
| ceil | 3 elements | 227.0 | 84.5 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,300.0 | 2.69× faster |
| sin out | 512 elements | 1,940.0 | 720.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,199.5 | 2,300.0 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,273.1 | 3,065.1 | 2.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,850.0 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,729.9 | 640.0 | 2.70× faster |
| Output reuse: sin | 512 × 3, float64 | 4,983.7 | 1,840.1 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,150.0 | 4,850.0 | 2.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,979.9 | 730.0 | 2.71× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,850.0 | 4,000.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| reshape | 3 elements | 474.6 | 174.8 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| eye | 32 × 32 | 853.1 | 312.5 | 2.73× faster |
| Output reuse: right shift | 8 × 3, int64 | 460.7 | 168.7 | 2.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| nonzero | 3 elements | 389.2 | 142.0 | 2.74× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 5,900.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,349.5 | 4,849.5 | 2.75× faster |
| Output reuse: left shift | 8 × 3, int64 | 465.6 | 168.7 | 2.76× faster |
| divmod | 3 elements | 541.1 | 196.0 | 2.76× faster |
| Array method: any | 3 elements | 662.8 | 239.8 | 2.76× faster |
| Output reuse: stack | 8 × 3, float64 | 1,461.4 | 525.7 | 2.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| sin | 1,024 elements | 3,975.3 | 1,426.1 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,000.0 | 2.80× faster |
| Arguments: searchsorted right | 512 elements | 693.6 | 247.7 | 2.80× faster |
| trace | 1 × 3 | 675.7 | 241.3 | 2.80× faster |
| eye | 2 × 2 | 644.8 | 229.1 | 2.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,100.0 | 1,100.0 | 2.82× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,430.3 | 2,281.5 | 2.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,800.0 | 1,700.0 | 2.82× faster |
| Output reuse: sum | 512 × 3, float64 | 4,205.8 | 1,488.0 | 2.83× faster |
| full like | 1,024 elements | 747.9 | 264.4 | 2.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| Output reuse: clip | 8 × 3, float64 | 1,238.5 | 436.5 | 2.84× faster |
| unravel index | 3 elements | 508.9 | 179.2 | 2.84× faster |
| sinh | 1,024 elements | 5,892.3 | 2,070.3 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| bool | scalar 1,024 | 185.2 | 65.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 361.2 | 125.9 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,750.0 | 1,300.0 | 2.88× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 544.9 | 188.5 | 2.89× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,350.0 | 4,600.0 | 2.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,800.0 | 1,650.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,400.0 | 4,600.0 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| random.randint | 1,024 elements | 7,905.7 | 2,710.3 | 2.92× faster |
| Output reuse: right shift | 512 × 3, int64 | 813.4 | 277.8 | 2.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| transpose | 16 × 64 | 309.3 | 105.3 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,900.0 | 2.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| ones | 1,024 elements | 698.5 | 236.7 | 2.95× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,626.3 | 1,228.6 | 2.95× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,842.9 | 624.2 | 2.95× faster |
| where(condition): 2d | 512 × 2 | 4,110.0 | 1,390.0 | 2.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,050.0 | 1,700.0 | 2.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,950.0 | 2,000.0 | 2.97× faster |
| Array protocol: repr | 1,024 int64 elements | 16,251.9 | 5,461.0 | 2.98× faster |
| Arguments: interp period | 512 elements | 8,188.8 | 2,734.6 | 2.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 1,100.0 | 3.00× faster |
| Arguments: full like shape | 8 × 3, float64 | 743.1 | 247.7 | 3.00× faster |
| Arguments: std correction | 512 × 3, float64 | 14,059.4 | 4,686.4 | 3.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 921.4 | 307.1 | 3.00× faster |
| broadcast arrays | 3 elements | 845.5 | 281.0 | 3.01× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.3 | 416.2 | 3.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,200.0 | 2,049.5 | 3.03× faster |
| trace | 32 × 32 | 720.4 | 237.8 | 3.03× faster |
| stack | 3 elements | 1,210.2 | 399.1 | 3.03× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,670.0 | 550.0 | 3.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,842.9 | 604.4 | 3.05× faster |
| Array method: sum | 1,024 elements | 487.8 | 159.6 | 3.06× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 580.0 | 3.07× faster |
| Arguments: unique equal nan | 512 elements | 6,905.8 | 2,249.0 | 3.07× faster |
| Array method: any | 1,024 elements | 798.3 | 259.7 | 3.07× faster |
| Array protocol: iter | 3 int64 elements | 427.8 | 139.0 | 3.08× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 975.9 | 317.0 | 3.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,145.0 | 695.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| matmul | 3 elements | 416.8 | 134.6 | 3.10× faster |
| positive | 1,024 elements | 562.8 | 181.7 | 3.10× faster |
| all | 1,024 elements | 1,142.7 | 368.8 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| nanmax | 1,024 elements, finite/NaN | 1,631.9 | 525.3 | 3.11× faster |
| outer | 1,024 elements | 6,098.0 | 1,960.1 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,605.1 | 515.8 | 3.11× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,095.0 | 350.0 | 3.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| array equal | 3 elements | 732.1 | 233.6 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| flatnonzero | 3 elements | 725.9 | 231.4 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,400.0 | 1,400.0 | 3.14× faster |
| transpose | 1 × 3 | 304.3 | 96.8 | 3.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 950.0 | 3.16× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 595.0 | 3.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,200.0 | 3.17× faster |
| nanmin | 1,024 elements, finite/NaN | 1,650.8 | 521.3 | 3.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 753.0 | 237.7 | 3.17× faster |
| argmax | 1,024 elements | 966.7 | 304.8 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,650.0 | 1,150.0 | 3.17× faster |
| Output reuse: argmax | 8 × 3, float64 | 693.5 | 218.2 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| array equiv | 3 elements | 1,009.8 | 315.9 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: ones like shape | 8 × 3, float64 | 762.9 | 237.8 | 3.21× faster |
| linspace: dtype=float64 | 512 samples | 2,859.9 | 890.0 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,750.0 | 2,100.0 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,150.0 | 3.22× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 861.9 | 267.5 | 3.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,900.0 | 900.0 | 3.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,900.0 | 900.0 | 3.22× faster |
| random.rand | 3 elements | 373.4 | 115.7 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,745.0 | 540.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| stack | 1,024 elements | 1,903.6 | 586.6 | 3.25× faster |
| Array method: prod | 1,024 elements | 1,404.6 | 432.4 | 3.25× faster |
| isneginf | 1,024 elements | 990.5 | 304.5 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,300.0 | 3.26× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,794.9 | 550.0 | 3.26× faster |
| frombuffer.offset | 3 elements | 359.0 | 109.7 | 3.27× faster |
| Output reuse: std | 512 × 3, float64 | 13,748.5 | 4,200.9 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,899.5 | 4,850.0 | 3.28× faster |
| fliplr | 1,024 elements | 277.0 | 84.4 | 3.28× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 471.8 | 142.5 | 3.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,650.0 | 800.0 | 3.31× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,019.0 | 1,815.3 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,299.5 | 2,200.0 | 3.32× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 464.4 | 139.8 | 3.32× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,272.3 | 4,285.2 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| frombuffer.offset | 1,024 elements | 367.9 | 109.7 | 3.35× faster |
| 2D vector addition | indexed row, tuple as right operand | 479.8 | 142.8 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,250.0 | 3.36× faster |
| integer remainder | 1,024 elements, int64 | 1,479.2 | 440.2 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D vector addition | indexed row, tuple as left operand | 480.4 | 142.7 | 3.37× faster |
| diff | 1,024 elements | 1,512.8 | 449.3 | 3.37× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 482.4 | 143.2 | 3.37× faster |
| Output reuse: argmin | 8 × 3, float64 | 703.5 | 208.3 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,300.0 | 3.38× faster |
| integer mod | 1,024 elements, int64 | 1,485.7 | 438.6 | 3.39× faster |
| integer divide | 3 elements, int64 | 466.3 | 137.3 | 3.40× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 484.7 | 142.6 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 493.6 | 144.6 | 3.41× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,747.2 | 4,022.6 | 3.42× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 486.4 | 142.3 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,000.0 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,800.0 | 1,400.0 | 3.43× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 713.3 | 208.0 | 3.43× faster |
| Array method: sum | 3 elements | 336.4 | 97.9 | 3.44× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,295.7 | 1,540.7 | 3.44× faster |
| matmul | 1,024 elements | 741.2 | 215.0 | 3.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,500.0 | 435.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| fliplr | 3 elements | 260.7 | 75.5 | 3.45× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 500.1 | 144.8 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,799.5 | 1,100.0 | 3.45× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,498.9 | 433.8 | 3.46× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,468.8 | 1,289.5 | 3.47× faster |
| broadcast arrays | 1,024 elements | 834.6 | 240.8 | 3.47× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,665.0 | 480.0 | 3.47× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 498.6 | 143.6 | 3.47× faster |
| Arguments: searchsorted right | 8 elements | 653.9 | 188.3 | 3.47× faster |
| 3D vector addition | indexed row, tuple as right operand | 496.0 | 142.8 | 3.47× faster |
| Output reuse: mean | 512 × 3, float64 | 5,142.2 | 1,478.0 | 3.48× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,570.4 | 450.8 | 3.48× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,512.3 | 1,005.6 | 3.49× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,815.2 | 1,377.2 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 503.6 | 143.7 | 3.50× faster |
| nonzero | 1,024 elements | 1,930.8 | 550.6 | 3.51× faster |
| log10 | 1,024 elements | 4,961.2 | 1,413.0 | 3.51× faster |
| Arguments: fromiter count | 512 Python integers | 6,925.6 | 1,971.7 | 3.51× faster |
| Output reuse: radians | 512 × 3, float64 | 1,466.4 | 416.6 | 3.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,690.0 | 480.0 | 3.52× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.0 | 530.0 | 3.53× faster |
| intp | scalar 3 | 219.9 | 62.1 | 3.54× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 524.6 | 147.9 | 3.55× faster |
| squared distance | 1,024 elements | 1,032.5 | 290.7 | 3.55× faster |
| ix  | 1,024 elements | 1,552.6 | 437.1 | 3.55× faster |
| integer operator.matmul | 3 elements, int64 | 423.9 | 119.2 | 3.56× faster |
| diff | 3 elements | 1,292.4 | 362.9 | 3.56× faster |
| linspace: dtype=int64 | 512 samples | 3,460.0 | 970.0 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,000.0 | 1,400.0 | 3.57× faster |
| 3D vector addition | indexed row, tuple as left operand | 512.6 | 143.5 | 3.57× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,845.0 | 515.8 | 3.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,499.5 | 3,200.0 | 3.59× faster |
| deg2rad | 1,024 elements | 1,018.6 | 283.4 | 3.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| meshgrid | two 32-element vectors | 7,182.6 | 1,994.4 | 3.60× faster |
| where | 3 elements | 450.3 | 124.6 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,300.0 | 3.62× faster |
| linspace: dtype=bool | 512 samples | 3,115.0 | 860.0 | 3.62× faster |
| moveaxis | 1 × 3 | 1,864.3 | 513.9 | 3.63× faster |
| identity | 32 × 32 | 1,277.6 | 352.1 | 3.63× faster |
| vecdot | 3 elements | 346.1 | 95.3 | 3.63× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,904.4 | 1,347.4 | 3.64× faster |
| moveaxis | 16 × 64 | 1,854.4 | 509.4 | 3.64× faster |
| flatnonzero | 1,024 elements | 2,226.2 | 611.2 | 3.64× faster |
| ones like | 1,024 elements | 885.3 | 243.0 | 3.64× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 521.4 | 142.9 | 3.65× faster |
| cumprod | 1,024 elements | 4,020.9 | 1,101.6 | 3.65× faster |
| linspace: retstep=True | 512 samples | 2,670.0 | 730.0 | 3.66× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,198.9 | 327.4 | 3.66× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,091.1 | 297.6 | 3.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,540.0 | 420.0 | 3.67× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,456.5 | 396.8 | 3.67× faster |
| 2D vector subtraction | existing row, tuple as right operand | 394.1 | 107.2 | 3.68× faster |
| radians | 1,024 elements | 1,041.3 | 282.9 | 3.68× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,057.1 | 1,101.1 | 3.68× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 391.7 | 106.1 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 489.7 | 132.5 | 3.70× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 398.7 | 107.7 | 3.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,213.7 | 327.4 | 3.71× faster |
| fromiter | 1,024 elements | 12,851.5 | 3,460.5 | 3.71× faster |
| 2D vector subtraction | existing row, tuple as left operand | 401.7 | 108.0 | 3.72× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 398.5 | 106.9 | 3.73× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,310.0 | 350.0 | 3.74× faster |
| ix  | 3 elements | 1,553.4 | 414.9 | 3.74× faster |
| where | 1,024 elements | 1,002.0 | 267.5 | 3.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 393.7 | 104.6 | 3.76× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,119.6 | 297.3 | 3.77× faster |
| 2D vector addition | existing row, tuple as left operand | 399.7 | 106.1 | 3.77× faster |
| Array method: all | 3 elements | 565.1 | 150.0 | 3.77× faster |
| 2D vector addition | existing row, tuple as right operand | 401.7 | 106.2 | 3.78× faster |
| Output reuse: var | 512 × 3, float64 | 13,133.5 | 3,466.9 | 3.79× faster |
| zeros like: dtype=bool | 8 elements | 720.0 | 190.0 | 3.79× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,350.0 | 1,400.0 | 3.82× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,643.0 | 1,983.9 | 3.85× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,470.0 | 380.0 | 3.87× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 410.2 | 105.9 | 3.87× faster |
| integer true divide | 3 elements, int64 | 489.8 | 126.2 | 3.88× faster |
| hstack | 1,024 elements | 1,290.9 | 332.3 | 3.88× faster |
| 3D vector subtraction | existing row, tuple as right operand | 413.6 | 106.4 | 3.89× faster |
| 3D vector subtraction | existing row, tuple as left operand | 419.2 | 107.8 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 414.7 | 106.6 | 3.89× faster |
| 3D vector addition | existing row, tuple as left operand | 417.1 | 106.5 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| 3D vector addition | existing row, tuple as right operand | 413.9 | 105.4 | 3.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 422.1 | 107.0 | 3.94× faster |
| around | 1,024 elements | 812.7 | 205.0 | 3.96× faster |
| take | 3 elements | 612.2 | 154.4 | 3.97× faster |
| rollaxis | 1 × 3 | 472.7 | 119.2 | 3.97× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 411.1 | 103.5 | 3.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| zeros like: dtype=int | 8 elements | 720.0 | 180.0 | 4.00× faster |
| zeros like: dtype=float | 8 elements | 720.0 | 180.0 | 4.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,083.1 | 520.7 | 4.00× faster |
| ravel multi index | 3 elements | 584.9 | 145.0 | 4.03× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,438.0 | 852.1 | 4.03× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,980.0 | 490.0 | 4.04× faster |
| broadcast shapes | 1,024 elements | 826.2 | 204.1 | 4.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,470.0 | 610.0 | 4.05× faster |
| identity | 2 × 2 | 1,014.3 | 249.5 | 4.07× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,400.0 | 2,800.0 | 4.07× faster |
| Arguments: var correction | 512 × 3, float64 | 13,717.5 | 3,368.7 | 4.07× faster |
| full like | 3 elements | 513.3 | 125.0 | 4.11× faster |
| broadcast shapes | 3 elements | 885.2 | 214.5 | 4.13× faster |
| isposinf | 1,024 elements | 1,267.2 | 307.0 | 4.13× faster |
| unique: return index | 512 elements | 7,350.0 | 1,780.0 | 4.13× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,570.0 | 380.0 | 4.13× faster |
| integer operator.true divide | 3 elements, int64 | 506.6 | 122.4 | 4.14× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,646.6 | 396.8 | 4.15× faster |
| Output reuse: amax | 512 × 3, float64 | 7,203.1 | 1,726.0 | 4.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,753.0 | 4,968.9 | 4.18× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,359.5 | 1,040.3 | 4.19× faster |
| degrees | 1,024 elements | 1,019.7 | 242.5 | 4.20× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,725.0 | 410.0 | 4.21× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,293.0 | 307.2 | 4.21× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,400.0 | 2,700.0 | 4.22× faster |
| full | 3 elements | 406.2 | 96.2 | 4.22× faster |
| rad2deg | 1,024 elements | 1,022.3 | 241.5 | 4.23× faster |
| interp | 1,024 elements | 2,945.6 | 694.1 | 4.24× faster |
| zeros like: dtype=int | 512 elements | 870.0 | 205.0 | 4.24× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,712.6 | 3,230.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,225.7 | 990.8 | 4.26× faster |
| repeat | 3 elements | 580.9 | 136.0 | 4.27× faster |
| zeros like: dtype=float | 512 elements | 855.0 | 200.0 | 4.28× faster |
| 2D vector cross product | pre-existing rows | 320.6 | 74.7 | 4.29× faster |
| linspace: endpoint=False | 512 samples | 2,490.0 | 580.0 | 4.29× faster |
| rollaxis | 16 × 64 | 482.1 | 112.2 | 4.30× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 25,664.9 | 5,950.0 | 4.31× faster |
| broadcast to | 1,024 elements | 1,509.8 | 350.0 | 4.31× faster |
| expand dims | 1,024 elements | 1,123.0 | 259.7 | 4.32× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,458.2 | 337.2 | 4.32× faster |
| operator.matmul | 3 elements | 370.4 | 85.4 | 4.34× faster |
| Array protocol: iter | 1,024 int64 elements | 21,233.5 | 4,895.5 | 4.34× faster |
| distance | 1,024 elements | 1,415.3 | 325.6 | 4.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 1,400.0 | 4.36× faster |
| Output reuse: logical xor | 8 × 3, float64 | 822.3 | 188.5 | 4.36× faster |
| cumsum | 1,024 elements | 3,766.9 | 856.5 | 4.40× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,359.0 | 307.5 | 4.42× faster |
| array split | 1,024 elements | 4,060.3 | 917.0 | 4.43× faster |
| dot | 1,024 elements | 648.3 | 146.4 | 4.43× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,399.5 | 2,800.0 | 4.43× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,669.8 | 6,465.0 | 4.43× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,099.5 | 2,700.0 | 4.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,200.0 | 2,700.0 | 4.52× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,910.0 | 2,853.5 | 4.52× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,130.0 | 470.0 | 4.53× faster |
| array split | 3 elements | 3,504.2 | 772.5 | 4.54× faster |
| round | 1,024 elements | 820.0 | 180.0 | 4.56× faster |
| ptp | 1,024 elements | 1,433.4 | 314.5 | 4.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,537.8 | 990.8 | 4.58× faster |
| clip | 1,024 elements | 1,601.8 | 348.9 | 4.59× faster |
| expand dims | 3 elements | 1,134.5 | 246.8 | 4.60× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 925.0 | 200.0 | 4.62× faster |
| Array method: mean | 1,024 elements | 1,472.1 | 317.8 | 4.63× faster |
| bincount | 1,024 elements | 1,124.5 | 242.3 | 4.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,879.8 | 5,570.0 | 4.65× faster |
| broadcast to | 3 elements | 1,511.8 | 324.7 | 4.66× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,010.0 | 430.0 | 4.67× faster |
| Output reuse: take | 512 × 3, float64 | 1,854.9 | 396.7 | 4.68× faster |
| Output reuse: logical and | 8 × 3, float64 | 881.8 | 188.5 | 4.68× faster |
| Output reuse: logical or | 8 × 3, float64 | 881.8 | 188.5 | 4.68× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,702.7 | 1,431.7 | 4.68× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 190.0 | 4.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,100.0 | 1,300.0 | 4.69× faster |
| interp.unordered | 3 elements | 471.7 | 100.3 | 4.70× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,025.0 | 430.0 | 4.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| meshgrid | two 3-element vectors | 6,480.1 | 1,373.3 | 4.72× faster |
| 2D vector dot product | pre-existing rows | 320.0 | 67.8 | 4.72× faster |
| 3D vector dot product | pre-existing rows | 323.5 | 68.5 | 4.72× faster |
| squared length | 1,024 elements | 677.7 | 143.5 | 4.72× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,444.9 | 5,585.0 | 4.73× faster |
| Output reuse: prod | 512 × 3, float64 | 4,007.7 | 843.2 | 4.75× faster |
| split | 3 elements | 3,971.9 | 834.1 | 4.76× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,551.3 | 535.0 | 4.77× faster |
| array | 1,024 elements | 16,989.2 | 3,555.1 | 4.78× faster |
| dot | 3 elements | 319.5 | 66.6 | 4.80× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,525.8 | 317.1 | 4.81× faster |
| operator.matmul | 1,024 elements | 736.3 | 152.9 | 4.82× faster |
| split | 1,024 elements | 4,506.6 | 933.4 | 4.83× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,109.7 | 227.9 | 4.87× faster |
| Output reuse: isneginf | 8 × 3, float64 | 772.8 | 158.7 | 4.87× faster |
| Output reuse: stack | 512 × 3, float64 | 4,726.7 | 967.1 | 4.89× faster |
| interp | 3 elements | 490.0 | 99.8 | 4.91× faster |
| prod | 1,024 elements | 1,890.2 | 383.9 | 4.92× faster |
| inner | 1,024 elements | 750.2 | 150.9 | 4.97× faster |
| argwhere | 1,024 elements | 3,054.7 | 613.7 | 4.98× faster |
| Output reuse: prod | 8 × 3, float64 | 1,089.9 | 218.2 | 4.99× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,229.2 | 445.9 | 5.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,550.0 | 1,300.0 | 5.04× faster |
| amax | 1,024 elements | 845.4 | 167.7 | 5.04× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,654.6 | 326.9 | 5.06× faster |
| Output reuse: sum | 8 × 3, float64 | 1,159.2 | 228.2 | 5.08× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 450.0 | 5.09× faster |
| argmin | 3 elements | 655.4 | 128.1 | 5.12× faster |
| amin | 1,024 elements | 922.0 | 179.4 | 5.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,662.9 | 1,473.0 | 5.20× faster |
| squared length | 3 elements | 329.0 | 62.8 | 5.24× faster |
| 2D vector squared length | pre-existing rows | 358.8 | 67.8 | 5.29× faster |
| Output reuse: amax | 8 × 3, float64 | 1,208.8 | 228.2 | 5.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,850.0 | 1,100.0 | 5.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| Output reuse: take | 8 × 3, float64 | 961.1 | 178.5 | 5.38× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,654.6 | 307.2 | 5.39× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,246.3 | 971.0 | 5.40× faster |
| vector norm: ord=1, axis=0 | 8 elements | 980.0 | 180.0 | 5.44× faster |
| Arguments: index memoryview | 8 × 3, float64 | 921.4 | 168.5 | 5.47× faster |
| inner | 3 elements | 424.0 | 77.4 | 5.48× faster |
| diagflat | 32 elements | 2,343.9 | 426.0 | 5.50× faster |
| Output reuse: all | 8 × 3, float64 | 1,149.3 | 208.3 | 5.52× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,346.0 | 1,149.3 | 5.52× faster |
| linalg.det | 32 × 32 | 5,490.5 | 990.4 | 5.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 1,100.0 | 5.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,100.0 | 5.55× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,455.0 | 440.0 | 5.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,496.1 | 267.5 | 5.59× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 580.0 | 5.60× faster |
| 3D vector squared length | pre-existing rows | 358.7 | 64.0 | 5.60× faster |
| Output reuse: any | 8 × 3, float64 | 1,169.1 | 208.4 | 5.61× faster |
| determinant | 32 × 32 | 5,568.1 | 989.2 | 5.63× faster |
| hstack | 3 elements | 855.9 | 151.9 | 5.63× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,400.0 | 2,200.0 | 5.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| Output reuse: amin | 8 × 3, float64 | 1,233.5 | 218.2 | 5.65× faster |
| Arguments: unique options | 512 elements | 14,039.5 | 2,476.9 | 5.67× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,612.6 | 813.4 | 5.67× faster |
| argmin | 1,024 elements | 935.9 | 164.3 | 5.70× faster |
| std | 1,024 elements | 5,359.1 | 940.3 | 5.70× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 405.0 | 5.70× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,340.0 | 410.0 | 5.71× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,524.9 | 440.0 | 5.74× faster |
| Array method: mean | 3 elements | 1,279.9 | 222.9 | 5.74× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,281.6 | 1,091.2 | 5.76× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,669.9 | 2,520.0 | 5.82× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,694.9 | 1,490.0 | 5.84× faster |
| unique: return index | 8 elements | 2,395.0 | 410.0 | 5.84× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,785.0 | 1,490.0 | 5.90× faster |
| ones | 3 elements | 504.7 | 85.6 | 5.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,114.9 | 1,530.0 | 5.96× faster |
| Output reuse: isposinf | 8 × 3, float64 | 951.1 | 158.8 | 5.99× faster |
| Output reuse: amin | 512 × 3, float64 | 7,381.5 | 1,230.0 | 6.00× faster |
| Array protocol: contains | 1,024 int64 elements | 1,040.6 | 173.0 | 6.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 1,100.0 | 6.09× faster |
| linspace: dtype=int64 | 8 samples | 2,915.0 | 470.0 | 6.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,900.0 | 950.0 | 6.21× faster |
| linspace: dtype=float64 | 8 samples | 2,524.9 | 405.0 | 6.23× faster |
| searchsorted | 3 elements | 596.3 | 95.3 | 6.26× faster |
| isclose | 1,024 elements | 9,448.1 | 1,504.8 | 6.28× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,135.0 | 180.0 | 6.31× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,229.9 | 195.0 | 6.31× faster |
| sum | 1,024 elements | 1,039.8 | 164.5 | 6.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 900.0 | 6.33× faster |
| tile | 1,024 elements | 2,050.5 | 320.2 | 6.40× faster |
| random.uniform | 3 elements | 958.7 | 149.4 | 6.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 1,000.0 | 6.45× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,535.7 | 238.0 | 6.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| linspace | 1,024 elements | 2,881.2 | 443.9 | 6.49× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,223.7 | 188.5 | 6.49× faster |
| zeros like | 1,024 elements | 840.2 | 128.9 | 6.52× faster |
| argmax | 3 elements | 715.9 | 109.7 | 6.53× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,399.5 | 1,900.0 | 6.53× faster |
| ones like | 3 elements | 661.6 | 100.7 | 6.57× faster |
| diagflat | 3 elements | 2,052.5 | 311.8 | 6.58× faster |
| linspace: retstep=True | 8 samples | 2,305.0 | 350.0 | 6.59× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,600.0 | 1,000.0 | 6.60× faster |
| ravel multi index | 1,024 elements | 3,609.9 | 545.6 | 6.62× faster |
| linspace: endpoint=False | 8 samples | 2,120.0 | 320.0 | 6.62× faster |
| linspace: dtype=bool | 8 samples | 2,719.9 | 410.0 | 6.63× faster |
| argsort | 3 elements, non-monotonic | 772.0 | 115.7 | 6.67× faster |
| around | 3 elements | 671.7 | 100.3 | 6.70× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,530.8 | 228.2 | 6.71× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,759.9 | 1,860.0 | 6.86× faster |
| ptp | 3 elements | 1,167.5 | 170.1 | 6.86× faster |
| round | 3 elements | 635.7 | 92.3 | 6.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 900.0 | 6.89× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,840.0 | 410.0 | 6.93× faster |
| cumsum | 3 elements | 926.0 | 133.4 | 6.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,300.0 | 900.0 | 7.00× faster |
| Arguments: interp period | 8 elements | 4,939.1 | 703.5 | 7.02× faster |
| prod | 3 elements | 911.6 | 129.0 | 7.07× faster |
| zeros like | 3 elements | 634.0 | 88.9 | 7.13× faster |
| any | 3 elements | 1,052.5 | 145.8 | 7.22× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,288.0 | 178.3 | 7.22× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,585.3 | 218.0 | 7.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 21,959.9 | 2,990.0 | 7.34× faster |
| isneginf | 3 elements | 775.7 | 105.6 | 7.35× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,350.0 | 1,000.0 | 7.35× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,814.9 | 3,480.0 | 7.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,949.5 | 800.0 | 7.44× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,700.0 | 900.0 | 7.44× faster |
| allclose | 1,024 elements | 10,518.0 | 1,394.1 | 7.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 900.0 | 7.56× faster |
| outer | 3 elements | 1,102.6 | 144.3 | 7.64× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,595.2 | 208.3 | 7.66× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,684.9 | 1,509.9 | 7.74× faster |
| 3D vector squared distance | pre-existing rows | 564.5 | 72.5 | 7.79× faster |
| cumprod | 3 elements | 872.7 | 110.6 | 7.89× faster |
| amin | 3 elements | 765.0 | 96.9 | 7.89× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,649.7 | 208.3 | 7.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 850.0 | 7.94× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,200.0 | 900.0 | 8.00× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 23,564.9 | 2,940.0 | 8.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D vector squared distance | pre-existing rows | 563.5 | 68.9 | 8.18× faster |
| nansum | 1,024 elements, finite/NaN | 3,937.6 | 479.6 | 8.21× faster |
| amax | 3 elements | 803.1 | 97.3 | 8.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,000.0 | 240.0 | 8.33× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,465.0 | 175.0 | 8.37× faster |
| clip | 3 elements | 1,199.2 | 142.2 | 8.43× faster |
| any | 1,024 elements | 1,230.5 | 144.8 | 8.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,184.9 | 2,960.0 | 8.51× faster |
| interp.periodic | 3 elements | 4,749.4 | 557.6 | 8.52× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,045.0 | 240.0 | 8.52× faster |
| sum | 3 elements | 880.5 | 102.1 | 8.62× faster |
| indices | 2 × 2 | 1,540.1 | 177.7 | 8.67× faster |
| squared distance | 3 elements | 597.8 | 68.3 | 8.75× faster |
| Output reuse: mean | 8 × 3, float64 | 2,006.4 | 228.2 | 8.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,394.8 | 2,979.9 | 8.86× faster |
| Output reuse: any | 512 × 3, float64 | 4,176.2 | 466.2 | 8.96× faster |
| fabs | 1,024 elements | 1,799.9 | 200.4 | 8.98× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,839.9 | 2,970.0 | 9.04× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,224.8 | 3,010.0 | 9.04× faster |
| mean | 1,024 elements | 1,720.5 | 190.0 | 9.06× faster |
| cross | 1,024 × 3 | 15,789.0 | 1,737.5 | 9.09× faster |
| isposinf | 3 elements | 957.2 | 105.1 | 9.11× faster |
| 2D vector distance | pre-existing rows | 879.0 | 95.7 | 9.18× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,394.9 | 2,980.0 | 9.19× faster |
| 3D vector distance | pre-existing rows | 920.1 | 98.2 | 9.37× faster |
| 3D vector length (norm) | pre-existing rows | 696.2 | 74.1 | 9.40× faster |
| 2D vector length (norm) | pre-existing rows | 697.3 | 74.1 | 9.41× faster |
| distance | 3 elements | 870.5 | 92.3 | 9.43× faster |
| linalg.norm | 3 elements | 689.6 | 73.1 | 9.43× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,635.5 | 277.7 | 9.49× faster |
| interp.unordered | 1,024 elements | 41,055.3 | 4,320.4 | 9.50× faster |
| roll | 1,024 elements | 4,080.9 | 422.1 | 9.67× faster |
| mean | 3 elements | 1,541.5 | 158.2 | 9.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,309.9 | 750.0 | 9.75× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,558.3 | 1,677.1 | 9.87× faster |
| all | 3 elements | 1,076.7 | 107.6 | 10.01× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,825.0 | 180.0 | 10.14× faster |
| Output reuse: all | 512 × 3, float64 | 4,500.7 | 436.4 | 10.31× faster |
| random.randint | 3 elements | 2,327.6 | 222.6 | 10.46× faster |
| nansum | 3 elements, finite/NaN | 2,126.7 | 196.9 | 10.80× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,373.0 | 218.2 | 10.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,871.1 | 1,402.1 | 11.32× faster |
| Output reuse: std | 8 × 3, float64 | 4,726.1 | 416.7 | 11.34× faster |
| Output reuse: var | 8 × 3, float64 | 4,453.6 | 386.9 | 11.51× faster |
| determinant | 3 × 3 | 1,350.6 | 116.2 | 11.62× faster |
| linalg.det | 3 × 3 | 1,356.3 | 116.5 | 11.64× faster |
| linspace | 3 elements | 2,157.2 | 183.2 | 11.78× faster |
| unique: return counts | 8 elements | 4,380.0 | 370.0 | 11.84× faster |
| Arguments: unique equal nan | 8 elements | 4,230.6 | 356.7 | 11.86× faster |
| normalize | 3 elements | 1,062.1 | 86.4 | 12.29× faster |
| 3D vector normalization | pre-existing rows | 1,086.3 | 88.3 | 12.30× faster |
| 2D vector normalization | pre-existing rows | 1,092.2 | 87.7 | 12.45× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,829.9 | 2,200.0 | 12.65× faster |
| argwhere | 3 elements | 1,372.7 | 104.9 | 13.09× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,850.0 | 520.0 | 13.17× faster |
| roll | 3 elements | 3,783.3 | 286.7 | 13.20× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,577.5 | 341.8 | 13.39× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,585.0 | 560.0 | 13.54× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,854.9 | 356.7 | 13.61× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,989.8 | 2,170.0 | 13.82× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,514.9 | 2,190.0 | 13.93× faster |
| Arguments: unique options | 8 elements | 7,520.1 | 525.1 | 14.32× faster |
| Arguments: var correction | 8 × 3, float64 | 4,711.2 | 327.0 | 14.41× faster |
| nanmin | 3 elements, finite/NaN | 1,570.9 | 108.7 | 14.45× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,785.5 | 327.0 | 14.63× faster |
| Arguments: std correction | 8 × 3, float64 | 4,830.1 | 326.9 | 14.78× faster |
| tile | 3 elements | 1,791.8 | 119.2 | 15.03× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,532.9 | 297.2 | 15.25× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,414.8 | 1,855.0 | 15.32× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,304.9 | 1,660.0 | 15.85× faster |
| nanmax | 3 elements, finite/NaN | 1,548.5 | 97.3 | 15.91× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,524.8 | 1,664.9 | 15.93× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,759.9 | 1,715.0 | 16.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,154.9 | 1,710.0 | 16.46× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,774.8 | 1,485.0 | 17.36× faster |
| Array protocol: contains | 3 int64 elements | 1,007.3 | 57.5 | 17.52× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,544.9 | 1,449.9 | 17.62× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,951.8 | 714.2 | 19.53× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,199.9 | 1,250.0 | 20.16× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,379.9 | 1,240.0 | 20.47× faster |
| unique | 3 elements | 4,407.0 | 203.6 | 21.65× faster |
| std | 3 elements | 4,625.3 | 192.1 | 24.08× faster |
| isclose | 3 elements | 7,586.8 | 263.1 | 28.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,180.3 | 594.5 | 28.90× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,944.9 | 620.0 | 30.56× faster |
| unique: axis=0, return index | 8 × 2 | 14,369.9 | 470.0 | 30.57× faster |
| unique: axis=0, return counts | 8 × 2 | 15,549.9 | 480.0 | 32.40× faster |
| unique: axis=0, return counts | 512 × 2 | 127,959.3 | 3,730.0 | 34.31× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,984.3 | 3,950.0 | 35.69× faster |
| unique: axis=0, return index | 512 × 2 | 134,574.2 | 3,340.0 | 40.29× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 178,500.9 | 4,354.5 | 40.99× faster |
| allclose | 3 elements | 8,682.5 | 136.5 | 63.61× faster |
| 3D vector cross product | pre-existing rows | 10,983.0 | 95.4 | 115.13× faster |
| Array protocol: repr | 3 int64 elements | 12,016.9 | 100.2 | 119.93× faster |
| cross | 3 elements | 10,754.0 | 88.5 | 121.51× faster |
| coplanar | 4 points | 11,914.9 | 45.2 | 263.60× faster |
| coplanar | 1,024 points | 631,188.0 | 862.7 | 731.64× faster |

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

# nvarray full benchmark (aarch64, linux)

**2026-12-16 00:49 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.23× faster** · Average nvarray vs NumPy: **3.83× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 66.5 | 69.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 70.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 69.5 | 1.03× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 88,570.5 | 88,573.0 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.5 | 53.4 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 53.7 | 53.4 | 1.01× faster |
| Array method: tolist | 1,024 elements | 16,300.0 | 16,171.0 | 1.01× faster |
| Array method: tolist | 3 elements | 128.0 | 126.6 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 212.9 | 207.0 | 1.03× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 135.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,910.0 | 71,648.5 | 1.05× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,638.0 | 67,171.5 | 1.08× faster |
| nvarray | 1,024 elements | 203.1 | 186.7 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 282.6 | 252.9 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,571.5 | 53,177.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 229.5 | 204.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,400.2 | 1,234.8 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,224.8 | 1,071.9 | 1.14× faster |
| Array method: transpose | 3 elements | 189.5 | 165.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| Array method: tobytes | 3 elements | 101.7 | 87.5 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| Arguments: fromiter count | 512 Python integers | 6,970.0 | 5,960.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.5 | 129.0 | 1.17× faster |
| fromiter | 1,024 elements | 13,515.0 | 11,133.5 | 1.21× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 830.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| divide | 1,024 elements | 477.3 | 386.7 | 1.23× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,065.1 | 10,530.0 | 1.24× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 370.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 174.2 | 139.8 | 1.25× faster |
| var | 1,024 elements | 5,525.5 | 4,434.0 | 1.25× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,080.0 | 10,440.0 | 1.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 790.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,731.0 | 1,377.0 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 835.0 | 660.0 | 1.27× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 790.0 | 1.27× faster |
| Array method: ravel | 1,024 elements | 111.2 | 87.6 | 1.27× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 370.0 | 1.27× faster |
| Array method: transpose | 1,024 elements | 199.0 | 156.5 | 1.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 900.0 | 1.28× faster |
| Array method: ravel | 3 elements | 111.4 | 87.1 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| zeros | 1,024 elements | 209.3 | 163.3 | 1.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,350.0 | 10,410.0 | 1.28× faster |
| arange | 1,024 elements | 625.2 | 486.4 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| hypot | 1,024 elements | 4,439.1 | 3,450.9 | 1.29× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,381.4 | 1,067.5 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| minimum | 1,024 elements | 437.3 | 337.9 | 1.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,300.0 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 7,800.0 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| squeeze | 1 × 3 | 227.5 | 173.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| true divide | 1,024 elements | 475.9 | 357.8 | 1.33× faster |
| maximum | 1,024 elements | 449.3 | 337.7 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| nvarray | 3 elements | 136.4 | 101.8 | 1.34× faster |
| empty | 1,024 elements | 156.3 | 116.3 | 1.34× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 950.0 | 1.35× faster |
| concatenate | 3 elements | 388.0 | 287.5 | 1.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| add | 1,024 elements | 445.5 | 328.3 | 1.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| multiply | 1,024 elements | 454.7 | 335.0 | 1.36× faster |
| sign | 1,024 elements | 733.1 | 540.1 | 1.36× faster |
| unique | 1,024 elements | 8,310.3 | 6,089.1 | 1.36× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| concatenate | 1,024 elements | 701.5 | 509.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,800.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,690.0 | 2,660.0 | 1.39× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 900.0 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| subtract | 1,024 elements | 465.5 | 334.6 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 750.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 250.0 | 1.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 500.0 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 600.0 | 1.40× faster |
| count nonzero | 1,024 elements | 507.0 | 361.5 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,550.0 | 6,800.0 | 1.40× faster |
| empty | 3 elements | 130.1 | 92.4 | 1.41× faster |
| atleast 1d | 1,024 elements | 205.0 | 145.5 | 1.41× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,170.0 | 830.0 | 1.41× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 630.0 | 1.41× faster |
| flip | 1,024 elements | 350.5 | 247.5 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 600.0 | 1.42× faster |
| zeros | 3 elements | 134.5 | 94.7 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,860.0 | 5,530.0 | 1.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| where(condition): 1d | 8 elements | 300.0 | 210.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,650.0 | 1.43× faster |
| atleast 1d | 3 elements | 203.5 | 142.0 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| logical xor | 1,024 elements | 898.5 | 626.1 | 1.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,950.0 | 1.44× faster |
| Array method: reshape | 3 elements | 164.7 | 114.5 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,247.2 | 865.6 | 1.44× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 340.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| random.seed | seed value | 1,380.0 | 951.0 | 1.45× faster |
| Arguments: bincount weights | 8 elements | 385.0 | 265.0 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,400.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,400.0 | 1.46× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 390.0 | 1.46× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,754.8 | 1,876.9 | 1.47× faster |
| integer equal | 1,024 elements, int64 | 401.7 | 273.4 | 1.47× faster |
| divmod | 1,024 elements | 5,493.2 | 3,737.6 | 1.47× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 340.0 | 1.47× faster |
| sqrt | 1,024 elements | 612.2 | 414.8 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 2,500.0 | 1.48× faster |
| integer less equal | 1,024 elements, int64 | 421.9 | 284.7 | 1.48× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 560.0 | 1.48× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 3,200.0 | 1.48× faster |
| operator.divmod | 1,024 elements | 1,899.2 | 1,277.9 | 1.49× faster |
| integer greater equal | 1,024 elements, int64 | 406.9 | 273.7 | 1.49× faster |
| arctan | 1,024 elements | 3,446.0 | 2,314.5 | 1.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 450.0 | 1.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 820.0 | 550.0 | 1.49× faster |
| deg2rad | 3 elements | 215.4 | 144.2 | 1.49× faster |
| array | 3 elements | 215.4 | 144.2 | 1.49× faster |
| isinf | 1,024 elements | 368.0 | 246.0 | 1.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,470.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,260.0 | 3,510.0 | 1.50× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,115.0 | 4,080.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| var | 3 elements | 4,767.0 | 3,172.5 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 550.0 | 1.51× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 450.0 | 1.51× faster |
| flip | 3 elements | 369.0 | 244.0 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,930.0 | 1.51× faster |
| integer mod | 1,024 elements, int64 | 1,707.1 | 1,127.5 | 1.51× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,140.0 | 4,040.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,500.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 460.0 | 1.52× faster |
| Array method: copy | 3 elements | 170.4 | 111.9 | 1.52× faster |
| subtract | 3 elements | 242.8 | 159.4 | 1.52× faster |
| less | 1,024 elements | 423.4 | 277.8 | 1.52× faster |
| Arguments: take clip | 512 × 3, float64 | 1,865.0 | 1,220.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| float64 | scalar 1,024 | 125.5 | 82.0 | 1.53× faster |
| random.rand | 1,024 elements | 3,835.0 | 2,505.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 3,200.0 | 1.53× faster |
| frombuffer.writable | 3 elements | 183.0 | 119.5 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,750.0 | 3,100.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| greater equal | 1,024 elements | 424.3 | 276.7 | 1.53× faster |
| float64 | scalar 3 | 125.0 | 81.5 | 1.53× faster |
| bincount | 3 elements | 241.0 | 157.0 | 1.54× faster |
| integer remainder | 1,024 elements, int64 | 1,712.5 | 1,115.6 | 1.54× faster |
| frombuffer.writable | 1,024 elements | 183.5 | 119.5 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| power | 3 elements | 268.8 | 174.9 | 1.54× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| sqrt out | 512 elements | 470.0 | 305.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,400.0 | 1.54× faster |
| Array method: all | 1,024 elements | 783.2 | 508.0 | 1.54× faster |
| isnan | 1,024 elements | 373.5 | 242.0 | 1.54× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,635.1 | 1,059.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| equal | 1,024 elements | 425.0 | 274.9 | 1.55× faster |
| operator.floordiv | 1,024 elements | 1,277.4 | 826.0 | 1.55× faster |
| greater | 1,024 elements | 428.1 | 276.8 | 1.55× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 375.0 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| fmin | 1,024 elements | 454.0 | 291.5 | 1.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,300.0 | 3,400.0 | 1.56× faster |
| less equal | 1,024 elements | 428.0 | 274.5 | 1.56× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Output reuse: round | 512 × 3, float64 | 1,030.0 | 660.0 | 1.56× faster |
| Array protocol: unpickle | 3 int64 elements | 2,531.7 | 1,621.4 | 1.56× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,300.5 | 1.56× faster |
| around.decimals | 1,024 elements | 2,175.5 | 1,390.0 | 1.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,315.0 | 840.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 820.0 | 1.57× faster |
| integer operator.less | 1,024 elements, int64 | 422.6 | 268.6 | 1.57× faster |
| integer less | 1,024 elements, int64 | 412.1 | 261.8 | 1.57× faster |
| pow | 1,024 elements | 6,908.5 | 4,387.1 | 1.57× faster |
| integer divmod | 1,024 elements, int64 | 1,994.5 | 1,266.5 | 1.57× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| Array method: astype | 1,024 elements | 457.4 | 289.3 | 1.58× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,575.0 | 4,790.0 | 1.58× faster |
| bitwise or | 1,024 elements | 490.4 | 310.1 | 1.58× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,435.0 | 9,760.0 | 1.58× faster |
| pow | 3 elements | 277.0 | 175.1 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| remainder | 1,024 elements | 5,026.2 | 3,173.6 | 1.58× faster |
| multiply | 3 elements | 255.8 | 161.2 | 1.59× faster |
| integer operator.less equal | 1,024 elements, int64 | 417.2 | 262.9 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 315.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 6,100.0 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 415.2 | 261.1 | 1.59× faster |
| radians | 3 elements | 227.1 | 142.8 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| floor divide | 1,024 elements | 5,098.7 | 3,199.0 | 1.59× faster |
| degrees | 3 elements | 228.1 | 143.1 | 1.59× faster |
| add | 3 elements | 254.6 | 159.7 | 1.59× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,260.0 | 790.0 | 1.59× faster |
| iterable | 3 elements | 112.5 | 70.5 | 1.60× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,270.0 | 4,550.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: square | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| vecdot | 1,024 elements | 869.0 | 542.0 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,800.0 | 1.60× faster |
| round.decimals | 1,024 elements | 2,151.5 | 1,341.5 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 420.9 | 262.1 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 305.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 2,300.0 | 1.61× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,450.0 | 9,600.0 | 1.61× faster |
| iterable | 1,024 elements | 113.5 | 70.5 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| Array method: flatten | 1,024 elements | 333.5 | 207.0 | 1.61× faster |
| rad2deg | 3 elements | 231.0 | 143.3 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| fmax | 1,024 elements | 478.5 | 296.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,800.0 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,800.0 | 1.62× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 5,800.0 | 1.62× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 290.0 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 580.0 | 1.62× faster |
| Array method: flatten | 3 elements | 182.9 | 112.8 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 480.0 | 1.62× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| right shift | 1,024 elements | 538.3 | 331.2 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,150.0 | 1.63× faster |
| Output reuse: add | 512 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| fromiter | 3 elements | 433.5 | 266.0 | 1.63× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| mod | 1,024 elements | 5,170.3 | 3,159.1 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 456.8 | 279.0 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,400.0 | 1.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.5 | 274.8 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 450.0 | 1.64× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 540.0 | 1.65× faster |
| bitwise and | 1,024 elements | 499.6 | 303.0 | 1.65× faster |
| fmax | 3 elements | 282.5 | 171.0 | 1.65× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,720.0 | 4,660.0 | 1.66× faster |
| log1p | 1,024 elements | 5,018.5 | 3,025.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,650.0 | 2,200.0 | 1.66× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,610.0 | 970.0 | 1.66× faster |
| power | 1,024 elements | 7,114.2 | 4,285.6 | 1.66× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 295.0 | 1.66× faster |
| remainder | 3 elements | 276.4 | 166.4 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 7,100.0 | 1.66× faster |
| Array method: copy | 1,024 elements | 324.5 | 195.1 | 1.66× faster |
| indices | 32 × 32 | 2,525.5 | 1,518.0 | 1.66× faster |
| integer not equal | 1,024 elements, int64 | 456.2 | 273.9 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| integer subtract | 1,024 elements, int64 | 470.6 | 280.9 | 1.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 590.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.1 | 272.8 | 1.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,145.0 | 680.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 3,300.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,400.0 | 1.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,580.0 | 3,310.0 | 1.69× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 7,500.0 | 1.69× faster |
| not equal | 1,024 elements | 463.3 | 273.4 | 1.69× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| mod | 3 elements | 276.4 | 162.7 | 1.70× faster |
| arcsinh | 1,024 elements | 6,917.0 | 4,069.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| bitwise xor | 1,024 elements | 518.7 | 305.1 | 1.70× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 370.0 | 1.70× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 501.9 | 294.7 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| Output reuse: abs | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| signbit | 1,024 elements | 332.0 | 194.5 | 1.71× faster |
| log | 1,024 elements | 3,599.0 | 2,108.0 | 1.71× faster |
| left shift | 1,024 elements | 539.6 | 316.0 | 1.71× faster |
| prod | 1,024 elements | 2,220.0 | 1,298.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| isfinite | 1,024 elements | 352.5 | 205.5 | 1.72× faster |
| integer multiply | 1,024 elements, int64 | 604.5 | 352.3 | 1.72× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,950.0 | 2,300.0 | 1.72× faster |
| copysign | 3 elements | 260.0 | 151.0 | 1.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,345.0 | 4,840.0 | 1.72× faster |
| logical not | 1,024 elements | 722.0 | 418.7 | 1.72× faster |
| 2D vector addition | pre-existing rows | 264.6 | 152.7 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| trunc | 1,024 elements | 406.5 | 234.5 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,945.0 | 1,120.0 | 1.74× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 305.0 | 1.74× faster |
| logical and | 1,024 elements | 780.2 | 448.7 | 1.74× faster |
| log2 | 1,024 elements | 3,668.0 | 2,108.5 | 1.74× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,600.0 | 1.74× faster |
| operator.left shift | 1,024 elements | 523.3 | 300.1 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| in-place bitwise or | 1,024 elements | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: isinf | 8 × 3, float64 | 315.0 | 180.0 | 1.75× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 6,320.0 | 1.75× faster |
| operator.right shift | 1,024 elements | 565.7 | 322.3 | 1.76× faster |
| atleast 2d | 3 elements | 384.5 | 219.0 | 1.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.8 | 124.6 | 1.76× faster |
| 2D vector subtraction | pre-existing rows | 267.6 | 152.2 | 1.76× faster |
| square | 1,024 elements | 389.0 | 221.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 6,300.0 | 1.76× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,300.0 | 1.76× faster |
| operator.xor | 1,024 elements | 507.0 | 287.7 | 1.76× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 300.0 | 1.77× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 300.0 | 1.77× faster |
| take | 1,024 elements | 1,469.5 | 831.0 | 1.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,400.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| trunc | 3 elements | 261.0 | 147.5 | 1.77× faster |
| 3D vector addition | pre-existing rows | 279.2 | 157.7 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 421.1 | 237.8 | 1.77× faster |
| Output reuse: greater | 512 × 3, float64 | 620.0 | 350.0 | 1.77× faster |
| integer operator.subtract | 1,024 elements, int64 | 498.0 | 281.0 | 1.77× faster |
| square | 3 elements | 243.5 | 137.0 | 1.78× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| Output reuse: invert | 8 × 3, int64 | 320.0 | 180.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,458.0 | 2,504.4 | 1.78× faster |
| fmin | 3 elements | 285.0 | 160.0 | 1.78× faster |
| sqrt out | 8 elements | 285.1 | 160.0 | 1.78× faster |
| logical or | 1,024 elements | 785.7 | 440.8 | 1.78× faster |
| arcsin | 1,024 elements | 4,093.5 | 2,296.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 2,300.0 | 1.78× faster |
| arcsinh | 3 elements | 250.5 | 140.5 | 1.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| arctan2 | 3 elements | 262.9 | 147.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| operator.divmod | 3 elements | 572.5 | 319.6 | 1.79× faster |
| fabs | 3 elements | 246.5 | 137.5 | 1.79× faster |
| Output reuse: rint | 8 × 3, float64 | 305.0 | 170.0 | 1.79× faster |
| rint | 1,024 elements | 398.5 | 222.0 | 1.80× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 245.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| floor | 1,024 elements | 370.8 | 205.9 | 1.80× faster |
| integer operator.multiply | 1,024 elements, int64 | 628.7 | 348.9 | 1.80× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 355.0 | 1.80× faster |
| 3D vector component-wise multiplication | pre-existing rows | 272.5 | 151.1 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,600.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,600.0 | 1.80× faster |
| fmin.different | 1,024 elements | 433.5 | 240.0 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,550.0 | 1.81× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 6,800.0 | 1.81× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 531.8 | 294.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| floor divide | 3 elements | 278.7 | 153.9 | 1.81× faster |
| atleast 2d | 1,024 elements | 381.5 | 210.5 | 1.81× faster |
| diagonal | 32 × 32 | 509.0 | 280.5 | 1.81× faster |
| ndim | 3 elements | 159.0 | 87.5 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| integer power | 1,024 elements, int64 | 1,478.8 | 812.7 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 6,150.0 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,600.0 | 1.82× faster |
| diagonal | 1 × 3 | 506.5 | 278.0 | 1.82× faster |
| sinh | 3 elements | 252.5 | 138.5 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: clip | 512 × 3, float64 | 1,860.0 | 1,020.0 | 1.82× faster |
| 3D vector subtraction | pre-existing rows | 278.3 | 152.5 | 1.82× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 345.0 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| ndim | 1,024 elements | 159.5 | 87.0 | 1.83× faster |
| true divide | 3 elements | 241.2 | 131.5 | 1.83× faster |
| ceil | 1,024 elements | 394.5 | 214.8 | 1.84× faster |
| integer maximum | 1,024 elements, int64 | 442.1 | 240.6 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 6,200.0 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 6,200.0 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 277.3 | 150.8 | 1.84× faster |
| Output reuse: exp | 512 × 3, float64 | 4,855.0 | 2,640.0 | 1.84× faster |
| Array method: max | 1,024 elements | 453.9 | 246.8 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,600.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,050.0 | 2,200.0 | 1.84× faster |
| unique: return counts | 512 elements | 7,165.0 | 3,890.0 | 1.84× faster |
| divide | 3 elements | 249.6 | 135.5 | 1.84× faster |
| Arguments: take wrap | 8 × 3, float64 | 830.0 | 450.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| empty like | 3 elements | 209.0 | 113.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,400.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 3,530.0 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 6,115.0 | 3,300.0 | 1.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,785.0 | 16,040.1 | 1.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 5,900.0 | 1.86× faster |
| log10 | 3 elements | 241.5 | 129.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,100.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 2,300.0 | 1.87× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| frombuffer | 3 elements | 221.0 | 118.0 | 1.87× faster |
| rint | 3 elements | 245.5 | 131.0 | 1.87× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| integer divide | 1,024 elements, int64 | 1,240.2 | 660.8 | 1.88× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,600.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 545.0 | 290.0 | 1.88× faster |
| Output reuse: sinh | 8 × 3, float64 | 470.0 | 250.0 | 1.88× faster |
| frombuffer | 1,024 elements | 222.0 | 118.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| exp | 1,024 elements | 3,201.5 | 1,700.5 | 1.88× faster |
| arcsin | 3 elements | 240.5 | 127.5 | 1.89× faster |
| integer divmod | 3 elements, int64 | 544.7 | 288.3 | 1.89× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,500.0 | 8,200.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 470.0 | 1.89× faster |
| arange | 3 elements | 281.0 | 148.3 | 1.89× faster |
| integer less equal | 3 elements, int64 | 243.3 | 128.4 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,050.0 | 5,800.0 | 1.91× faster |
| random.uniform | 1,024 elements | 4,827.5 | 2,530.0 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,575.0 | 16,020.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| expm1 | 3 elements | 241.5 | 126.5 | 1.91× faster |
| arctan | 3 elements | 237.0 | 124.0 | 1.91× faster |
| logical or | 3 elements | 256.5 | 134.1 | 1.91× faster |
| bincount | 1,024 elements | 1,245.5 | 651.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 5,800.0 | 1.91× faster |
| integer not equal | 3 elements, int64 | 244.8 | 127.9 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| logical xor | 3 elements | 263.2 | 136.9 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 670.0 | 1.93× faster |
| Output reuse: right shift | 8 × 3, int64 | 520.0 | 270.0 | 1.93× faster |
| log1p | 3 elements | 247.5 | 128.5 | 1.93× faster |
| exp | 3 elements | 236.0 | 122.5 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,400.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,800.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,550.0 | 1.94× faster |
| Output reuse: fmin | 512 × 3, float64 | 900.0 | 465.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,210.0 | 1,140.0 | 1.94× faster |
| copy | 1,024 elements | 458.5 | 236.5 | 1.94× faster |
| integer operator.power | 1,024 elements, int64 | 1,509.9 | 777.3 | 1.94× faster |
| integer true divide | 1,024 elements, int64 | 1,233.2 | 632.4 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 6,100.0 | 1.95× faster |
| Output reuse: invert | 512 × 3, int64 | 605.0 | 310.0 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,150.0 | 1,100.0 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| integer less | 3 elements, int64 | 247.0 | 126.2 | 1.96× faster |
| integer negative | 1,024 elements, int64 | 364.4 | 185.7 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 270.0 | 1.96× faster |
| log | 3 elements | 242.5 | 123.5 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,800.0 | 5,500.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,400.0 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,550.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,500.0 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 350.0 | 1.97× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 373.0 | 189.0 | 1.97× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 420.0 | 1.98× faster |
| log2 | 3 elements | 241.5 | 122.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,500.0 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,695.1 | 15,985.0 | 1.98× faster |
| bitwise xor | 3 elements | 252.9 | 127.1 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 236.0 | 118.5 | 1.99× faster |
| column stack | 1,024 elements | 1,686.5 | 843.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,900.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,261.2 | 630.2 | 2.00× faster |
| right shift | 3 elements | 253.2 | 126.3 | 2.00× faster |
| integer greater equal | 3 elements, int64 | 245.1 | 122.2 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,559.2 | 777.0 | 2.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,185.1 | 16,025.1 | 2.01× faster |
| integer add | 1,024 elements, int64 | 476.5 | 237.0 | 2.01× faster |
| Output reuse: left shift | 512 × 3, int64 | 825.0 | 410.0 | 2.01× faster |
| absolute | 1,024 elements | 375.1 | 186.4 | 2.01× faster |
| tan | 1,024 elements | 4,413.9 | 2,193.3 | 2.01× faster |
| integer floor divide | 3 elements, int64 | 255.9 | 127.1 | 2.01× faster |
| logical and | 3 elements | 258.6 | 128.4 | 2.01× faster |
| arccos | 3 elements | 220.5 | 109.4 | 2.02× faster |
| ceil | 3 elements | 216.6 | 107.4 | 2.02× faster |
| abs | 1,024 elements | 378.0 | 186.9 | 2.02× faster |
| copy | 3 elements | 303.5 | 150.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,050.0 | 2,000.0 | 2.02× faster |
| maximum | 3 elements | 257.8 | 127.3 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,550.0 | 5,700.0 | 2.03× faster |
| floor | 3 elements | 215.7 | 106.4 | 2.03× faster |
| empty like | 1,024 elements | 233.5 | 115.0 | 2.03× faster |
| integer equal | 3 elements, int64 | 254.2 | 125.1 | 2.03× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 300.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,900.0 | 2.03× faster |
| left shift | 3 elements | 255.3 | 125.5 | 2.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| fmin.different | 3 elements | 239.5 | 117.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| 3D vector component-wise division | pre-existing rows | 277.4 | 135.8 | 2.04× faster |
| integer operator.negative | 1,024 elements, int64 | 380.4 | 186.2 | 2.04× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.0 | 5,215.0 | 2.04× faster |
| less equal | 3 elements | 259.9 | 127.1 | 2.04× faster |
| bitwise or | 3 elements | 259.1 | 126.7 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 2,200.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,200.0 | 2.05× faster |
| greater equal | 3 elements | 260.7 | 127.4 | 2.05× faster |
| signbit | 3 elements | 241.5 | 118.0 | 2.05× faster |
| integer greater | 3 elements, int64 | 262.8 | 128.2 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 2,000.0 | 2.05× faster |
| not equal | 3 elements | 260.8 | 127.2 | 2.05× faster |
| Array method: min | 1,024 elements | 478.7 | 233.4 | 2.05× faster |
| negative | 1,024 elements | 408.4 | 199.1 | 2.05× faster |
| minimum | 3 elements | 248.4 | 121.0 | 2.05× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 560.0 | 2.05× faster |
| bitwise and | 3 elements | 261.2 | 127.1 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| less | 3 elements | 261.7 | 127.3 | 2.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,250.0 | 2.06× faster |
| greater | 3 elements | 261.0 | 126.7 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 4,012.4 | 1,938.4 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 5,600.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,800.0 | 2,800.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 530.0 | 2.08× faster |
| Array method: astype | 3 elements | 233.0 | 112.2 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| hypot | 3 elements | 263.6 | 126.9 | 2.08× faster |
| isnan | 3 elements | 245.5 | 118.0 | 2.08× faster |
| integer operator.add | 1,024 elements, int64 | 499.0 | 239.7 | 2.08× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,314.6 | 631.4 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| normalize | 1,024 elements | 2,084.5 | 999.1 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,150.0 | 2.09× faster |
| expm1 | 1,024 elements | 3,840.5 | 1,840.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 5,600.0 | 2.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,600.0 | 2.09× faster |
| isfinite | 3 elements | 245.5 | 117.5 | 2.09× faster |
| cos | 3 elements | 229.1 | 109.6 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| integer mod | 3 elements, int64 | 255.8 | 122.1 | 2.10× faster |
| Output reuse: take | 512 × 3, float64 | 2,160.0 | 1,030.0 | 2.10× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 6,000.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,650.0 | 6,500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| integer add | 3 elements, int64 | 240.5 | 114.4 | 2.10× faster |
| integer multiply | 3 elements, int64 | 240.2 | 114.2 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,200.0 | 5,300.0 | 2.11× faster |
| sin | 3 elements | 230.3 | 108.8 | 2.12× faster |
| operator.xor | 3 elements | 265.8 | 125.5 | 2.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.3 | 127.1 | 2.12× faster |
| isinf | 3 elements | 248.0 | 117.0 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,570.0 | 740.0 | 2.12× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 425.0 | 200.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,300.0 | 2.13× faster |
| integer operator.greater | 3 elements, int64 | 278.6 | 130.6 | 2.13× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,870.0 | 2.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,700.0 | 2.14× faster |
| integer operator.less | 3 elements, int64 | 264.6 | 123.5 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,500.0 | 700.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,350.0 | 2.15× faster |
| isscalar | 1,024 elements | 528.5 | 246.0 | 2.15× faster |
| operator.right shift | 3 elements | 261.3 | 121.6 | 2.15× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,550.0 | 6,300.0 | 2.15× faster |
| integer operator.greater equal | 3 elements, int64 | 279.3 | 129.8 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| integer pow | 3 elements, int64 | 252.5 | 117.1 | 2.16× faster |
| integer positive | 3 elements, int64 | 211.2 | 97.8 | 2.16× faster |
| integer operator.not equal | 3 elements, int64 | 265.7 | 122.9 | 2.16× faster |
| operator.floordiv | 3 elements | 274.3 | 126.8 | 2.16× faster |
| size | 1,024 elements | 197.0 | 91.0 | 2.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| integer operator.equal | 3 elements, int64 | 270.6 | 124.7 | 2.17× faster |
| invert | 3 elements | 212.9 | 98.0 | 2.17× faster |
| equal | 3 elements | 277.0 | 127.4 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,400.0 | 3,400.0 | 2.18× faster |
| bitwise not | 3 elements | 213.2 | 97.8 | 2.18× faster |
| integer remainder | 3 elements, int64 | 264.0 | 121.1 | 2.18× faster |
| bitwise invert | 3 elements | 212.4 | 97.4 | 2.18× faster |
| integer operator.less equal | 3 elements, int64 | 268.1 | 122.8 | 2.18× faster |
| tan | 3 elements | 230.3 | 105.3 | 2.19× faster |
| size | 3 elements | 198.5 | 90.5 | 2.19× faster |
| integer power | 3 elements, int64 | 257.1 | 117.2 | 2.19× faster |
| integer subtract | 3 elements, int64 | 260.9 | 118.8 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer negative | 3 elements, int64 | 214.2 | 97.3 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 5,800.0 | 2.21× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,060.0 | 480.0 | 2.21× faster |
| logical not | 3 elements | 234.2 | 105.8 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 5,500.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 5,500.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| copysign | 1,024 elements | 701.5 | 315.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,250.0 | 2.23× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 8,700.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.9 | 121.7 | 2.23× faster |
| integer operator.power | 3 elements, int64 | 263.5 | 117.9 | 2.23× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,500.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.0 | 4,650.0 | 2.24× faster |
| integer maximum | 3 elements, int64 | 252.2 | 112.7 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 2,100.0 | 2.24× faster |
| positive | 3 elements | 232.8 | 104.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,145.0 | 510.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,400.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| interp.periodic | 1,024 elements | 25,113.0 | 11,128.0 | 2.26× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 225.2 | 99.5 | 2.26× faster |
| Output reuse: stack | 512 × 3, float64 | 5,005.0 | 2,210.0 | 2.26× faster |
| isscalar | 3 elements | 560.0 | 246.5 | 2.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| Output reuse: vecdot | 8 × 3, float64 | 720.0 | 315.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 2,540.0 | 2.29× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 3,485.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 340.0 | 2.29× faster |
| vstack | 1,024 elements | 1,616.5 | 704.5 | 2.29× faster |
| integer absolute | 3 elements, int64 | 216.8 | 94.4 | 2.30× faster |
| integer operator.remainder | 3 elements, int64 | 263.5 | 114.7 | 2.30× faster |
| Array method: max | 3 elements | 364.6 | 158.7 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: divide | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 8,300.0 | 2.30× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 230.0 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 437.0 | 189.5 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| sqrt | 3 elements | 225.0 | 97.4 | 2.31× faster |
| operator.left shift | 3 elements | 278.7 | 120.5 | 2.31× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 7,000.0 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,400.0 | 2.32× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,190.0 | 2.33× faster |
| integer minimum | 3 elements, int64 | 252.1 | 108.3 | 2.33× faster |
| invert | 1,024 elements | 443.7 | 190.5 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,640.0 | 4,990.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| column stack | 3 elements | 1,148.5 | 492.0 | 2.33× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,500.0 | 1,070.0 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 217.8 | 93.2 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 5,200.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 5,200.0 | 2.35× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,655.0 | 3,260.0 | 2.35× faster |
| abs | 3 elements | 228.0 | 96.9 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D vector absolute value | pre-existing rows | 216.5 | 91.9 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.invert | 3 elements, int64 | 245.1 | 103.9 | 2.36× faster |
| integer operator.multiply | 3 elements, int64 | 265.4 | 112.3 | 2.36× faster |
| arccos | 1,024 elements | 4,273.8 | 1,806.9 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,770.0 | 2,860.0 | 2.37× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 430.0 | 2.37× faster |
| sign | 3 elements | 238.9 | 100.6 | 2.37× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| absolute | 3 elements | 221.1 | 92.7 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| integer operator.add | 3 elements, int64 | 268.2 | 112.1 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 3D vector unary plus | pre-existing rows | 233.8 | 97.4 | 2.40× faster |
| negative | 3 elements | 240.8 | 100.3 | 2.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.0 | 191.1 | 2.40× faster |
| integer absolute | 1,024 elements, int64 | 443.8 | 184.5 | 2.41× faster |
| integer operator.positive | 3 elements, int64 | 233.1 | 96.8 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| unravel index | 3 elements | 536.5 | 222.0 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,500.0 | 3,100.0 | 2.42× faster |
| integer operator.negative | 3 elements, int64 | 237.2 | 98.0 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,010.0 | 830.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,600.0 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 476.4 | 196.5 | 2.42× faster |
| integer operator.subtract | 3 elements, int64 | 273.2 | 112.5 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| Array method: min | 3 elements | 381.5 | 156.6 | 2.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 480.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,050.0 | 2.44× faster |
| result type | 3 elements | 176.7 | 72.2 | 2.45× faster |
| searchsorted | 1,024 elements | 9,132.0 | 3,730.5 | 2.45× faster |
| array equiv | 1,024 elements | 1,239.5 | 505.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| bitwise invert | 1,024 elements | 467.4 | 189.3 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,900.0 | 2.47× faster |
| repeat | 1,024 elements | 1,876.5 | 758.5 | 2.47× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,740.0 | 1,510.0 | 2.48× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| bitwise not | 1,024 elements | 450.0 | 181.5 | 2.48× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,450.0 | 2.48× faster |
| nonzero | 3 elements | 416.0 | 167.0 | 2.49× faster |
| diag | 32 elements | 971.0 | 389.5 | 2.49× faster |
| 2D vector component-wise division | pre-existing rows | 315.0 | 126.3 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 5,000.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,000.0 | 2.50× faster |
| result type | 1,024 elements | 173.3 | 69.1 | 2.51× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,355.0 | 540.0 | 2.51× faster |
| integer operator.invert | 1,024 elements, int64 | 474.8 | 189.2 | 2.51× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,105.0 | 440.0 | 2.51× faster |
| 2D vector unary plus | pre-existing rows | 243.4 | 96.9 | 2.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,570.0 | 625.0 | 2.51× faster |
| integer abs | 1,024 elements, int64 | 462.8 | 184.0 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,350.0 | 2.52× faster |
| round.decimals | 3 elements | 1,586.0 | 629.5 | 2.52× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,055.0 | 810.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,450.0 | 4,900.0 | 2.54× faster |
| unravel index | 1,024 elements | 1,909.5 | 748.5 | 2.55× faster |
| where(condition): 2d | 512 × 2 | 4,085.0 | 1,600.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Arguments: unique equal nan | 512 elements | 6,925.0 | 2,700.0 | 2.56× faster |
| reshape | 1,024 elements | 500.0 | 194.5 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 630.0 | 2.57× faster |
| vstack | 3 elements | 1,283.5 | 497.5 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 2,400.0 | 2.58× faster |
| Output reuse: greater | 8 × 3, float64 | 465.0 | 180.0 | 2.58× faster |
| log10 | 1,024 elements | 5,827.5 | 2,255.5 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| array equal | 1,024 elements | 1,077.0 | 416.5 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 4,400.0 | 2.59× faster |
| integer operator.absolute | 3 elements, int64 | 243.6 | 94.0 | 2.59× faster |
| bool | scalar 1,024 | 187.0 | 72.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| Array method: prod | 3 elements | 452.5 | 174.0 | 2.60× faster |
| diag | 3 elements | 754.5 | 290.0 | 2.60× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,150.0 | 2.60× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,140.0 | 820.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 1,390.0 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 3D vector negation | pre-existing rows | 249.5 | 95.3 | 2.62× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| cos | 1,024 elements | 4,410.9 | 1,683.4 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 830.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,600.0 | 2.62× faster |
| bool | scalar 3 | 189.0 | 72.0 | 2.62× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 735.0 | 2.63× faster |
| sinh | 1,024 elements | 6,432.0 | 2,446.0 | 2.63× faster |
| full | 1,024 elements | 731.0 | 277.5 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| shape | 1,024 elements | 185.0 | 70.0 | 2.64× faster |
| shape | 3 elements | 184.0 | 69.5 | 2.65× faster |
| around.decimals | 3 elements | 1,659.5 | 626.5 | 2.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 860.0 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 720.0 | 2.65× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,115.0 | 420.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 480.0 | 2.67× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 775.0 | 290.0 | 2.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 1,100.0 | 2.68× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,110.0 | 1,525.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,150.0 | 4,500.0 | 2.70× faster |
| Arguments: index range | 512 × 3, float64 | 17,110.0 | 6,330.0 | 2.70× faster |
| transpose | 16 × 64 | 311.0 | 115.0 | 2.70× faster |
| sin out | 512 elements | 2,245.0 | 830.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,600.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,050.0 | 4,800.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,265.0 | 3,775.0 | 2.72× faster |
| ones | 1,024 elements | 812.8 | 298.8 | 2.72× faster |
| Output reuse: sin | 512 × 3, float64 | 6,215.0 | 2,280.0 | 2.73× faster |
| stack | 1,024 elements | 1,779.4 | 650.7 | 2.73× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 285.0 | 104.0 | 2.74× faster |
| eye | 32 × 32 | 1,001.5 | 365.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,250.0 | 4,100.0 | 2.74× faster |
| transpose | 1 × 3 | 314.5 | 114.5 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,850.0 | 4,300.0 | 2.76× faster |
| Output reuse: sum | 512 × 3, float64 | 4,995.0 | 1,810.0 | 2.76× faster |
| sin | 1,024 elements | 4,140.8 | 1,495.8 | 2.77× faster |
| eye | 2 × 2 | 755.5 | 272.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,700.0 | 5,300.0 | 2.77× faster |
| array equiv | 3 elements | 1,029.5 | 371.0 | 2.77× faster |
| divmod | 3 elements | 576.5 | 207.6 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| arctan2 | 1,024 elements | 8,831.3 | 3,158.1 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: positive | 512 × 3, float64 | 870.0 | 310.0 | 2.81× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 295.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| Array method: any | 3 elements | 732.5 | 259.5 | 2.82× faster |
| full like | 1,024 elements | 851.0 | 300.5 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 5,400.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: stack | 8 × 3, float64 | 1,760.0 | 620.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 950.0 | 2.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,800.0 | 2.84× faster |
| 2D vector negation | pre-existing rows | 258.1 | 90.7 | 2.85× faster |
| count nonzero | 3 elements | 222.0 | 78.0 | 2.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,400.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| outer | 1,024 elements | 6,530.5 | 2,283.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 5,150.0 | 2.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,800.0 | 2,700.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 780.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,650.0 | 2,300.0 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| all | 1,024 elements | 1,369.7 | 470.5 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 2,300.0 | 2.93× faster |
| trace | 32 × 32 | 749.5 | 255.0 | 2.94× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 386.9 | 130.2 | 2.97× faster |
| reshape | 3 elements | 516.0 | 173.5 | 2.97× faster |
| diff | 1,024 elements | 1,673.5 | 562.5 | 2.98× faster |
| int64 | scalar 3 | 215.0 | 72.0 | 2.99× faster |
| int64 | scalar 1,024 | 215.0 | 72.0 | 2.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: clip | 8 × 3, float64 | 1,500.0 | 500.0 | 3.00× faster |
| nanmin | 1,024 elements, finite/NaN | 1,851.5 | 617.0 | 3.00× faster |
| sort | 3 elements, non-monotonic | 602.0 | 200.5 | 3.00× faster |
| intp | scalar 1,024 | 215.0 | 71.5 | 3.01× faster |
| Array method: sum | 1,024 elements | 537.4 | 178.5 | 3.01× faster |
| intp | scalar 3 | 212.5 | 70.5 | 3.01× faster |
| nanmax | 1,024 elements, finite/NaN | 1,875.0 | 620.5 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| isneginf | 1,024 elements | 1,078.0 | 354.0 | 3.05× faster |
| Array protocol: iter | 3 int64 elements | 460.1 | 150.9 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,665.0 | 545.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,900.0 | 5,200.0 | 3.06× faster |
| squared distance | 1,024 elements | 1,360.7 | 444.9 | 3.06× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 850.0 | 3.06× faster |
| array equal | 3 elements | 861.5 | 281.5 | 3.06× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 470.0 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 205.0 | 3.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: std | 512 × 3, float64 | 15,810.0 | 5,130.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,940.0 | 7,113.7 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,019.9 | 330.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 5,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,900.0 | 3.10× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,150.0 | 690.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,150.0 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 514.2 | 164.8 | 3.12× faster |
| Array method: any | 1,024 elements | 859.0 | 275.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| matmul | 3 elements | 478.5 | 152.6 | 3.14× faster |
| frombuffer.offset | 3 elements | 410.0 | 130.5 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,800.0 | 4,700.0 | 3.15× faster |
| Arguments: interp period | 512 elements | 9,995.0 | 3,170.0 | 3.15× faster |
| frombuffer.offset | 1,024 elements | 412.0 | 130.5 | 3.16× faster |
| Array protocol: iter | 1,024 int64 elements | 22,158.0 | 7,010.0 | 3.16× faster |
| trace | 1 × 3 | 775.0 | 245.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,330.0 | 420.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,155.0 | 680.0 | 3.17× faster |
| fliplr | 3 elements | 279.0 | 88.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,050.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,050.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,350.0 | 2,000.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| positive | 1,024 elements | 646.1 | 202.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 600.0 | 3.20× faster |
| Arguments: std correction | 512 × 3, float64 | 15,090.0 | 4,710.0 | 3.20× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 494.7 | 154.4 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,165.0 | 4,730.0 | 3.21× faster |
| Array protocol: repr | 1,024 int64 elements | 18,378.0 | 5,715.9 | 3.22× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,090.0 | 650.0 | 3.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 640.0 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| fliplr | 1,024 elements | 281.0 | 87.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| stack | 3 elements | 1,365.8 | 422.5 | 3.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 655.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 950.0 | 3.26× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 900.0 | 3.28× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,250.0 | 3.28× faster |
| random.randint | 1,024 elements | 9,254.0 | 2,818.5 | 3.28× faster |
| argmax | 1,024 elements | 1,056.0 | 321.0 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 3,295.0 | 1,000.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,200.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,200.0 | 3.30× faster |
| flatnonzero | 3 elements | 750.0 | 227.5 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,600.0 | 3.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 610.0 | 3.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,865.0 | 560.0 | 3.33× faster |
| 2D vector addition | indexed row, tuple as right operand | 517.4 | 155.3 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,653.4 | 1,395.4 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 502.9 | 149.7 | 3.36× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 518.0 | 153.9 | 3.37× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,820.0 | 4,700.0 | 3.37× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,885.0 | 560.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| broadcast arrays | 3 elements | 927.5 | 275.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 505.6 | 148.9 | 3.40× faster |
| broadcast arrays | 1,024 elements | 929.0 | 273.5 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| random.rand | 3 elements | 432.0 | 127.0 | 3.40× faster |
| ix  | 1,024 elements | 1,733.9 | 509.1 | 3.41× faster |
| moveaxis | 1 × 3 | 2,014.0 | 591.0 | 3.41× faster |
| Array method: sum | 3 elements | 382.0 | 111.9 | 3.41× faster |
| moveaxis | 16 × 64 | 2,015.5 | 590.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 500.2 | 145.7 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| linspace: dtype=int64 | 512 samples | 3,940.0 | 1,140.0 | 3.46× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,370.0 | 970.0 | 3.47× faster |
| 3D vector addition | indexed row, tuple as left operand | 526.6 | 151.4 | 3.48× faster |
| 3D vector addition | indexed row, tuple as right operand | 523.6 | 150.5 | 3.48× faster |
| identity | 32 × 32 | 1,386.0 | 396.5 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,459.9 | 2,130.0 | 3.50× faster |
| 2D vector addition | indexed row, tuple as left operand | 525.6 | 149.9 | 3.51× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 245.0 | 3.51× faster |
| nonzero | 1,024 elements | 2,300.5 | 654.5 | 3.51× faster |
| diff | 3 elements | 1,402.5 | 398.0 | 3.52× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,770.0 | 500.0 | 3.54× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 544.2 | 153.3 | 3.55× faster |
| Output reuse: mean | 512 × 3, float64 | 6,415.0 | 1,805.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 425.2 | 119.5 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 523.1 | 146.8 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.0 | 1,050.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 541.5 | 151.6 | 3.57× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 533.1 | 149.1 | 3.58× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.0 | 147.8 | 3.58× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 859.9 | 240.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| meshgrid | two 32-element vectors | 7,864.0 | 2,193.0 | 3.59× faster |
| 2D vector addition | existing row, tuple as right operand | 430.0 | 119.8 | 3.59× faster |
| 2D vector subtraction | existing row, tuple as right operand | 432.9 | 120.6 | 3.59× faster |
| where | 1,024 elements | 1,057.5 | 293.9 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 350.0 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 546.0 | 151.6 | 3.60× faster |
| Output reuse: argmax | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,150.0 | 1,700.0 | 3.62× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,540.0 | 3.62× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,080.0 | 850.0 | 3.62× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,745.0 | 480.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 431.2 | 118.3 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 850.0 | 3.65× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,230.0 | 610.0 | 3.66× faster |
| Output reuse: argmin | 8 × 3, float64 | 845.0 | 230.0 | 3.67× faster |
| flatnonzero | 1,024 elements | 2,628.0 | 714.0 | 3.68× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 480.0 | 3.69× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,950.0 | 1,340.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 444.5 | 120.1 | 3.70× faster |
| ravel multi index | 3 elements | 662.5 | 179.0 | 3.70× faster |
| vecdot | 3 elements | 410.0 | 110.5 | 3.71× faster |
| 2D vector subtraction | existing row, tuple as left operand | 444.3 | 119.7 | 3.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| where | 3 elements | 516.8 | 139.1 | 3.72× faster |
| identity | 2 × 2 | 1,096.5 | 295.0 | 3.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 570.0 | 3.72× faster |
| 3D vector subtraction | existing row, tuple as right operand | 452.2 | 121.5 | 3.72× faster |
| linspace: dtype=bool | 512 samples | 3,580.0 | 960.0 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,500.0 | 1,200.0 | 3.75× faster |
| ix  | 3 elements | 1,774.0 | 472.6 | 3.75× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 433.2 | 115.4 | 3.75× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 820.0 | 3.76× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 448.3 | 118.9 | 3.77× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,015.0 | 1,330.0 | 3.77× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,435.0 | 380.0 | 3.78× faster |
| rollaxis | 1 × 3 | 503.0 | 132.5 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector addition | existing row, tuple as right operand | 460.4 | 120.4 | 3.82× faster |
| broadcast shapes | 1,024 elements | 891.0 | 233.0 | 3.82× faster |
| 2D vector addition | existing row, tuple as left operand | 434.8 | 113.5 | 3.83× faster |
| rollaxis | 16 × 64 | 504.0 | 131.5 | 3.83× faster |
| deg2rad | 1,024 elements | 1,228.6 | 320.1 | 3.84× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 3,200.0 | 3.84× faster |
| isposinf | 1,024 elements | 1,356.5 | 352.5 | 3.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 435.4 | 113.0 | 3.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 449.7 | 116.4 | 3.86× faster |
| broadcast shapes | 3 elements | 904.0 | 233.5 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,200.0 | 3.88× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 400.0 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,470.0 | 2,440.0 | 3.88× faster |
| radians | 1,024 elements | 1,244.9 | 320.3 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,290.0 | 1,360.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 950.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 190.0 | 3.89× faster |
| take | 3 elements | 672.0 | 172.5 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,855.0 | 475.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,500.0 | 3,200.0 | 3.91× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,450.0 | 370.0 | 3.92× faster |
| Array method: all | 3 elements | 607.5 | 154.7 | 3.93× faster |
| distance | 1,024 elements | 1,871.2 | 475.9 | 3.93× faster |
| matmul | 1,024 elements | 926.8 | 235.7 | 3.93× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,315.0 | 1,350.0 | 3.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 452.5 | 114.6 | 3.95× faster |
| integer divide | 3 elements, int64 | 544.9 | 136.7 | 3.99× faster |
| 3D vector addition | existing row, tuple as left operand | 470.9 | 118.0 | 3.99× faster |
| hstack | 1,024 elements | 1,504.2 | 376.9 | 3.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,200.0 | 4.00× faster |
| integer operator.matmul | 3 elements, int64 | 499.1 | 124.7 | 4.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,005.0 | 1,000.0 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 444.5 | 110.9 | 4.01× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,009.9 | 995.0 | 4.03× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 1,000.0 | 4.05× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.1 | 810.0 | 4.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| Output reuse: var | 512 × 3, float64 | 15,195.0 | 3,720.0 | 4.08× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,800.0 | 440.0 | 4.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| expand dims | 1,024 elements | 1,178.0 | 286.5 | 4.11× faster |
| integer operator.true divide | 3 elements, int64 | 546.6 | 132.8 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,485.1 | 7,400.0 | 4.12× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,020.0 | 730.0 | 4.14× faster |
| broadcast to | 3 elements | 1,597.5 | 385.0 | 4.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.0 | 580.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 610.0 | 4.20× faster |
| ptp | 1,024 elements | 1,570.0 | 374.0 | 4.20× faster |
| broadcast to | 1,024 elements | 1,613.5 | 384.0 | 4.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| integer true divide | 3 elements, int64 | 577.3 | 136.7 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,960.0 | 2,120.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| unique: return index | 512 elements | 8,635.0 | 2,030.0 | 4.25× faster |
| full | 3 elements | 476.5 | 112.0 | 4.25× faster |
| expand dims | 3 elements | 1,230.0 | 289.0 | 4.26× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| full like | 3 elements | 605.0 | 141.0 | 4.29× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,380.0 | 1,020.0 | 4.29× faster |
| Arguments: var correction | 512 × 3, float64 | 14,455.0 | 3,365.0 | 4.30× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,570.0 | 3,390.0 | 4.30× faster |
| operator.matmul | 3 elements | 431.0 | 100.0 | 4.31× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,795.0 | 415.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,490.0 | 3,340.0 | 4.34× faster |
| zeros like: dtype=bool | 8 elements | 805.0 | 185.0 | 4.35× faster |
| array split | 1,024 elements | 4,422.5 | 1,014.5 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| around | 1,024 elements | 895.0 | 204.5 | 4.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,745.0 | 6,310.0 | 4.40× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,970.0 | 7,025.0 | 4.41× faster |
| cumsum | 1,024 elements | 4,476.0 | 1,013.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 640.0 | 4.44× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 330.0 | 4.45× faster |
| array split | 3 elements | 3,823.0 | 857.5 | 4.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 6,300.0 | 1,400.0 | 4.50× faster |
| Output reuse: prod | 512 × 3, float64 | 4,570.0 | 1,010.0 | 4.52× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| argwhere | 1,024 elements | 3,517.6 | 775.4 | 4.54× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 390.0 | 4.54× faster |
| 2D vector cross product | pre-existing rows | 346.3 | 76.3 | 4.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,030.0 | 5,955.0 | 4.54× faster |
| clip | 1,024 elements | 1,730.2 | 380.2 | 4.55× faster |
| round | 1,024 elements | 884.9 | 193.7 | 4.57× faster |
| meshgrid | two 3-element vectors | 7,310.0 | 1,594.0 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,730.0 | 375.0 | 4.61× faster |
| repeat | 3 elements | 649.5 | 140.5 | 4.62× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 175.0 | 4.63× faster |
| interp.unordered | 3 elements | 556.0 | 120.0 | 4.63× faster |
| split | 3 elements | 4,372.5 | 939.0 | 4.66× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,215.0 | 1,110.0 | 4.70× faster |
| rad2deg | 1,024 elements | 1,248.4 | 265.4 | 4.70× faster |
| degrees | 1,024 elements | 1,243.2 | 262.6 | 4.73× faster |
| 3D vector dot product | pre-existing rows | 350.9 | 73.9 | 4.75× faster |
| interp | 3 elements | 551.5 | 116.0 | 4.75× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,760.0 | 370.0 | 4.76× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,615.0 | 970.0 | 4.76× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 170.0 | 4.76× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,575.0 | 540.0 | 4.77× faster |
| dot | 1,024 elements | 787.4 | 165.1 | 4.77× faster |
| Array method: mean | 1,024 elements | 1,601.5 | 334.5 | 4.79× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,820.0 | 380.0 | 4.79× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,935.0 | 1,030.0 | 4.79× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| 2D vector dot product | pre-existing rows | 352.6 | 73.0 | 4.83× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,475.0 | 510.0 | 4.85× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,430.0 | 500.0 | 4.86× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,250.0 | 4.89× faster |
| ones like | 1,024 elements | 1,400.0 | 286.0 | 4.90× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 8,110.0 | 1,655.0 | 4.90× faster |
| dot | 3 elements | 361.5 | 73.5 | 4.92× faster |
| inner | 3 elements | 480.0 | 97.5 | 4.92× faster |
| split | 1,024 elements | 5,353.0 | 1,086.5 | 4.93× faster |
| operator.matmul | 1,024 elements | 878.5 | 177.5 | 4.95× faster |
| zeros like: dtype=float | 512 elements | 990.0 | 200.0 | 4.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 220.0 | 4.95× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,070.0 | 215.0 | 4.98× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,000.0 | 600.0 | 5.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,050.0 | 210.0 | 5.00× faster |
| array | 1,024 elements | 19,521.0 | 3,890.0 | 5.02× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 195.0 | 5.03× faster |
| inner | 1,024 elements | 933.0 | 185.5 | 5.03× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 200.0 | 5.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,995.0 | 980.0 | 5.10× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 390.0 | 5.13× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,590.0 | 700.0 | 5.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| amax | 1,024 elements | 1,053.6 | 203.8 | 5.17× faster |
| 3D vector squared length | pre-existing rows | 381.9 | 73.5 | 5.20× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,480.0 | 1,810.0 | 5.24× faster |
| determinant | 32 × 32 | 6,554.4 | 1,248.6 | 5.25× faster |
| linalg.det | 32 × 32 | 6,258.6 | 1,189.8 | 5.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| squared length | 1,024 elements | 864.4 | 163.1 | 5.30× faster |
| std | 1,024 elements | 5,980.0 | 1,126.0 | 5.31× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,275.0 | 240.0 | 5.31× faster |
| Array method: mean | 3 elements | 1,385.5 | 260.5 | 5.32× faster |
| amin | 1,024 elements | 1,097.2 | 206.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 480.0 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,935.0 | 540.0 | 5.44× faster |
| 2D vector squared length | pre-existing rows | 398.4 | 73.3 | 5.44× faster |
| Output reuse: isneginf | 8 × 3, float64 | 930.0 | 170.0 | 5.47× faster |
| Output reuse: sum | 8 × 3, float64 | 1,370.0 | 250.0 | 5.48× faster |
| squared length | 3 elements | 398.7 | 72.7 | 5.48× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,295.0 | 1,330.0 | 5.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 10,045.0 | 1,825.0 | 5.50× faster |
| argmin | 1,024 elements | 1,050.0 | 187.5 | 5.60× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 260.0 | 5.62× faster |
| diagflat | 32 elements | 2,571.5 | 456.5 | 5.63× faster |
| Arguments: unique options | 512 elements | 16,435.0 | 2,900.0 | 5.67× faster |
| hstack | 3 elements | 996.7 | 175.4 | 5.68× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,590.0 | 1,330.0 | 5.71× faster |
| interp | 1,024 elements | 3,943.0 | 689.5 | 5.72× faster |
| Array protocol: contains | 1,024 int64 elements | 1,176.9 | 204.9 | 5.74× faster |
| Output reuse: prod | 8 × 3, float64 | 1,350.0 | 235.0 | 5.74× faster |
| ravel multi index | 1,024 elements | 3,921.0 | 674.5 | 5.81× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,925.0 | 1,870.0 | 5.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,140.0 | 1,730.0 | 5.86× faster |
| isclose | 1,024 elements | 10,389.5 | 1,772.5 | 5.86× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,110.0 | 2,910.0 | 5.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,120.1 | 1,715.0 | 5.90× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,070.0 | 520.0 | 5.90× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 230.0 | 5.91× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| ones | 3 elements | 576.2 | 96.8 | 5.95× faster |
| Output reuse: all | 8 × 3, float64 | 1,370.0 | 230.0 | 5.96× faster |
| Output reuse: amin | 512 × 3, float64 | 8,945.0 | 1,500.0 | 5.96× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,875.0 | 480.0 | 5.99× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,715.0 | 450.0 | 6.03× faster |
| Output reuse: any | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 280.0 | 6.07× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,950.0 | 320.0 | 6.09× faster |
| interp.periodic | 3 elements | 5,663.5 | 928.0 | 6.10× faster |
| Output reuse: amin | 8 × 3, float64 | 1,470.0 | 240.0 | 6.13× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,045.0 | 170.0 | 6.15× faster |
| argmax | 3 elements | 760.5 | 123.5 | 6.16× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| around | 3 elements | 726.5 | 117.5 | 6.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,490.0 | 2,180.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| linspace | 1,024 elements | 3,223.1 | 516.9 | 6.24× faster |
| linspace: dtype=int64 | 8 samples | 3,310.0 | 530.0 | 6.25× faster |
| random.uniform | 3 elements | 1,100.0 | 175.0 | 6.29× faster |
| argmin | 3 elements | 781.0 | 123.5 | 6.32× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,045.0 | 4,270.0 | 6.33× faster |
| zeros like | 1,024 elements | 960.5 | 150.3 | 6.39× faster |
| sum | 1,024 elements | 1,177.8 | 183.2 | 6.43× faster |
| unique: return index | 8 elements | 2,830.0 | 440.0 | 6.43× faster |
| diagflat | 3 elements | 2,313.5 | 355.0 | 6.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| ones like | 3 elements | 767.5 | 117.0 | 6.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,980.0 | 4,260.0 | 6.57× faster |
| searchsorted | 3 elements | 640.0 | 97.0 | 6.60× faster |
| linspace: dtype=float64 | 8 samples | 2,865.0 | 430.0 | 6.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| outer | 3 elements | 1,145.0 | 170.5 | 6.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,750.0 | 1,000.0 | 6.75× faster |
| ptp | 3 elements | 1,373.5 | 202.0 | 6.80× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,360.0 | 200.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| round | 3 elements | 691.4 | 99.5 | 6.95× faster |
| linspace: dtype=bool | 8 samples | 3,065.0 | 440.0 | 6.97× faster |
| allclose | 1,024 elements | 11,580.5 | 1,648.0 | 7.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| any | 3 elements | 1,191.5 | 167.5 | 7.11× faster |
| argsort | 3 elements, non-monotonic | 908.5 | 127.5 | 7.13× faster |
| tile | 1,024 elements | 2,280.5 | 319.5 | 7.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,150.0 | 1,000.0 | 7.15× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,300.1 | 1,720.0 | 7.15× faster |
| zeros like | 3 elements | 707.0 | 98.8 | 7.16× faster |
| Arguments: interp period | 8 elements | 5,810.0 | 805.0 | 7.22× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,880.0 | 260.0 | 7.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,050.0 | 7.24× faster |
| interp.unordered | 1,024 elements | 43,519.0 | 6,008.5 | 7.24× faster |
| linspace: retstep=True | 8 samples | 2,680.0 | 370.0 | 7.24× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,450.0 | 200.0 | 7.25× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,500.0 | 1,700.0 | 7.35× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,030.0 | 3,670.0 | 7.37× faster |
| isneginf | 3 elements | 849.0 | 115.0 | 7.38× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 330.0 | 7.39× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,880.0 | 250.0 | 7.52× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 1,600.0 | 7.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| prod | 3 elements | 956.5 | 125.0 | 7.65× faster |
| cumsum | 3 elements | 1,042.5 | 135.5 | 7.69× faster |
| amax | 3 elements | 905.7 | 115.9 | 7.81× faster |
| nansum | 1,024 elements, finite/NaN | 4,417.0 | 560.0 | 7.89× faster |
| cumprod | 3 elements | 954.1 | 120.7 | 7.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,450.0 | 180.0 | 8.06× faster |
| indices | 2 × 2 | 1,680.0 | 208.5 | 8.06× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,735.0 | 3,660.0 | 8.12× faster |
| any | 1,024 elements | 1,361.0 | 167.0 | 8.15× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,060.0 | 3,430.0 | 8.18× faster |
| amin | 3 elements | 952.8 | 116.1 | 8.21× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,810.0 | 220.0 | 8.23× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| sum | 3 elements | 985.8 | 117.5 | 8.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,385.1 | 3,500.0 | 8.40× faster |
| squared distance | 3 elements | 641.7 | 75.7 | 8.48× faster |
| 3D vector squared distance | pre-existing rows | 634.7 | 74.8 | 8.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 700.0 | 8.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 31,370.0 | 3,670.0 | 8.55× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 31,045.1 | 3,630.0 | 8.55× faster |
| 2D vector squared distance | pre-existing rows | 631.8 | 73.3 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| isposinf | 3 elements | 1,012.5 | 116.5 | 8.69× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,010.0 | 230.0 | 8.74× faster |
| linalg.norm | 3 elements | 764.6 | 85.8 | 8.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| mean | 1,024 elements | 1,989.0 | 221.0 | 9.00× faster |
| 3D vector length (norm) | pre-existing rows | 752.9 | 83.6 | 9.01× faster |
| cross | 1,024 × 3 | 17,067.0 | 1,890.7 | 9.03× faster |
| clip | 3 elements | 1,379.7 | 152.6 | 9.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,250.0 | 800.0 | 9.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 700.0 | 9.07× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,470.0 | 270.0 | 9.15× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,485.0 | 270.0 | 9.20× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 180.0 | 9.22× faster |
| fabs | 1,024 elements | 2,122.0 | 227.5 | 9.33× faster |
| roll | 1,024 elements | 4,508.5 | 479.5 | 9.40× faster |
| Output reuse: any | 512 × 3, float64 | 5,175.0 | 550.0 | 9.41× faster |
| 2D vector length (norm) | pre-existing rows | 758.6 | 79.6 | 9.53× faster |
| all | 3 elements | 1,183.3 | 120.6 | 9.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,465.0 | 860.0 | 9.84× faster |
| 2D vector distance | pre-existing rows | 1,071.8 | 105.1 | 10.20× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,674.5 | 1,912.0 | 10.29× faster |
| Output reuse: mean | 8 × 3, float64 | 2,595.0 | 250.0 | 10.38× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,250.0 | 600.0 | 10.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 310.0 | 10.45× faster |
| 3D vector distance | pre-existing rows | 1,086.7 | 103.3 | 10.52× faster |
| nansum | 3 elements, finite/NaN | 2,306.0 | 218.5 | 10.55× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 600.0 | 10.58× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,020.0 | 190.0 | 10.63× faster |
| distance | 3 elements | 1,110.4 | 104.4 | 10.64× faster |
| mean | 3 elements | 1,708.0 | 158.0 | 10.81× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,750.0 | 600.0 | 11.25× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,800.0 | 600.0 | 11.33× faster |
| determinant | 3 × 3 | 1,500.0 | 131.6 | 11.40× faster |
| Output reuse: all | 512 × 3, float64 | 5,735.0 | 500.0 | 11.47× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: std | 8 × 3, float64 | 5,810.0 | 505.0 | 11.50× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,357.0 | 1,666.5 | 11.62× faster |
| linalg.det | 3 × 3 | 1,593.6 | 132.4 | 12.04× faster |
| random.randint | 3 elements | 2,744.5 | 227.5 | 12.06× faster |
| Output reuse: var | 8 × 3, float64 | 5,480.0 | 450.0 | 12.18× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,940.0 | 240.0 | 12.25× faster |
| 2D vector normalization | pre-existing rows | 1,184.1 | 94.6 | 12.52× faster |
| linspace | 3 elements | 2,617.5 | 208.0 | 12.58× faster |
| unique: return counts | 8 elements | 5,135.0 | 400.0 | 12.84× faster |
| 3D vector normalization | pre-existing rows | 1,183.4 | 91.1 | 12.99× faster |
| normalize | 3 elements | 1,186.5 | 90.7 | 13.08× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,080.0 | 2,220.0 | 13.10× faster |
| argwhere | 3 elements | 1,546.2 | 117.1 | 13.20× faster |
| roll | 3 elements | 4,254.5 | 320.0 | 13.30× faster |
| Arguments: unique equal nan | 8 elements | 5,054.9 | 380.0 | 13.30× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,600.1 | 2,220.0 | 13.33× faster |
| tile | 3 elements | 2,006.0 | 147.5 | 13.60× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,870.0 | 570.0 | 13.81× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 30,260.0 | 2,170.0 | 13.94× faster |
| mean function: out | 512 × 4 × 3, float64 | 31,125.0 | 2,200.0 | 14.15× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,670.1 | 610.0 | 14.21× faster |
| Arguments: var correction | 8 × 3, float64 | 5,335.0 | 360.0 | 14.82× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,660.0 | 380.0 | 14.89× faster |
| Arguments: unique options | 8 elements | 8,820.0 | 580.0 | 15.21× faster |
| Output reuse: logical or | 512 × 3, float64 | 3,360.0 | 220.0 | 15.27× faster |
| nanmin | 3 elements, finite/NaN | 1,691.0 | 110.5 | 15.30× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,670.0 | 370.0 | 15.32× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,580.0 | 360.0 | 15.50× faster |
| nanmax | 3 elements, finite/NaN | 1,676.0 | 107.5 | 15.59× faster |
| Array protocol: contains | 3 int64 elements | 1,016.7 | 64.5 | 15.76× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,910.0 | 1,690.0 | 15.92× faster |
| Arguments: std correction | 8 × 3, float64 | 5,580.0 | 350.0 | 15.94× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,050.0 | 1,695.0 | 15.96× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,160.0 | 1,660.0 | 16.36× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,285.0 | 315.0 | 16.78× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,105.1 | 1,650.0 | 17.03× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,150.0 | 860.0 | 19.94× faster |
| unique | 3 elements | 4,700.0 | 221.5 | 21.22× faster |
| std | 3 elements | 5,184.5 | 225.0 | 23.04× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,709.9 | 670.0 | 29.42× faster |
| isclose | 3 elements | 8,418.0 | 279.0 | 30.17× faster |
| unique: axis=0, return counts | 512 × 2 | 134,560.2 | 4,330.0 | 31.08× faster |
| unique: axis=0, return index | 8 × 2 | 16,090.0 | 510.0 | 31.55× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,070.1 | 690.0 | 31.99× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,765.2 | 4,620.0 | 32.20× faster |
| unique: axis=0, return counts | 8 × 2 | 18,130.1 | 530.0 | 34.21× faster |
| unique: axis=0, return index | 512 × 2 | 139,875.2 | 3,910.0 | 35.77× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,604.9 | 5,050.0 | 36.95× faster |
| allclose | 3 elements | 9,581.5 | 154.5 | 62.02× faster |
| cross | 3 elements | 11,036.5 | 98.2 | 112.39× faster |
| 3D vector cross product | pre-existing rows | 11,076.0 | 97.9 | 113.14× faster |
| Array protocol: repr | 3 int64 elements | 12,890.0 | 111.9 | 115.19× faster |
| coplanar | 4 points | 13,648.0 | 51.5 | 265.01× faster |
| coplanar | 1,024 points | 704,642.3 | 976.5 | 721.60× faster |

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
